-- cat hub
local HUB_NAME = "cat hub"
local LOGO_ID  = 83194634622689

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
local Window = WindUI:CreateWindow({ Title = HUB_NAME, Icon = "star", Author = "by .ftgs and .ftgs" })
Window:EditOpenButton({ Enabled = false })
local Tab = Window:Tab({ Title = "หน้าหลัก", Icon = "star" })
Tab:Select()

-- ปุ่มวงกลม
local UIS = game:GetService("UserInputService")
local tg = Instance.new("ScreenGui")
tg.Name, tg.ResetOnSpawn, tg.DisplayOrder = "CatHubToggle", false, 999999
if not pcall(function() tg.Parent = gethui and gethui() or game:GetService("CoreGui") end) then
    tg.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end
local btn = Instance.new("ImageButton")
btn.Size, btn.Position = UDim2.fromOffset(55, 55), UDim2.new(0, 20, 0.4, 0)
btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
btn.Image = "rbxthumb://type=Asset&id=" .. LOGO_ID .. "&w=150&h=150"
btn.ScaleType = Enum.ScaleType.Crop
btn.Parent = tg
Instance.new("UICorner", btn).CornerRadius = UDim.new(0.5, 0)

local current, startInput, startPos, dragged
local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
btn.InputBegan:Connect(function(i)
    if isPress(i) then current, dragged, startInput, startPos = i, false, i.Position, btn.Position end
end)
UIS.InputChanged:Connect(function(i)
    if current and (i == current or i.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = i.Position - startInput
        dragged = dragged or d.Magnitude > 10
        if dragged then btn.Position = startPos + UDim2.fromOffset(d.X, d.Y) end
    end
end)
UIS.InputEnded:Connect(function(i)
    if current and isPress(i) and (i == current or i.UserInputType == Enum.UserInputType.MouseButton1) then
        current = nil
        if not dragged then Window:Toggle() end
    end
end)

-- Rescue Farm | PlaceId 75131840021049
-- เส้นทางตามทางเดินป่า / พาคนหลงกลับ / ออโต้ฟาร์ม / สตามิน่าไม่หมด
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local CS = game:GetService("CollectionService")
local PFS = game:GetService("PathfindingService")
local lp = Players.LocalPlayer

if getgenv and getgenv().RescueStop then getgenv().RescueStop() end

---------------- จุดทางเดิน (จาก ReplicatedStorage.ForestMap) ----------------
local ORIGIN = Vector3.new(1400, 0, -2000)
local function at(x, z) return ORIGIN + Vector3.new(x, 0, z) * 4 end

local TRAILS = {
    { {100,908},{163,847},{242,800},{325,753},{377,667},{370,600},{383,537},{368,470},{347,398},{333,308},{327,220} },
    { {377,667},{440,642},{520,612},{600,596},{660,590},{690,590},{720,591},{765,600},{830,622},{896,640} },
    { {100,-240},{163,-301},{235,-322},{310,-280},{360,-205},{420,-130},{490,-88},{560,-66},{612,-58},{668,-57},{750,-72},
      {830,-80},{910,-92},{990,-70},{1065,0},{1140,90},{1205,200},{1235,330},{1230,450},{1215,570},{1228,690},{1208,810},{1180,900} },
    { {360,-205},{340,-110},{352,-10},{335,90},{330,160},{327,220} },
    { {310,-280},{380,-330},{440,-390},{500,-415},{572,-408} },
}

-- สร้างกราฟ: เส้นโค้ง Catmull-Rom แบบเดียวกับที่เกมใช้วาดทาง
local nodes = {}
local function addNode(p) nodes[#nodes + 1] = { p = p, link = {} } return #nodes end
local function link(a, b) nodes[a].link[b] = true nodes[b].link[a] = true end

for _, trail in ipairs(TRAILS) do
    local prev
    for i = 1, #trail - 1 do
        local function P(k) local c = trail[math.clamp(k, 1, #trail)] return at(c[1], c[2]) end
        local a, b, c, d = P(i - 1), P(i), P(i + 1), P(i + 2)
        for s = 0, 7 do
            local t = s / 8
            local p = 0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t * t * t)
            local id = addNode(p)
            if prev then link(prev, id) end
            prev = id
        end
    end
    local last = trail[#trail]
    local id = addNode(at(last[1], last[2]))
    link(prev, id)
end
for i = 1, #nodes do            -- เชื่อมทางแยก
    for j = i + 1, #nodes do
        if (nodes[i].p - nodes[j].p).Magnitude < 12 then link(i, j) end
    end
end

local function flat(a, b) return Vector3.new(a.X - b.X, 0, a.Z - b.Z).Magnitude end

local function nearest(p)
    local best, bd = 1, math.huge
    for i, n in ipairs(nodes) do
        local d = flat(n.p, p)
        if d < bd then best, bd = i, d end
    end
    return best, bd
end

local function route(from, to) -- Dijkstra
    local dist, back, open = { [from] = 0 }, {}, { [from] = true }
    while next(open) do
        local cur, cd = nil, math.huge
        for i in pairs(open) do if dist[i] < cd then cur, cd = i, dist[i] end end
        if cur == to then break end
        open[cur] = nil
        for n in pairs(nodes[cur].link) do
            local nd = cd + flat(nodes[cur].p, nodes[n].p)
            if nd < (dist[n] or math.huge) then dist[n], back[n], open[n] = nd, cur, true end
        end
    end
    local out, i = {}, to
    while i do table.insert(out, 1, nodes[i].p) i = back[i] end
    return out
end

---------------- ตัวละคร / การเดิน ----------------
local token, farming, status = 0, false, function() end

local function body()
    local c = lp.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local r = c and c:FindFirstChild("HumanoidRootPart")
    if h and r and h.Health > 0 then return c, h, r end
end

local function sprint(on)
    pcall(function() lp.PlayerScripts.Movement.Movement.Sprint:Fire(on) end)
end

local function jump(h)
    h:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
    h:ChangeState(Enum.HumanoidStateType.Jumping)
    task.delay(0.2, function() h:SetStateEnabled(Enum.HumanoidStateType.Jumping, false) end)
end

local function ground(p)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Include
    rp.FilterDescendantsInstances = { workspace.Terrain }
    local hit = workspace:Raycast(Vector3.new(p.X, 1500, p.Z), Vector3.new(0, -3000, 0), rp)
    return hit and (hit.Position + Vector3.new(0, 3, 0)) or p
end

local function step(p, my, reach)
    local last, moved, tries = nil, os.clock(), 0
    while my == token do
        local _, h, r = body()
        if not h then return false end
        if flat(r.Position, p) <= reach then return true end
        h:MoveTo(Vector3.new(p.X, r.Position.Y, p.Z))
        sprint(true)
        if last and flat(r.Position, last) > 2 then moved = os.clock() end
        if not last or flat(r.Position, last) > 2 then last = r.Position end
        if os.clock() - moved > 1.5 then
            tries = tries + 1
            if tries > 4 then return false end
            jump(h)
            moved = os.clock()
        end
        task.wait(0.1)
    end
    return false
end

-- ใช้ช่วงนอกทางเดิน หรือเวลาติด
local function offroad(goal, my)
    local _, _, r = body()
    if not r then return false end
    local path = PFS:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 8 })
    local ok = pcall(path.ComputeAsync, path, r.Position, ground(goal))
    if ok and path.Status == Enum.PathStatus.Success then
        for _, w in ipairs(path:GetWaypoints()) do
            local _, h = body()
            if w.Action == Enum.PathWaypointAction.Jump and h then jump(h) end
            if not step(w.Position, my, 4) then return false end
        end
        return true
    end
    return step(goal, my, 5)
end

local function travel(goal, my, stopWhen)
    local _, _, r = body()
    if not r then return false end
    local s, sd = nearest(r.Position)
    local g, gd = nearest(goal)
    local pts = route(s, g)
    -- เป้าอยู่ใกล้กว่าการอ้อมไปขึ้นทาง ก็เดินเลย
    if flat(r.Position, goal) < math.min(sd + gd, 40) then return offroad(goal, my) end
    if sd > 10 then offroad(pts[1], my) end
    for _, p in ipairs(pts) do
        if my ~= token then return false end
        if stopWhen and stopWhen() then return true end
        if not step(p, my, 6) and not offroad(p, my) then return false end
    end
    if gd > 5 then return offroad(goal, my) end
    return true
end

---------------- คนหลง ----------------
local function hiker() return CS:GetTagged("Hiker")[1] end
local function base()
    local s = at(104, 903)
    if workspace:GetAttribute("StartZone") == 2 then s = s + Vector3.new(0, 0, -1148 * 4) end
    return s
end

local function findHiker(my)
    if hiker() then return hiker() end
    status("ยังไม่โหลดคนหลง กำลังเดินค้นตามทาง")
    local zone2 = workspace:GetAttribute("StartZone") == 2
    local spots = zone2 and { {572,-408},{1180,900},{327,220} } or { {896,640},{327,220},{1180,900},{572,-408} }
    for _, c in ipairs(spots) do
        if my ~= token or hiker() then break end
        travel(at(c[1], c[2]), my, function() return hiker() ~= nil end)
    end
    return hiker()
end

local function goHiker(my)
    local h = findHiker(my)
    if not h or my ~= token then status("หาคนหลงไม่เจอ") return false end
    status("กำลังเดินไปหาคนหลง")
    return travel(h:GetPivot().Position, my)
end

local function pickUp(my)
    local h, c = hiker(), body()
    if not h or not c then return false end
    if h:GetAttribute("Hang") or h:GetAttribute("Buried") or h:GetAttribute("OnRope") then
        status("เคสนี้ต้องใช้เชือก/พลั่ว ทำเองก่อน") return false
    end
    local prompt = h:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not prompt or not fireproximityprompt then status("กดคุกเข่าที่คนหลงเอง") return false end
    local care = RS:WaitForChild("CareAction")
    status("ตรวจอาการ")
    for _ = 1, 3 do
        if c:GetAttribute("Care") == "Kneel" then break end
        fireproximityprompt(prompt)
        task.wait(2)
    end
    for _, s in ipairs({ { "Breathing", 4 }, { "Temperature", 3.2 }, { "Injuries", 7 } }) do
        if my ~= token then return false end
        if not h:GetAttribute("Found" .. s[1]) then
            care:FireServer(s[1])
            task.wait(s[2] + 1)
        end
    end
    care:FireServer("Back")
    task.wait(2.5)
    return c:GetAttribute("Carry") ~= nil
end

local function goBase(my)
    status("กำลังเดินกลับจุดเริ่มทาง")
    local ok = travel(base(), my)
    if ok then status("ถึงจุดเริ่มทางแล้ว") end
    return ok
end

---------------- เส้นทาง + ระยะห่าง ----------------
local STUDS_PER_METER = 3.5714 -- จาก ForestMap.Meter

local function newFolder(name)
    local f = Instance.new("Folder")
    f.Name, f.Parent = name, workspace
    return f
end
local hikerLine, baseLine, marks = newFolder("HikerRoute"), newFolder("BaseRoute"), newFolder("RouteMarks")

-- ช่วงนอกทางเดิน: ให้ PathfindingService หาทางอ้อมต้นไม้/หิน
local function leg(out, a, b)
    local path = PFS:CreatePath({ AgentRadius = 2, AgentHeight = 5, AgentCanJump = true, WaypointSpacing = 10 })
    local ok = pcall(path.ComputeAsync, path, ground(a), ground(b))
    if ok and path.Status == Enum.PathStatus.Success then
        for _, w in ipairs(path:GetWaypoints()) do out[#out + 1] = w.Position end
        return true
    end
    return false
end

local function plan(from, goal)
    local s, sd = nearest(from)
    local g, gd = nearest(goal)
    local out, full = {}, true
    if flat(from, goal) < math.min(sd + gd, 40) then
        full = leg(out, from, goal)
        return out, full
    end
    local trail = route(s, g)
    if sd > 10 then full = leg(out, from, trail[1]) end
    for _, p in ipairs(trail) do out[#out + 1] = p end
    if gd > 10 then full = leg(out, trail[#trail], goal) and full end
    return out, full
end

local function draw(folder, points, color)
    folder:ClearAllChildren()
    local length = 0
    for i = 1, #points - 1 do
        local a, b = ground(points[i]), ground(points[i + 1])
        local d = (b - a).Magnitude
        length = length + d
        if d > 0.1 then
            local part = Instance.new("Part")
            part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
            part.Material, part.Color, part.Transparency = Enum.Material.Neon, color, 0.25
            part.Size = Vector3.new(0.5, 0.5, d)
            part.CFrame = CFrame.lookAt((a + b) / 2, b)
            part.Parent = folder
        end
    end
    return length
end

local function marker(name, pos, text, color)
    local m = marks:FindFirstChild(name)
    if not m then
        m = Instance.new("Part")
        m.Name, m.Anchored, m.CanCollide, m.CanQuery, m.CanTouch, m.Transparency = name, true, false, false, false, 1
        local bb = Instance.new("BillboardGui", m)
        bb.Size, bb.AlwaysOnTop, bb.StudsOffset = UDim2.fromOffset(160, 40), true, Vector3.new(0, 5, 0)
        local t = Instance.new("TextLabel", bb)
        t.Name, t.Size, t.BackgroundTransparency = "T", UDim2.fromScale(1, 1), 1
        t.TextSize, t.Font, t.TextStrokeTransparency = 16, Enum.Font.GothamBold, 0
        m.Parent = marks
    end
    m.Position = pos
    m.BillboardGui.T.Text, m.BillboardGui.T.TextColor3 = text, color
end

local function meters(studs) return math.floor(studs / STUDS_PER_METER + 0.5) end

---------------- เมนู cat hub ----------------
local info = Tab:Paragraph({ Title = "ระยะทาง", Desc = "กำลังโหลด..." })
local state = Tab:Paragraph({ Title = "สถานะ", Desc = "พร้อม" })
status = function(t) state:SetDesc(t) end

local showHiker, showBase, alive = false, false, true
local farmToggle
local GREEN, YELLOW = Color3.fromRGB(0, 255, 150), Color3.fromRGB(255, 200, 0)

Tab:Toggle({ Title = "เส้นทางไปหาคนหลง (เขียว)", Value = false, Callback = function(v)
    showHiker = v
    if not v then hikerLine:ClearAllChildren() end
end })
Tab:Toggle({ Title = "เส้นทางกลับฐาน (เหลือง)", Value = false, Callback = function(v)
    showBase = v
    if not v then baseLine:ClearAllChildren() end
end })
Tab:Toggle({ Title = "สตามิน่าไม่หมด", Value = false, Callback = function(v)
    lp:SetAttribute("NeverHurt", v or nil)
end })

Tab:Button({ Title = "เดินไปหาคนหลง", Callback = function() farmToggle:Set(false) farming = false run(goHiker) end })
Tab:Button({ Title = "เดินกลับฐาน", Callback = function() farmToggle:Set(false) farming = false run(goBase) end })

local function farm(my)
    while farming and my == token do
        if lp:GetAttribute("EndScreen") then
            status("จบรอบ เริ่มใหม่")
            RS:WaitForChild("RunAction"):FireServer("Again")
            task.wait(10)
        else
            local c = body()
            if (c and c:GetAttribute("Carry")) or (goHiker(my) and pickUp(my)) then
                goBase(my)
                task.wait(5)
            else
                task.wait(3)
            end
        end
    end
end

farmToggle = Tab:Toggle({ Title = "ออโต้ฟาร์ม", Value = false, Callback = function(v)
    farming = v
    if v then run(farm) else halt() end
end })

Tab:Button({ Title = "หยุดเดิน", Callback = function()
    farmToggle:Set(false)
    farming = false
    halt()
    status("หยุดแล้ว")
end })

task.spawn(function()
    while alive do
        local _, _, r = body()
        if r then
            local lines = {}
            local h = hiker()
            local function report(label, name, goal, folder, on, color)
                local text = label .. ": ตรง " .. meters(flat(r.Position, goal)) .. " ม."
                if on then
                    local points, full = plan(r.Position, goal)
                    if not alive then return end
                    if points[1] and flat(r.Position, points[1]) < 15 then table.insert(points, 1, r.Position) end
                    text = text .. " | ตามทาง " .. meters(draw(folder, points, color)) .. " ม."
                    if not full then text = text .. " (บางช่วงคำนวณไม่ได้)" end
                end
                marker(name, goal, label .. " " .. meters(flat(r.Position, goal)) .. " ม.", color)
                lines[#lines + 1] = text
            end
            if h then
                report("คนหลง", "Hiker", h:GetPivot().Position, hikerLine, showHiker, GREEN)
            else
                hikerLine:ClearAllChildren()
                local m = marks:FindFirstChild("Hiker")
                if m then m:Destroy() end
                lines[#lines + 1] = "คนหลง: ยังไม่โหลดในเครื่อง"
            end
            if alive then
                report("ฐาน", "Base", ground(base()), baseLine, showBase, YELLOW)
                info:SetDesc(table.concat(lines, "\n"))
            end
        end
        task.wait(1.5)
    end
end)

if getgenv then
    getgenv().RescueStop = function()
        alive, farming, showHiker, showBase = false, false, false, false
        halt()
        lp:SetAttribute("NeverHurt", nil)
        hikerLine:Destroy()
        baseLine:Destroy()
        marks:Destroy()
        local g = gethui and gethui() or game:GetService("CoreGui")
        local toggle = g:FindFirstChild("CatHubToggle")
        if toggle then toggle:Destroy() end
        pcall(function() Window:Destroy() end)
    end
end
