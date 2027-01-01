-- Auto Farm แยก | PlaceId 75131840021049
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local CS = game:GetService("CollectionService")
local PFS = game:GetService("PathfindingService")
local lp = Players.LocalPlayer

if getgenv and getgenv().RescueFarmStop then getgenv().RescueFarmStop() end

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

local hiker                 -- กำหนดค่าด้านล่าง
local tpSpeed = 20          -- studs/วินาที ที่บวกเพิ่มจากเดินปกติ
local abort = nil           -- ใช้หยุดเดินเมื่อโดนวาร์ปเข้าป่า

-- ขยับตัวด้วย CFrame ตามพื้น (ขึ้นเนินได้ ไม่ทะลุกำแพง)
local function hop(char, root, dir, dist, ignore)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { char, ignore }
    params.RespectCanCollide = true
    local wall = workspace:Raycast(root.Position, dir * (dist + 1.5), params)
    if wall and wall.Normal.Y < 0.5 then return end
    local delta = dir * dist
    local down = Vector3.new(0, -12, 0)
    local here = workspace:Raycast(root.Position, down, params)
    local there = workspace:Raycast(root.Position + delta + Vector3.new(0, 6, 0), down * 2, params)
    if here and there then
        local rise = there.Position.Y - here.Position.Y
        if math.abs(rise) < 4 then delta = delta + Vector3.new(0, rise, 0) end
    end
    char:PivotTo(char:GetPivot() + delta)
end

local function tpwalk(h, r, p, dt)
    if tpSpeed <= 0 or h.SeatPart then return end
    local to = Vector3.new(p.X - r.Position.X, 0, p.Z - r.Position.Z) -- ใช้ทิศไปเป้าหมายโดยตรง
    if to.Magnitude <= 2 then return end
    local dist = math.min(tpSpeed * math.min(dt, 0.1), to.Magnitude - 2)
    hop(lp.Character, r, to.Unit, dist, hiker and hiker())
end

local function step(p, my, reach)
    local last, moved, tries = nil, os.clock(), 0
    while my == token do
        if abort and abort() then return false end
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
        local dt = task.wait()
        _, h, r = body()
        if h then tpwalk(h, r, p, dt) end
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
function hiker() return CS:GetTagged("Hiker")[1] end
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

local function waitFree(c, my)
    -- เซิร์ฟเวอร์ตั้ง CareUntil ไว้ตอนตัวละครยังทำท่าอยู่
    while my == token and (c:GetAttribute("CareUntil") or 0) + 0.4 > workspace:GetServerTimeNow() do
        task.wait(0.2)
    end
end

local function press(prompt)
    if fireproximityprompt then
        fireproximityprompt(prompt)
    else
        prompt:InputHoldBegin()
        task.wait(prompt.HoldDuration + 0.2)
        prompt:InputHoldEnd()
    end
end

local function waitFor(my, sec, cond)
    local t = os.clock()
    while my == token and os.clock() - t < sec do
        if cond() then return true end
        task.wait(0.2)
    end
    return cond()
end

local function kneel(c, h, my)
    local prompt = h:FindFirstChildWhichIsA("ProximityPrompt", true)
    if not prompt then return false end
    for _ = 1, 5 do
        if my ~= token then return false end
        if c:GetAttribute("Care") == "Kneel" then break end
        press(prompt)
        task.wait(1.8)
    end
    waitFree(c, my)
    return c:GetAttribute("Care") == "Kneel"
end

-- ลุกขึ้น เปิดเป้ หยิบของ สะพายเป้คืน
local function holdItem(c, item, my)
    if c:GetAttribute("Holding") == item then return true end
    local care, pack = RS:WaitForChild("CareAction"), RS:WaitForChild("PackAction")
    if c:GetAttribute("Care") then
        care:FireServer("Stop")
        waitFor(my, 4, function() return not c:GetAttribute("Care") end)
        waitFree(c, my)
    end
    if c:GetAttribute("Pack") ~= "Open" then
        pack:FireServer("Toggle")
        if not waitFor(my, 6, function() return c:GetAttribute("Pack") == "Open" end) then return false end
        task.wait(0.5)
    end
    if c:GetAttribute("Holding") then
        pack:FireServer("Stow")
        waitFor(my, 4, function() return not c:GetAttribute("Holding") end)
    end
    pack:FireServer("Take", item)
    local got = waitFor(my, 4, function() return c:GetAttribute("Holding") == item end)
    task.wait(0.5)
    pack:FireServer("On")
    waitFor(my, 6, function() return c:GetAttribute("Pack") ~= "Open" end)
    waitFree(c, my)
    return got and c:GetAttribute("Holding") == item
end

local function cpr(c, h, my)
    local care = RS:WaitForChild("CareAction")
    status("หัวใจหยุด กำลังทำ CPR")
    care:FireServer("CPR")
    task.wait(1.5)
    local t = os.clock()
    while my == token and h:GetAttribute("Arrest") and os.clock() - t < 60 do
        care:FireServer("Push")
        task.wait(0.55)
    end
    care:FireServer("CprStop")
    task.wait(1)
    return not h:GetAttribute("Arrest")
end

local function check(c, h, n, my)
    if h:GetAttribute("Found" .. n) then return end
    waitFree(c, my)
    status("ตรวจ " .. n)
    RS:WaitForChild("CareAction"):FireServer(n)
    waitFor(my, 12, function() return h:GetAttribute("Found" .. n) end)
end

-- ของที่ต้องถือ: ชื่อในเป้, ชื่อท่าใน Care, เงื่อนไขว่ายังต้องทำ
local TREAT = {
    { item = "Bandage", turns = 6, need = function(h) return h:GetAttribute("Bleeding") and not h:GetAttribute("Bandaged") end },
    { item = "Splint", turns = 6, ready = 1.5, need = function(h) return h:GetAttribute("BrokenLeg") and not h:GetAttribute("Splinted") end },
    { item = "Blanket", time = 3.6, need = function(h) return not h:GetAttribute("Blanket") end },
    { item = "HeatPack", time = 2.6, need = function(h)
        return (h:GetAttribute("Cold") or 0) > 40 and (h:GetAttribute("HeatUntil") or 0) < workspace:GetServerTimeNow()
    end },
}

local function treat(c, h, job, my)
    if not holdItem(c, job.item, my) then return false end
    if not kneel(c, h, my) then return false end
    local care = RS:WaitForChild("CareAction")
    status("กำลังใช้ " .. job.item)
    care:FireServer("Treat")
    if job.turns then
        task.wait((job.ready or 1) + 0.5)
        local progress = 0
        while my == token and progress < 1 do
            local dt = task.wait(0.12)
            progress = math.min(progress + 1.4 * dt / job.turns, 1) -- ช้ากว่าเพดาน 1.6 รอบ/วิ ของเกม
            care:FireServer("Wrap", progress)
        end
        task.wait(1.5)
    else
        task.wait(job.time + 1)
    end
    waitFree(c, my)
    return not job.need(h)
end

local function pickUp(my)
    local h, c, hum, r = hiker(), body()
    if not h or not c then status("ไม่เจอคนหลง/ตัวละคร") return false end
    if h:GetAttribute("Hang") or h:GetAttribute("Buried") or h:GetAttribute("OnRope") then
        status("เคสนี้ต้องใช้เชือก/พลั่ว ทำเองก่อน") return false
    end
    sprint(false)
    hum:MoveTo(r.Position)
    task.wait(0.5)
    if not kneel(c, h, my) then status("คุกเข่าไม่ติด") return false end

    check(c, h, "Breathing", my)
    if h:GetAttribute("Arrest") and not cpr(c, h, my) then status("CPR ไม่สำเร็จ ต้องใช้ AED เอง") return false end
    local missing = {}
    if not h:GetAttribute("Dead") then
        if not kneel(c, h, my) then return false end
        check(c, h, "Temperature", my)
        check(c, h, "Injuries", my)
        for _, job in ipairs(TREAT) do
            if my ~= token then return false end
            if job.need(h) and not treat(c, h, job, my) then missing[#missing + 1] = job.item end
        end
        if not kneel(c, h, my) then return false end
        local care = RS:WaitForChild("CareAction")
        if h:GetAttribute("Neck") and not h:GetAttribute("Collar") and lp:GetAttribute("HasCollar") then
            care:FireServer("Collar")
            task.wait(5.5)
        end
        if lp:GetAttribute("HasOxygen") and (h:GetAttribute("OxygenLeft") or 0) <= 0
            and ((h:GetAttribute("Life") or 100) < 75 or h:GetAttribute("Awake") ~= true) then
            care:FireServer("Oxygen")
            task.wait(5.5)
        end
    end
    if #missing > 0 then
        status("รักษาไม่ครบ: " .. table.concat(missing, ", "))
        task.wait(2)
    end

    if not kneel(c, h, my) then return false end
    for i = 1, 4 do
        if my ~= token then return false end
        waitFree(c, my)
        status("กำลังแบก ครั้งที่ " .. i)
        RS:WaitForChild("CareAction"):FireServer("Back")
        task.wait(2.5)
        if c:GetAttribute("Carry") then return true end
    end
    status("แบกไม่ติด")
    return false
end

local function ambulancePrompt()
    local _, _, r = body()
    local best, bd = nil, math.huge
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Enabled and d.ObjectText == "Ambulance" and d.ActionText:find("stretcher") then
            local a = d.Parent
            local pos = a:IsA("Attachment") and a.WorldPosition or a:GetPivot().Position
            local dist = r and flat(r.Position, pos) or 0
            if dist < bd then best, bd = { prompt = d, pos = pos }, dist end
        end
    end
    return best
end

-- พาไปวางบนเปลที่รถพยาบาล
local function deliver(my)
    local c = body()
    if not c or not c:GetAttribute("Carry") then return true end
    local target = ambulancePrompt()
    if not target then
        local head = workspace:FindFirstChild(workspace:GetAttribute("StartZone") == 2 and "TrailHead2" or "TrailHead")
        local amb = head and head:FindFirstChild("Ambulance")
        if amb then offroad(amb:GetPivot().Position, my) end
        target = ambulancePrompt()
    end
    if not target then status("ไม่เจอจุดวางที่รถพยาบาล") return false end
    status("พาไปส่งหมอ")
    local reach = math.max(target.prompt.MaxActivationDistance - 3, 3)
    if not step(target.pos, my, reach) then offroad(target.pos, my) end
    sprint(false)
    for _ = 1, 4 do
        if my ~= token then return false end
        press(target.prompt)
        task.wait(2)
        if not c:GetAttribute("Carry") then status("ส่งถึงหมอแล้ว") return true end
    end
    status("วางบนเปลไม่ติด")
    return false
end

local function goBase(my)
    status("กำลังเดินกลับจุดเริ่มทาง")
    local c = body()
    -- ถ้าเห็นรถพยาบาลแล้วและอยู่ใกล้ ไม่ต้องย้อนไปจุดเริ่มก่อน
    local near, _, _, r = ambulancePrompt(), body()
    if not (c and c:GetAttribute("Carry") and near and r and flat(r.Position, near.pos) < 120) then
        if not travel(base(), my) then return false end
    end
    status("ถึงจุดเริ่มทางแล้ว")
    return deliver(my)
end

local RANK = { Easy = 1, Medium = 2, Hard = 3 }

local function campExit()
    local camp = workspace:FindFirstChild("BaseCamp")
    return camp and camp:FindFirstChild("Exit")
end

local function inCamp()
    return workspace:GetAttribute("InCamp") == true
end

local function findRescue()
    local best, bestRank = nil, math.huge
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.ActionText == "Take this rescue" and d.Enabled then
            local rank = RANK[d.ObjectText:match("%((%a+)%)") or ""] or 4
            if rank < bestRank then best, bestRank = d, rank end
        end
    end
    return best
end

local function takeRescue(my)
    local prompt = findRescue()
    if not prompt then status("ไม่เจอกระดานรับเคส ยืนใกล้กระดานแล้วลองใหม่") return false end
    local at_ = prompt.Parent
    local pos = at_:IsA("Attachment") and at_.WorldPosition or at_:GetPivot().Position
    local reach = math.max(prompt.MaxActivationDistance - 3, 3)
    status("ไปรับเคส " .. prompt.ObjectText)
    if not step(pos, my, reach) then offroad(pos, my) end
    for _ = 1, 3 do
        if my ~= token then return false end
        if workspace:GetAttribute("Mission") ~= nil then return true end
        press(prompt)
        task.wait(2)
    end
    return workspace:GetAttribute("Mission") ~= nil
end

-- เลือกทางที่ระยะสั้นกว่าจากตัวเลขบนหน้าจอ ถ้าอ่านไม่ได้ใช้ Old Trail
local function chooseStart()
    local zone, best = 1, math.huge
    for _, d in ipairs(lp.PlayerGui:GetDescendants()) do
        local far = d:IsA("TextLabel") and tonumber(d.Text:match("About (%d+) m"))
        if far and far < best then
            local id = 1
            for _, o in ipairs(d.Parent:GetDescendants()) do
                if o:IsA("TextLabel") and o.Text:upper():find("WATERFALL") then id = 2 end
            end
            zone, best = id, far
        end
    end
    status("เลือกจุดเริ่ม " .. (zone == 2 and "Waterfall Trail" or "Old Trail"))
    RS:WaitForChild("CampAction"):FireServer("Zone", zone)
end

local function leaveCamp(my)
    local exit = campExit()
    if not exit then return end
    status("เดินเข้าทางป่า")
    abort = function() return not inCamp() end
    offroad(exit.Position, my)
    abort = nil
    local t = os.clock()
    while my == token and inCamp() and os.clock() - t < 15 do task.wait(0.5) end
    if not inCamp() then task.wait(5) end -- รอแมพโหลด
end

local function farmStep(my)
    if lp:GetAttribute("EndScreen") then
        status("จบรอบ เริ่มใหม่")
        RS:WaitForChild("RunAction"):FireServer("Again")
        task.wait(10)
        return
    end
    local c = body()
    if not c then task.wait(2) return end
    abort = nil
    if inCamp() and not c:GetAttribute("Carry") then
        if workspace:GetAttribute("Mission") == nil and not takeRescue(my) then task.wait(3) return end
        if my == token then
            task.wait(1.5) -- รอหน้า Where do you want to start?
            chooseStart()
            task.wait(1)
            leaveCamp(my)
        end
        return
    end
    if not c:GetAttribute("Carry") then
        goHiker(my) -- ถึงจะเดินไม่สุดทาง ถ้าอยู่ใกล้พอก็ลองเลย
        local h, _, _, r = hiker(), body()
        if my ~= token then return end
        if not h or not r then task.wait(3) return end
        local d = flat(r.Position, h:GetPivot().Position)
        if d > 10 then status("เดินไม่ถึง เหลือ " .. math.floor(d) .. " studs") task.wait(3) return end
        if not pickUp(my) then task.wait(4) return end
    end
    goBase(my)
    task.wait(5)
end

local function farm(my)
    while farming and my == token do
        local ok, err = pcall(farmStep, my)
        if not ok then
            warn("[cat hub]", err)
            status("error: " .. tostring(err))
            task.wait(3)
        end
    end
end

local function halt()
    token = token + 1
    sprint(false)
    local _, h, r = body()
    if h then h:MoveTo(r.Position) end
end

local function run(fn)
    halt()
    local my = token
    task.spawn(function()
        local ok, err = pcall(fn, my)
        if not ok then warn("[cat hub]", err) status("error: " .. tostring(err)) end
        if my == token then sprint(false) end
    end)
end

---------------- เมนูเล็ก (ลากได้) ----------------
local UIS = game:GetService("UserInputService")
local gui = Instance.new("ScreenGui")
gui.Name, gui.ResetOnSpawn, gui.DisplayOrder = "RescueAutoFarm", false, 100
gui.Parent = (gethui and gethui()) or lp:WaitForChild("PlayerGui")

local box = Instance.new("Frame", gui)
box.Size, box.Position = UDim2.fromOffset(190, 168), UDim2.new(0, 90, 0.3, 0)
box.BackgroundColor3, box.Active = Color3.fromRGB(25, 25, 30), true

local function item(class, y, h, text)
    local o = Instance.new(class, box)
    o.Position, o.Size, o.Text = UDim2.fromOffset(4, y), UDim2.new(1, -8, 0, h), text
    o.BackgroundColor3, o.TextColor3 = Color3.fromRGB(50, 50, 62), Color3.new(1, 1, 1)
    o.TextSize, o.TextWrapped = 14, true
    return o
end

local bar = item("TextLabel", 4, 28, "≡ ลากตรงนี้")
bar.Active = true
local button = item("TextButton", 36, 36, "ออโต้ฟาร์ม: ปิด")
local label = item("TextLabel", 76, 48, "พร้อม")
status = function(t) label.Text = t end

local speedBtn = item("TextButton", 128, 36, "TP Walk: +" .. tpSpeed)
speedBtn.Activated:Connect(function()
    tpSpeed = tpSpeed >= 50 and 0 or tpSpeed + 10
    speedBtn.Text = "TP Walk: +" .. tpSpeed
end)

button.Activated:Connect(function()
    farming = not farming
    abort = nil
    lp:SetAttribute("NeverHurt", farming or nil)
    button.Text = "ออโต้ฟาร์ม: " .. (farming and "เปิด" or "ปิด")
    if farming then run(farm) else halt() status("หยุดแล้ว") end
end)

local drag, dragStart, boxStart
local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
bar.InputBegan:Connect(function(i)
    if isPress(i) then drag, dragStart, boxStart = i, i.Position, box.Position end
end)
local moveConn = UIS.InputChanged:Connect(function(i)
    if drag and (i == drag or (drag.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement)) then
        local d = i.Position - dragStart
        box.Position = boxStart + UDim2.fromOffset(d.X, d.Y)
    end
end)
local endConn = UIS.InputEnded:Connect(function(i)
    if drag and (i == drag or i.UserInputType == Enum.UserInputType.MouseButton1) then drag = nil end
end)

if getgenv then
    getgenv().RescueFarmStop = function()
        farming = false
        halt()
        lp:SetAttribute("NeverHurt", nil)
        moveConn:Disconnect()
        endConn:Disconnect()
        gui:Destroy()
    end
end
