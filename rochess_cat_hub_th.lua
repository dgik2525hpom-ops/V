-- ============================================================
-- RoChess Advisor (cat hub Edition - WindUI + ปุ่มวงกลม)
-- แปลภาษาไทยเต็มรูปแบบ + แยกหมวดหมู่ชัดเจน
-- ============================================================

local previous = _G.RoChessAdvisor
local saved = previous and previous.Config
if previous and previous.Unload then pcall(previous.Unload) end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Http = game:GetService("HttpService")
local Storage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Input = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

local appModule = Storage:WaitForChild("ChessClient"):WaitForChild("App")
local engineModule = Storage:WaitForChild("Chess"):WaitForChild("Engine")
local appLoaded, App = pcall(require, appModule)
local engineLoaded, ChessEngine = pcall(require, engineModule)
assert(appLoaded, App)
assert(engineLoaded, ChessEngine)

local GameBot = require(Storage.Chess:WaitForChild("VortexBot"))
local GameConfig = require(Storage.Chess:WaitForChild("Config"))

local gameMax = 100
for _, bot in ipairs(GameConfig.BOTS) do
    gameMax = math.max(gameMax, bot.rating or 0)
end

-- ตั้งค่า UI หลัก (WindUI)
local HUB_NAME = "cat hub | RoChess"
local LOGO_ID  = 83194634622689

local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

local Config = {
    Enabled = true,
    AutoPlay = false,
    Provider = (Input.TouchEnabled and not Input.KeyboardEnabled) and "Game engine" or "Stockfish",
    Full = true,
    Elo = 3190,
    GameElo = gameMax,
    GameFull = true,
    ThinkingMode = "Fixed",
    ThinkTime = 700,
    Arrows = true,
    YourTurn = true,
    Variation = true,
}

local settingsPath = "rochess-advisor.json"
local setupCommand = "& ([scriptblock]::Create((irm 'https://raw.githubusercontent.com/Toluwerr/Scripts-/main/rochess-helper/Install.ps1'))) -AutoStart"
local restartCommand = [=[& "$env:LOCALAPPDATA\RoChessAdvisor\Watch.ps1"]=]

if not saved and type(readfile) == "function" and type(isfile) == "function" then
    local ok, value = pcall(function()
        if isfile(settingsPath) then
            return Http:JSONDecode(readfile(settingsPath))
        end
        return nil
    end)
    if ok then saved = value end
end

if type(saved) == "table" then
    for key, value in pairs(Config) do
        if type(saved[key]) == type(value) then
            Config[key] = saved[key]
        end
    end
end

Config.Elo = math.clamp(Config.Elo, 100, 10000)
Config.ThinkTime = math.clamp(Config.ThinkTime, 100, 3000)
if Config.ThinkingMode ~= "Adaptive" then Config.ThinkingMode = "Fixed" end
if Config.Provider ~= "Stockfish" and Config.Provider ~= "Game engine" then Config.Provider = "Game engine" end
Config.GameElo = math.clamp(Config.GameElo, 100, gameMax)

local function save()
    if type(writefile) == "function" then
        pcall(function() writefile(settingsPath, Http:JSONEncode(Config)) end)
    end
end

local Running = true
local State = {
    Generation = 0,
    Connected = false,
    EloMin = 1320,
    EloMax = 3190,
    Status = "กำลังเชื่อมต่อ...",
    Requests = 0,
    Discarded = 0,
    Errors = 0,
}

local controls = {}
local connections = {}
local arrowKey = "stockfish-advisor"
local draw
local Window
local toggleGui
local updateStrength

-- ฟังก์ชันช่วยตั้งค่าข้อความ/สถานะ
local function text(control, value)
    if not Running then return end
    if type(setthreadidentity) == "function" then setthreadidentity(8) end
    local ctrl = controls[control]
    if not ctrl then return end
    pcall(function()
        if ctrl.SetDesc then
            ctrl:SetDesc(tostring(value or ""))
        elseif ctrl.Set then
            ctrl:Set(tostring(value or ""))
        end
    end)
end

local function status(value)
    if State.Status ~= value then
        State.Status = value
        text("Status", value)
    end
end

local function notify(title, content, dur)
    pcall(function()
        WindUI:Notify({
            Title = tostring(title or HUB_NAME),
            Content = tostring(content or ""),
            Duration = dur or 3,
        })
    end)
end

local function hide()
    local board = State.ArrowBoard
    if board and board.arrows and board.arrows[arrowKey] then
        pcall(board.setArrow, board, arrowKey, nil)
    end
    State.ArrowBoard, State.Arrow = nil, nil
end

local function invalidate()
    State.Generation += 1
    State.Result = nil
    State.Pending = nil
    State.Key = nil
    hide()
end

local function changed()
    State.AutoAttempt = nil
    invalidate()
    save()
end

-- ระบบเชื่อมต่อ Stockfish Helper (Windows)
local function call(endpoint, payload)
    local send = request or http_request
    if type(send) ~= "function" then error("Executor ไม่รองรับ HTTP Request") end
    local options = {
        Url = "http://127.0.0.1:24819" .. endpoint,
        Method = payload and "POST" or "GET",
        Headers = {},
    }
    if payload then
        options.Headers["Content-Type"] = "application/json"
        options.Headers.Authorization = "Bearer " .. tostring(State.Token)
        options.Body = Http:JSONEncode(payload)
    end
    local response = send(options)
    if type(response) ~= "table" or type(response.Body) ~= "string" then
        error("Helper ไม่ตอบสนอง")
    end
    local parsed, decoded = pcall(Http.JSONDecode, Http, response.Body)
    if not parsed then
        error("ไม่พบ Stockfish Helper กรุณาเปิดแท็บวิธีติดตั้ง", 0)
    end
    if tonumber(response.StatusCode) ~= 200 then
        error(type(decoded) == "table" and decoded.error or "คำขอไปยัง Helper ล้มเหลว")
    end
    return decoded
end

local function connectHelper()
    local data = call("/health")
    if not Running then return end
    assert(type(data.name) == "string" and data.name:match("^Stockfish ") and type(data.token) == "string", "การตอบกลับจาก Helper ไม่ถูกต้อง")
    assert(data.ready ~= false, "Stockfish กำลังรีสตาร์ท กรุณารอสักครู่")
    State.Token, State.Engine, State.Connected = data.token, data.name, true
    State.LastError = nil
    if type(data.elo) == "table" and type(data.elo.min) == "number" and type(data.elo.max) == "number" then
        State.EloMin, State.EloMax = data.elo.min, data.elo.max
        Config.Elo = math.clamp(Config.Elo, State.EloMin, State.EloMax)
    end
    if Config.Provider == "Stockfish" then
        text("Engine", data.name)
    end
    State.UpdateWarning = data.warning
end

-- ระบบอ่านกระดานหมากรุก
local function snapshot()
    local session = App.session
    local board = App.board
    if not session or not board or not board.frame or not board.frame.Parent then
        return nil, "กรุณาเปิดกระดานหมากรุก"
    end
    if session.kind ~= "bot" and session.kind ~= "online" then
        return nil, "กรุณาเริ่มเกมก่อน"
    end
    if session.over then
        return nil, "จบเกมแล้ว"
    end
    if session.variant and session.variant ~= "standard" and session.variant ~= "chess960" then
        return nil, "โหมดนี้ไม่รองรับโดยเอ็นจิ้นที่เลือก"
    end
    if session.summonPly or session.summons and next(session.summons) then
        return nil, "ไม่รองรับตำแหน่งที่ถูกดัดแปลง"
    end
    local ply = tonumber(session.viewPly) or #(session.ucis or {})
    local engine = session:engineAt(ply)
    local fen = engine:getFen()
    local turn = fen:match(" ([wb]) ")
    local reviewing = ply < #(session.ucis or {})
    if (Config.YourTurn or Config.AutoPlay) and not reviewing then
        local own = session.myColor
        if own and (turn == "w" and own ~= 1 or turn == "b" and own ~= -1) then
            return nil, "รอตาเดินของคุณ..."
        end
    end
    local moves = {}
    local startFen = session.startFen or engine.startFen
    if type(startFen) == "string" and not session.summonPly then
        for index = 1, math.min(ply, #(session.ucis or {})) do
            moves[index] = session.ucis[index]
        end
    end
    return {
        Session = session,
        Board = board,
        Engine = engine,
        Fen = fen,
        StartFen = type(startFen) == "string" and startFen or fen,
        Moves = moves,
        Ply = ply,
        Chess960 = session.variant == "chess960",
    }
end

local function formatMove(move)
    if type(move) ~= "string" then return "ไม่มีตาเดินที่ถูกกติกา" end
    return move:sub(1, 2) .. " → " .. move:sub(3, 4) .. (#move == 5 and " = " .. move:sub(5, 5):upper() or "")
end

local function thinkingTime(item, mode)
    if (mode or Config.ThinkingMode) ~= "Adaptive" then return Config.ThinkTime end
    local engine = item.Engine
    local moves = engine:legalMoves()
    local count = #moves
    if count <= 1 then return 100 end
    local tactical, promotions = 0, 0
    for _, move in ipairs(moves) do
        local _, to = ChessEngine.moveSquares64(move)
        local promotion = ChessEngine.movePromo(move)
        local capture = engine:pieceAt(to) ~= 0 or ChessEngine.moveFlag(move) == ChessEngine.F_EP
        if capture or promotion ~= 0 then tactical += 1 end
        if promotion ~= 0 then promotions += 1 end
    end
    local board = item.Fen:match("^([^ ]+)") or ""
    local _, pieces = board:gsub("[prnbqkPRNBQK]", "")
    local budget = 250 + math.min(count, 50) * 22 + pieces * 12 + tactical / count * 1000
    if engine:inCheck() then budget += 600 end
    if promotions > 0 then budget += 300 end
    if pieces <= 8 then budget *= 1.25 end
    local session = item.Session
    local side = item.Fen:match(" ([wb]) ") == "w" and 1 or -1
    local remaining = session and session.clocks and tonumber(session.clocks[side])
    if remaining and remaining == remaining and remaining < math.huge and item.Ply == #(session.ucis or {}) then
        if session.kind == "online" and type(session.turnStart) == "number" and type(App.serverNow) == "function" then
            local ok, now = pcall(App.serverNow)
            if ok and type(now) == "number" then
                remaining -= math.max(0, now - session.turnStart) * 1000
            end
        end
        local reserve = 250 + math.clamp(State.TransportMs or 0, 0, 2000)
        local available = math.max(0, remaining - reserve)
        local increment = math.max(0, tonumber(session.tc and session.tc.inc) or 0) * 1000
        local movesLeft = math.clamp(32 - math.floor((item.Ply or 0) / 3), 12, 32)
        local allowance = math.min(available / movesLeft + increment * .65, available * .45)
        budget = math.min(budget, math.max(100, allowance))
    end
    return math.clamp(math.floor(budget / 50) * 50, 100, 3000)
end

local function analyzeGame(item, generation)
    local rating = Config.GameFull and gameMax or Config.GameElo
    local closest, delta
    for _, bot in ipairs(GameConfig.BOTS) do
        local difference = math.abs((bot.rating or 0) - rating)
        if not delta or difference < delta then
            closest, delta = bot, difference
        end
    end
    local persona = table.clone(closest or {})
    persona.rating, persona.time = rating, (item.ThinkTime or Config.ThinkTime) / 1000
    if Config.GameFull then
        persona.noise, persona.blunder, persona.depth = 0, 0, 20
    end
    local uci, info = GameBot.think(item.StartFen, item.Moves, persona, {
        slice = .004,
        cancelled = function()
            return not Running or State.Generation ~= generation or Config.Provider ~= "Game engine"
        end,
    })
    info = type(info) == "table" and info or {}
    return {
        fen = item.Fen,
        move = uci,
        pv = uci and { uci } or {},
        depth = info.depth,
        score = type(info.score) == "number" and { type = "cp", value = info.score } or nil,
    }
end

local function accept(result, item, generation)
    if not Running or State.Generation ~= generation or State.Snapshot ~= item or result.fen ~= item.Fen then
        State.Discarded += 1
        return
    end
    local current = snapshot()
    if not current or current.Session ~= item.Session or current.Fen ~= item.Fen or current.Ply ~= item.Ply then
        State.Discarded += 1
        return
    end
    if result.move and not item.Engine:moveFromUci(result.move) then
        State.LastError = "ตาเดินที่แนะนำไม่ถูกต้องในตำแหน่งปัจจุบัน"
        State.Errors += 1
        status("กระดานเปลี่ยน กำลังรีเฟรช...")
        invalidate()
        return
    end
    State.Result = result
    State.ResultSnapshot = item
    text("Move", formatMove(result.move))
    local evaluation = "—"
    if result.score then
        local side = item.Fen:match(" ([wb]) ") == "w" and 1 or -1
        local value = result.score.value * side
        evaluation = result.score.type == "mate" and ("รุกฆาตใน " .. tostring(value)) or string.format("%+.2f", value / 100)
    end
    text("Evaluation", evaluation .. (result.depth and (" | ความลึก " .. result.depth) or ""))
    text("Line", Config.Variation and table.concat(result.pv or {}, "  ") or "-")
    status(result.move and "พร้อมใช้งาน" or "ไม่มีตาเดิน")
    if draw then draw() end
end

local function visible(frame)
    local item = frame
    while item do
        if item:IsA("GuiObject") and not item.Visible then return false end
        if item:IsA("ScreenGui") and not item.Enabled then return false end
        item = item.Parent
    end
    return true
end

draw = function()
    local result, item = State.Result, State.ResultSnapshot
    if not Config.Enabled or not Config.Arrows or not result or not result.move or not item or App.board ~= item.Board or not visible(item.Board.frame) then
        hide()
        return
    end
    local board = item.Board
    local from = ChessEngine.algToIndex64(result.move:sub(1, 2))
    local to = ChessEngine.algToIndex64(result.move:sub(3, 4))
    local entry = board.arrows and board.arrows[arrowKey]
    if State.ArrowBoard == board and entry and entry.from == from and entry.to == to then return end
    hide()
    board:setArrow(arrowKey, from, to, Color3.fromRGB(150, 190, 70), .15)
    State.ArrowBoard = board
    State.Arrow = { From = from, To = to, Move = result.move, Native = true }
end

local function autoPlay()
    if not Running or not Config.Enabled or not Config.AutoPlay or State.AutoBusy then return false end
    local result, item = State.Result, State.ResultSnapshot
    local session = App.session
    if not result or not result.move or not item or session ~= item.Session or App.board ~= item.Board then return false end
    if session.over or session.kind ~= "bot" and session.kind ~= "online" then return false end
    local ply = #(session.ucis or {})
    if session.viewPly ~= ply or item.Ply ~= ply or session.myColor ~= 1 and session.myColor ~= -1 then return false end
    if not session:isMyTurn() or not visible(item.Board.frame) then return false end
    local engine = session:engineAt(ply)
    local fen = engine:getFen()
    if fen ~= item.Fen or result.fen ~= fen then return false end
    local side = fen:match(" ([wb]) ") == "w" and 1 or -1
    if side ~= session.myColor then return false end
    local encoded = engine:moveFromUci(result.move)
    if not encoded then return false end
    local previous = State.AutoAttempt
    local same = previous and previous.Session == session and previous.Ply == ply and previous.Fen == fen
    if same and (previous.Count >= 2 or os.clock() - previous.At < 3) then return false end
    local from, to = ChessEngine.moveSquares64(encoded)
    local promotion = ChessEngine.movePromo(encoded)
    local attempt = { Session = session, Ply = ply, Fen = fen, Count = same and previous.Count + 1 or 1, At = os.clock() }
    State.AutoAttempt, State.AutoBusy = attempt, true
    local ok, accepted = pcall(App.onBoardMove, from, to, promotion, false)
    State.AutoBusy = false
    if not Running then return false end
    if not ok then
        State.LastError = tostring(accepted)
        State.Errors += 1
        status("เดินหมากไม่ได้")
        return false
    end
    if accepted == true then
        State.AutoMoves = (State.AutoMoves or 0) + 1
        status("เดินหมากให้แล้ว")
        return true
    end
    status("ระบบไม่ยอมรับตาเดิน")
    return false
end

local function unload()
    if not Running then return end
    Running = false
    invalidate()
    save()
    for _, connection in ipairs(connections) do
        pcall(function() connection:Disconnect() end)
    end
    if toggleGui then pcall(function() toggleGui:Destroy() end) end
    if Window then pcall(function() Window:Destroy() end) end
    if _G.RoChessAdvisor and _G.RoChessAdvisor.Config == Config then
        _G.RoChessAdvisor = nil
    end
end

-- ============================================================
-- สร้างหน้าต่าง WindUI + แยกหมวดหมู่ภาษาไทย
-- ============================================================
Window = WindUI:CreateWindow({
    Title = HUB_NAME,
    Icon = "star",
    Author = "by cat hub (RoChess v1.4)",
})
Window:EditOpenButton({ Enabled = false })

-- ปุ่มวงกลมลากย้ายได้สำหรับเปิด/ปิด UI บนมือถือและคอม
toggleGui = Instance.new("ScreenGui")
toggleGui.Name = "CatHubRoChessToggle"
toggleGui.ResetOnSpawn = false
toggleGui.DisplayOrder = 999999
if not pcall(function() toggleGui.Parent = (gethui and gethui()) or CoreGui end) then
    toggleGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local btn = Instance.new("ImageButton")
btn.Size = UDim2.fromOffset(55, 55)
btn.Position = UDim2.new(0, 20, 0.4, 0)
btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
btn.Image = "rbxthumb://type=Asset&id=" .. LOGO_ID .. "&w=150&h=150"
btn.ScaleType = Enum.ScaleType.Crop
btn.Parent = toggleGui
Instance.new("UICorner", btn).CornerRadius = UDim.new(0.5, 0)

local current, startInput, startPos, moved
local function isPress(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch
end
connections[#connections + 1] = btn.InputBegan:Connect(function(input)
    if isPress(input) then
        current, moved = input, false
        startInput, startPos = input.Position, btn.Position
    end
end)
connections[#connections + 1] = Input.InputChanged:Connect(function(input)
    if current and (input == current or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local d = input.Position - startInput
        moved = moved or d.Magnitude > 10
        if moved then
            btn.Position = startPos + UDim2.fromOffset(d.X, d.Y)
        end
    end
end)
connections[#connections + 1] = Input.InputEnded:Connect(function(input)
    if current and isPress(input) and (input == current or input.UserInputType == Enum.UserInputType.MouseButton1) then
        current = nil
        if not moved then Window:Toggle() end
    end
end)

-- สร้างแท็บแยกหมวดหมู่ชัดเจน
local TabMain     = Window:Tab({ Title = "หน้าหลัก", Icon = "star" })
local TabEngine   = Window:Tab({ Title = "เอ็นจิ้น & ความแรง", Icon = "cpu" })
local TabVisual   = Window:Tab({ Title = "การแสดงผล", Icon = "eye" })
local TabHelp     = Window:Tab({ Title = "วิธีติดตั้ง (PC)", Icon = "book-open" })
local TabSettings = Window:Tab({ Title = "ตั้งค่า", Icon = "settings" })
pcall(function() TabMain:Select() end)

-- 1. แท็บหน้าหลัก
local secControl = TabMain:Section({ Title = "ควบคุมผู้ช่วย", Opened = true })
controls.Enabled = secControl:Toggle({
    Title = "เปิดใช้งานผู้ช่วย (Advisor)",
    Desc = "วิเคราะห์และแนะนำตาเดินที่ดีที่สุด",
    Value = Config.Enabled,
    Callback = function(value)
        Config.Enabled = value
        if not value then
            Config.AutoPlay = false
            if controls.AutoPlay and controls.AutoPlay.Set then
                pcall(function() controls.AutoPlay:Set(false) end)
            end
        end
        changed()
    end,
})

controls.AutoPlay = secControl:Toggle({
    Title = "เดินหมากอัตโนมัติ (Auto Play)",
    Desc = "ให้บอทเดินหมากตามคำแนะนำเมื่อถึงตาเรา",
    Value = Config.AutoPlay,
    Callback = function(value)
        Config.AutoPlay = value
        if value then
            Config.Enabled = true
            if controls.Enabled and controls.Enabled.Set then
                pcall(function() controls.Enabled:Set(true) end)
            end
        end
        changed()
    end,
})

local secStatus = TabMain:Section({ Title = "ผลการวิเคราะห์ล่าสุด", Opened = true })
controls.Status     = secStatus:Paragraph({ Title = "สถานะระบบ", Desc = "กำลังเชื่อมต่อ..." })
controls.Move       = secStatus:Paragraph({ Title = "ตาเดินที่แนะนำ", Desc = "รอตำแหน่งหมาก..." })
controls.Evaluation = secStatus:Paragraph({ Title = "ค่าประเมิน (Score)", Desc = "—" })
controls.Line       = secStatus:Paragraph({ Title = "แนวเดินล่วงหน้า (PV Line)", Desc = "-" })

-- 2. แท็บเอ็นจิ้น & ความแรง
local secEngine = TabEngine:Section({ Title = "เลือกเอ็นจิ้น", Opened = true })
controls.Engine = secEngine:Paragraph({ Title = "เอ็นจิ้นที่ใช้งานอยู่", Desc = "กำลังโหลด..." })

controls.Provider = secEngine:Dropdown({
    Title = "ตัวประมวลผล (Engine)",
    Values = { "Game engine", "Stockfish" },
    Value = Config.Provider,
    Callback = function(value)
        Config.Provider = value
        State.RetryAt = 0
        changed()
        if updateStrength then updateStrength() end
    end,
})

secEngine:Paragraph({
    Title = "คำแนะนำสำหรับมือถือ",
    Desc = "บนมือถือ/แท็บเล็ต แนะนำให้ใช้ Game engine (VortexBot) ในตัวเกม เพราะไม่ต้องต่อคอมพิวเตอร์",
})

local secStrength = TabEngine:Section({ Title = "ความแรงและเวลาคิด", Opened = true })
controls.Elo = secStrength:Slider({
    Title = "ระดับความเก่ง (Elo)",
    Step = 10,
    Value = {
        Min = 100,
        Max = gameMax + 10,
        Default = Config.Provider == "Game engine"
            and (Config.GameFull and gameMax + 10 or Config.GameElo)
            or (Config.Full and State.EloMax + 10 or Config.Elo),
    },
    Callback = function(value)
        value = tonumber(value) or gameMax
        if Config.Provider == "Game engine" then
            Config.GameFull = value > gameMax
            if not Config.GameFull then Config.GameElo = value end
        else
            Config.Full = value > State.EloMax
            if not Config.Full then Config.Elo = value end
        end
        changed()
    end,
})

controls.MaxEloToggle = secStrength:Toggle({
    Title = "ใช้ความแรงสูงสุด (Max Strength)",
    Desc = "เปิดเพื่อปิดการจำกัด Elo และใช้พลังเอ็นจิ้นเต็มที่",
    Value = Config.Provider == "Game engine" and Config.GameFull or Config.Full,
    Callback = function(value)
        if Config.Provider == "Game engine" then
            Config.GameFull = value
        else
            Config.Full = value
        end
        changed()
    end,
})

controls.Thinking = secStrength:Dropdown({
    Title = "โหมดเวลาคิด",
    Values = { "Fixed", "Adaptive" },
    Value = Config.ThinkingMode,
    Callback = function(value)
        Config.ThinkingMode = value
        changed()
    end,
})

controls.FixedTime = secStrength:Slider({
    Title = "เวลาคิดแบบคงที่ (ms)",
    Step = 100,
    Value = { Min = 100, Max = 3000, Default = Config.ThinkTime },
    Callback = function(value)
        Config.ThinkTime = tonumber(value) or 700
        changed()
    end,
})

controls.Budget = secStrength:Paragraph({
    Title = "เวลาคิดที่ใช้ล่าสุด",
    Desc = "Fixed: " .. tostring(Config.ThinkTime) .. " ms",
})

local secConn = TabEngine:Section({ Title = "การเชื่อมต่อ Stockfish (PC)", Opened = true })
controls.Reconnect = secConn:Button({
    Title = "เชื่อมต่อ Stockfish ใหม่",
    Desc = "กดเพื่อลองเชื่อมกับ Helper บน Windows อีกครั้ง",
    Callback = function()
        State.Connected = false
        State.LastError = nil
        State.RetryAt = 0
        invalidate()
        status("กำลังเชื่อมต่อ Stockfish ใหม่...")
    end,
})

-- 3. แท็บการแสดงผล
local secVisual = TabVisual:Section({ Title = "ลูกศรและข้อมูลบนกระดาน", Opened = true })
secVisual:Toggle({
    Title = "แสดงลูกศรชี้ตาเดิน",
    Desc = "วาดลูกศรบนกระดานจากช่องเริ่มไปยังช่องปลายทาง",
    Value = Config.Arrows,
    Callback = function(value)
        Config.Arrows = value
        save()
        draw()
    end,
})

secVisual:Toggle({
    Title = "แนะนำเฉพาะตาเรา",
    Desc = "หยุดคำนวณเมื่อเป็นตาเดินของฝ่ายตรงข้าม",
    Value = Config.YourTurn,
    Callback = function(value)
        Config.YourTurn = value
        changed()
    end,
})

secVisual:Toggle({
    Title = "แสดงแนวเดินล่วงหน้า (Show Line)",
    Desc = "แสดงลำดับตาเดินที่เอ็นจิ้นคาดการณ์ในแท็บหน้าหลัก",
    Value = Config.Variation,
    Callback = function(value)
        Config.Variation = value
        save()
        text("Line", value and State.Result and table.concat(State.Result.pv or {}, "  ") or "-")
    end,
})

-- 4. แท็บวิธีติดตั้ง (สำหรับผู้ใช้ Stockfish บน PC)
local secInstall = TabHelp:Section({ Title = "ติดตั้ง Stockfish Helper (Windows)", Opened = true })
secInstall:Paragraph({
    Title = "ขั้นตอนที่ 1",
    Desc = "เปิด PowerShell บนคอมพิวเตอร์ Windows แล้วคัดลอกคำสั่งด้านล่างไปวางเพื่อติดตั้ง (ไม่ต้องใช้สิทธิ์ Admin)",
})
secInstall:Button({
    Title = "คัดลอกคำสั่งติดตั้ง (Setup Command)",
    Desc = "คัดลอกคำสั่ง PowerShell ลงคลิปบอร์ด",
    Callback = function()
        if type(setclipboard) == "function" then
            setclipboard(setupCommand)
            status("คัดลอกคำสั่งติดตั้งแล้ว")
            notify(HUB_NAME, "คัดลอกคำสั่งติดตั้ง Stockfish แล้ว", 2.5)
        end
    end,
})
secInstall:Paragraph({
    Title = "ขั้นตอนที่ 2",
    Desc = "รอโหลดไฟล์ครั้งแรกสักครู่ จากนั้นเลือก Engine เป็น Stockfish ในแท็บเอ็นจิ้น แล้วกดเชื่อมต่อใหม่",
})

local secRepair = TabHelp:Section({ Title = "แก้ไขเมื่อ Stockfish หลุด", Opened = true })
secRepair:Button({
    Title = "คัดลอกคำสั่งรีสตาร์ท (Restart Command)",
    Desc = "ใช้เมื่อตัวช่วยเบื้องหลังถูกปิด",
    Callback = function()
        if type(setclipboard) == "function" then
            setclipboard(restartCommand)
            status("คัดลอกคำสั่งรีสตาร์ทแล้ว")
            notify(HUB_NAME, "คัดลอกคำสั่งรีสตาร์ท Stockfish แล้ว", 2.5)
        end
    end,
})

-- 5. แท็บตั้งค่า
local secSet = TabSettings:Section({ Title = "จัดการสคริปต์", Opened = true })
secSet:Button({
    Title = "รีเฟรชการคำนวณ",
    Desc = "ล้างค่าแคชและวิเคราะห์กระดานใหม่อีกครั้ง",
    Callback = function()
        changed()
        notify(HUB_NAME, "รีเฟรชการวิเคราะห์แล้ว", 2)
    end,
})
secSet:Button({
    Title = "ปิดสคริปต์ (Unload)",
    Desc = "ปิดหน้าต่าง UI, ลบลูกศร และหยุดการทำงานทั้งหมด",
    Callback = unload,
})

updateStrength = function()
    local builtin = Config.Provider == "Game engine"
    text("Engine", builtin and "VortexBot | เอ็นจิ้นในตัวเกม" or (State.Engine or "Stockfish Helper (Windows)"))
    status(builtin and "รอตำแหน่งหมาก..." or "กำลังเชื่อมต่อ Stockfish...")
end
updateStrength()

-- ลูปหลักอ่านกระดาน
local nextSnapshot = 0
connections[#connections + 1] = RunService.Heartbeat:Connect(function()
    if not Running or os.clock() < nextSnapshot then return end
    if type(setthreadidentity) == "function" then setthreadidentity(8) end
    nextSnapshot = os.clock() + .1
    if not Config.Enabled then
        if State.Key then invalidate() end
        status("ปิดใช้งานอยู่")
        return
    end
    local ok, item, reason = pcall(snapshot)
    if not ok then
        State.LastError = tostring(item)
        if State.Key then invalidate() end
        status("รอเปิดกระดาน...")
        return
    end
    if not item then
        if State.Key then invalidate() end
        status(reason)
        return
    end
    local key = item.Fen
        .. "|" .. tostring(item.Session)
        .. "|" .. item.Ply
        .. "|" .. Config.Provider
        .. "|" .. tostring(Config.Full)
        .. "|" .. Config.Elo
        .. "|" .. tostring(Config.GameFull)
        .. "|" .. Config.GameElo
        .. "|" .. Config.ThinkingMode
        .. "|" .. Config.ThinkTime
    if key ~= State.Key then
        invalidate()
        State.Key, State.Snapshot = key, item
        State.Pending = { Item = item, Generation = State.Generation }
        text("Move", "กำลังคำนวณ...")
        text("Evaluation", "—")
        text("Line", "-")
    end
    local drawn, drawError = pcall(draw)
    if not drawn then
        hide()
        State.LastError = tostring(drawError)
        State.Errors += 1
    end
    local played, playError = pcall(autoPlay)
    if not played then
        State.AutoBusy = false
        State.LastError = tostring(playError)
        State.Errors += 1
    end
end)

-- ลูปประมวลผลตาเดิน
task.spawn(function()
    while Running do
        if Config.Provider == "Stockfish" and not State.Connected and os.clock() >= (State.RetryAt or 0) then
            local ok, err = pcall(connectHelper)
            if not ok then
                State.RetryAt = os.clock() + 5
                State.LastError = tostring(err)
                status("Stockfish ออฟไลน์ | ดูแท็บวิธีติดตั้ง")
            end
        end
        if Running and Config.Enabled and (Config.Provider == "Game engine" or State.Connected) and State.Pending then
            local pending = State.Pending
            State.Pending = nil
            local item = pending.Item
            status("กำลังคำนวณ...")
            State.Requests += 1
            local timed, budget = pcall(thinkingTime, item)
            item.ThinkTime = timed and budget or Config.ThinkTime
            if not timed then
                State.LastError = tostring(budget)
                State.Errors += 1
            end
            State.ThinkTimeUsed = item.ThinkTime
            text("Budget", (Config.ThinkingMode == "Adaptive" and "Adaptive: " or "Fixed: ") .. tostring(item.ThinkTime) .. " ms")
            local builtin = Config.Provider == "Game engine"
            local ok, result
            local started = os.clock()
            if builtin then
                ok, result = pcall(analyzeGame, item, pending.Generation)
            else
                ok, result = pcall(call, "/analyze", {
                    fen = item.Fen,
                    startFen = item.StartFen,
                    moves = item.Moves,
                    full = Config.Full,
                    elo = Config.Elo,
                    milliseconds = item.ThinkTime,
                    chess960 = item.Chess960,
                })
            end
            if ok then
                State.TransportMs = math.clamp((State.TransportMs or 0) * .8 + math.max(0, (os.clock() - started) * 1000 - item.ThinkTime) * .2, 0, 2000)
            end
            if ok then
                local applied, err = pcall(accept, result, item, pending.Generation)
                if not applied then
                    State.Errors += 1
                    State.LastError = tostring(err)
                    status("ไม่สามารถอ่านตำแหน่งหมากได้")
                end
            elseif Running and State.Generation == pending.Generation then
                State.LastError = tostring(result)
                State.Connected, State.RetryAt = false, os.clock() + 3
                invalidate()
                status(builtin and "เอ็นจิ้นในเกมไม่พร้อมใช้งาน" or "การเชื่อมต่อ Stockfish หลุด")
            end
        end
        task.wait(.1)
    end
end)

_G.RoChessAdvisor = {
    Build = "1.4-TH",
    Config = Config,
    State = State,
    Unload = unload,
    Refresh = changed,
    Helpers = {
        Snapshot = snapshot,
        FormatMove = formatMove,
        AnalyzeGame = analyzeGame,
        AutoPlay = autoPlay,
        ThinkingTime = thinkingTime,
    },
    Controls = controls,
}

notify(HUB_NAME, "โหลดผู้ช่วยหมากรุกเรียบร้อยแล้ว", 3)
