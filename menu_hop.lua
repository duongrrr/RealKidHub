-- Hub V2 Standalone Menu Hop (No-Key, __ServerBrowser Safe Hop - Anti Error 773)
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local lp = Players.LocalPlayer
local GUI_NAME = "HubV2_MenuHop"

-- Toggle existing GUI if already open
local existing = nil
pcall(function() existing = CoreGui:FindFirstChild(GUI_NAME) end)
if not existing and lp and lp:FindFirstChild("PlayerGui") then
    existing = lp.PlayerGui:FindFirstChild(GUI_NAME)
end
if existing then
    existing.Enabled = not existing.Enabled
    return
end

local API_BASE = "https://raw.banana-hub.xyz/api/data/recent"
local visitedJobs = { [tostring(game.JobId or "")] = true }

local CATEGORIES = {
    { Name = "Full Moon", Queries = { "FullMoon" }, Mode = "api" },
    { Name = "Mirage Island", Queries = { "Mirage" }, Mode = "api" },
    { Name = "Rip Indra", Queries = { "Rip Indra" }, Mode = "api" },
    { Name = "Dough King", Queries = { "Dough King" }, Mode = "api" },
    { Name = "Cake Prince", Queries = { "Cake Prince" }, Mode = "api" },
    { Name = "Cake Queen", Queries = { "Cake Queen" }, Mode = "api" },
    { Name = "Soul Reaper", Queries = { "Soul Reaper" }, Mode = "api" },
    { Name = "Tyrant of Skies", Queries = { "Tyrant of the Skies" }, Mode = "api" },
    { Name = "Darkbeard", Queries = { "Darkbeard" }, Mode = "api" },
    { Name = "Cursed Captain", Queries = { "Cursed Captain" }, Mode = "api" },
    { Name = "Pirate Raid", Queries = { "Raid Castle" }, Mode = "api" },
    { Name = "Server 4 Hours", Queries = { "Near4Hours" }, Mode = "api" },
    { Name = "Haki Colors", Queries = { "Pure Red", "Snow White", "Winter Sky" }, Mode = "api" },
    { Name = "Legendary Swords", Queries = { "Shizu", "Oroshi", "Saishi" }, Mode = "api" },
    { Name = "Kitsune Island", Queries = { "Kitsune" }, Mode = "api" },
    { Name = "Prehistoric Island", Queries = { "Prehistoric" }, Mode = "api" },
    { Name = "Server Ít Người", Queries = { "Asc" }, Mode = "public" },
    { Name = "Server Ngẫu Nhiên", Queries = { "Desc" }, Mode = "public" },
}

local reqFn = request or http_request or (syn and syn.request) or (fluxus and fluxus.request) or (http and http.request)
local function fetchJson(url)
    local body = nil
    if type(reqFn) == "function" then
        local ok, res = pcall(reqFn, { Url = url, Method = "GET" })
        if ok and type(res) == "table" and type(res.Body) == "string" then
            body = res.Body
        end
    end
    if not body then
        local ok, res = pcall(function() return game:HttpGet(url) end)
        if ok and type(res) == "string" then
            body = res
        end
    end
    if not body or body == "" then return nil end
    local okJ, dec = pcall(function() return HttpService:JSONDecode(body) end)
    return (okJ and type(dec) == "table") and dec or nil
end

local function fetchPublicServers(sortOrder)
    local url = "https://games.roblox.com/v1/games/" .. tostring(game.PlaceId) .. "/servers/Public?sortOrder=" .. tostring(sortOrder or "Asc") .. "&limit=100"
    local dec = fetchJson(url)
    local out = {}
    if dec and type(dec.data) == "table" then
        for _, srv in ipairs(dec.data) do
            if type(srv) == "table" and srv.id and srv.playing and srv.maxPlayers and srv.playing < srv.maxPlayers then
                local jid = tostring(srv.id)
                if jid ~= tostring(game.JobId) then
                    table.insert(out, {
                        jobId = jid,
                        placeId = game.PlaceId,
                        players = tonumber(srv.playing) or 0,
                        maxPlayers = tonumber(srv.maxPlayers) or 12,
                        label = "Public Server",
                    })
                end
            end
        end
    end
    return out
end

local function fetchCategoryServers(cat)
    if cat.Mode == "public" then
        return fetchPublicServers(cat.Queries[1]), "public"
    end
    local servers = {}
    local seen = {}
    for _, q in ipairs(cat.Queries) do
        local url = API_BASE .. "?name=" .. HttpService:UrlEncode(q) .. "&limit=30"
        local dec = fetchJson(url)
        local rows = dec and (type(dec.data) == "table" and dec.data or dec)
        if type(rows) == "table" then
            for _, row in ipairs(rows) do
                if type(row) == "table" then
                    local jid = tostring(row.jobid or row.jobId or row.JobId or row.id or "")
                    local plrs = tonumber(row.Players or row.player_count or row.playing) or 0
                    local pid = tonumber(row.placeid or row.placeId) or game.PlaceId
                    if #jid >= 32 and jid:match("^[0-9a-fA-F%-]+$") and plrs < 12 and jid ~= tostring(game.JobId) and not seen[jid] then
                        seen[jid] = true
                        table.insert(servers, {
                            jobId = jid,
                            placeId = pid,
                            players = plrs,
                            maxPlayers = 12,
                            label = tostring(row.name or q),
                        })
                    end
                end
            end
        end
    end
    if #servers > 0 then
        return servers, "api"
    end
    return fetchPublicServers("Asc"), "fallback"
end

local function safeTeleport(jobId, placeId)
    if not jobId or jobId == "" then return false end
    visitedJobs[tostring(jobId)] = true
    local targetPlace = tonumber(placeId) or game.PlaceId
    local sb = ReplicatedStorage:FindFirstChild("__ServerBrowser")
    if sb and targetPlace == game.PlaceId then
        local ok = pcall(function() sb:InvokeServer("teleport", tostring(jobId)) end)
        if ok then return true end
    end
    local ok = pcall(function()
        TeleportService:TeleportToPlaceInstance(targetPlace, tostring(jobId), lp)
    end)
    return ok
end

-- Build UI
local sg = Instance.new("ScreenGui")
sg.Name = GUI_NAME
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local parentOk = pcall(function() sg.Parent = CoreGui end)
if not parentOk or not sg.Parent then
    sg.Parent = lp:WaitForChild("PlayerGui")
end

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.new(0, 540, 0, 340)
main.Position = UDim2.new(0.5, -270, 0.5, -170)
main.BackgroundColor3 = Color3.fromRGB(16, 17, 22)
main.BorderSizePixel = 0
main.Active = true
main.Parent = sg
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 10)
local mainStroke = Instance.new("UIStroke", main)
mainStroke.Color = Color3.fromRGB(235, 190, 55)
mainStroke.Thickness = 1.2
mainStroke.Transparency = 0.35

-- Header (draggable)
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 36)
header.BackgroundColor3 = Color3.fromRGB(22, 24, 32)
header.BorderSizePixel = 0
header.Parent = main
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)

local titleLbl = Instance.new("TextLabel")
titleLbl.Size = UDim2.new(1, -90, 1, 0)
titleLbl.Position = UDim2.new(0, 12, 0, 0)
titleLbl.BackgroundTransparency = 1
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 14
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.TextColor3 = Color3.fromRGB(245, 205, 70)
titleLbl.RichText = true
titleLbl.Text = (getgenv and getgenv().HubDisplayTitle or "Hub V2") .. "  •  Menu Hop"
titleLbl.Parent = header

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 24)
closeBtn.Position = UDim2.new(1, -34, 0.5, -12)
closeBtn.BackgroundColor3 = Color3.fromRGB(185, 50, 55)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 14
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Text = "X"
closeBtn.Parent = header
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
closeBtn.MouseButton1Click:Connect(function()
    sg.Enabled = false
end)

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 28, 0, 24)
minBtn.Position = UDim2.new(1, -66, 0.5, -12)
minBtn.BackgroundColor3 = Color3.fromRGB(45, 48, 62)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 14
minBtn.TextColor3 = Color3.fromRGB(235, 235, 245)
minBtn.Text = "-"
minBtn.Parent = header
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

-- Dragging support (Touch + Mouse)
do
    local dragging, dragStart, startPos = false, nil, nil
    header.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = inp.Position
            startPos = main.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local delta = inp.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- Body container
local body = Instance.new("Frame")
body.Size = UDim2.new(1, -12, 1, -44)
body.Position = UDim2.new(0, 6, 0, 40)
body.BackgroundTransparency = 1
body.Parent = main

local minimized = false
minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized and UDim2.new(0, 540, 0, 38) or UDim2.new(0, 540, 0, 340)
end)

-- Left Sidebar (Categories)
local sidebar = Instance.new("ScrollingFrame")
sidebar.Size = UDim2.new(0, 155, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 3
sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
sidebar.Parent = body
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 8)
local sideLayout = Instance.new("UIListLayout", sidebar)
sideLayout.Padding = UDim.new(0, 4)
local sidePad = Instance.new("UIPadding", sidebar)
sidePad.PaddingTop = UDim.new(0, 6)
sidePad.PaddingBottom = UDim.new(0, 6)
sidePad.PaddingLeft = UDim.new(0, 6)
sidePad.PaddingRight = UDim.new(0, 6)

-- Right Content Panel
local rightPanel = Instance.new("Frame")
rightPanel.Size = UDim2.new(1, -163, 1, 0)
rightPanel.Position = UDim2.new(0, 163, 0, 0)
rightPanel.BackgroundColor3 = Color3.fromRGB(22, 24, 30)
rightPanel.BorderSizePixel = 0
rightPanel.Parent = body
Instance.new("UICorner", rightPanel).CornerRadius = UDim.new(0, 8)

local catTitle = Instance.new("TextLabel")
catTitle.Size = UDim2.new(1, -16, 0, 24)
catTitle.Position = UDim2.new(0, 10, 0, 6)
catTitle.BackgroundTransparency = 1
catTitle.Font = Enum.Font.GothamBold
catTitle.TextSize = 15
catTitle.TextXAlignment = Enum.TextXAlignment.Left
catTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
catTitle.Text = "Full Moon"
catTitle.Parent = rightPanel

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, -16, 0, 18)
statusLbl.Position = UDim2.new(0, 10, 0, 28)
statusLbl.BackgroundTransparency = 1
statusLbl.Font = Enum.Font.Gotham
statusLbl.TextSize = 11
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
statusLbl.TextColor3 = Color3.fromRGB(175, 180, 195)
statusLbl.Text = "Chọn mục bên trái hoặc bấm Làm mới..."
statusLbl.Parent = rightPanel

local refreshBtn = Instance.new("TextButton")
refreshBtn.Size = UDim2.new(0.48, -8, 0, 28)
refreshBtn.Position = UDim2.new(0, 10, 0, 50)
refreshBtn.BackgroundColor3 = Color3.fromRGB(40, 44, 58)
refreshBtn.Font = Enum.Font.GothamSemibold
refreshBtn.TextSize = 12
refreshBtn.TextColor3 = Color3.fromRGB(240, 240, 250)
refreshBtn.Text = "Làm mới danh sách"
refreshBtn.Parent = rightPanel
Instance.new("UICorner", refreshBtn).CornerRadius = UDim.new(0, 6)

local quickHopBtn = Instance.new("TextButton")
quickHopBtn.Size = UDim2.new(0.48, -8, 0, 28)
quickHopBtn.Position = UDim2.new(0.52, -2, 0, 50)
quickHopBtn.BackgroundColor3 = Color3.fromRGB(220, 175, 40)
quickHopBtn.Font = Enum.Font.GothamBold
quickHopBtn.TextSize = 12
quickHopBtn.TextColor3 = Color3.fromRGB(18, 18, 22)
quickHopBtn.Text = "Hop Nhanh Server Đầu"
quickHopBtn.Parent = rightPanel
Instance.new("UICorner", quickHopBtn).CornerRadius = UDim.new(0, 6)

local serverScroll = Instance.new("ScrollingFrame")
serverScroll.Size = UDim2.new(1, -20, 1, -90)
serverScroll.Position = UDim2.new(0, 10, 0, 84)
serverScroll.BackgroundTransparency = 1
serverScroll.BorderSizePixel = 0
serverScroll.ScrollBarThickness = 3
serverScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
serverScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
serverScroll.Parent = rightPanel
local srvLayout = Instance.new("UIListLayout", serverScroll)
srvLayout.Padding = UDim.new(0, 5)

local currentCat = CATEGORIES[1]
local currentServers = {}
local catButtons = {}
local loadingToken = 0

local function clearServerList()
    for _, child in ipairs(serverScroll:GetChildren()) do
        if child:IsA("Frame") then child:Destroy() end
    end
end

local function loadCategory(cat)
    currentCat = cat
    catTitle.Text = cat.Name
    statusLbl.Text = "Đang tải danh sách server..."
    clearServerList()
    currentServers = {}
    for _, item in ipairs(catButtons) do
        local isSel = (item.cat == cat)
        item.btn.BackgroundColor3 = isSel and Color3.fromRGB(220, 175, 40) or Color3.fromRGB(30, 33, 43)
        item.btn.TextColor3 = isSel and Color3.fromRGB(18, 18, 22) or Color3.fromRGB(220, 225, 235)
    end
    loadingToken = loadingToken + 1
    local myToken = loadingToken
    task.spawn(function()
        local list, source = fetchCategoryServers(cat)
        if myToken ~= loadingToken then return end
        currentServers = list or {}
        if #currentServers == 0 then
            statusLbl.Text = "Không tìm thấy server khả dụng. Thử bấm Làm mới!"
            return
        end
        if source == "api" then
            statusLbl.Text = "Tìm thấy " .. tostring(#currentServers) .. " server (Live API)"
        elseif source == "fallback" then
            statusLbl.Text = "API đang trống mục này • Hiện " .. tostring(#currentServers) .. " server công khai ít người"
        else
            statusLbl.Text = "Tìm thấy " .. tostring(#currentServers) .. " server công khai"
        end
        for idx, srv in ipairs(currentServers) do
            if idx > 25 then break end
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, -6, 0, 38)
            row.BackgroundColor3 = Color3.fromRGB(30, 33, 43)
            row.BorderSizePixel = 0
            row.Parent = serverScroll
            Instance.new("UICorner", row).CornerRadius = UDim.new(0, 6)

            local info = Instance.new("TextLabel")
            info.Size = UDim2.new(1, -76, 1, 0)
            info.Position = UDim2.new(0, 10, 0, 0)
            info.BackgroundTransparency = 1
            info.Font = Enum.Font.Gotham
            info.TextSize = 11
            info.TextXAlignment = Enum.TextXAlignment.Left
            info.TextColor3 = Color3.fromRGB(235, 238, 245)
            info.Text = string.format("%s  |  %d/%d người\nID: %s...", srv.label, srv.players, srv.maxPlayers, srv.jobId:sub(1, 14))
            info.Parent = row

            local joinBtn = Instance.new("TextButton")
            joinBtn.Size = UDim2.new(0, 58, 0, 26)
            joinBtn.Position = UDim2.new(1, -66, 0.5, -13)
            joinBtn.BackgroundColor3 = Color3.fromRGB(46, 165, 95)
            joinBtn.Font = Enum.Font.GothamBold
            joinBtn.TextSize = 12
            joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            joinBtn.Text = "Vào"
            joinBtn.Parent = row
            Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 6)
            joinBtn.MouseButton1Click:Connect(function()
                statusLbl.Text = "Đang chuyển vào server " .. srv.jobId:sub(1, 8) .. "..."
                safeTeleport(srv.jobId, srv.placeId)
            end)
        end
    end)
end

for _, cat in ipairs(CATEGORIES) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 28)
    b.BackgroundColor3 = Color3.fromRGB(30, 33, 43)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 11
    b.TextColor3 = Color3.fromRGB(220, 225, 235)
    b.Text = cat.Name
    b.Parent = sidebar
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
    table.insert(catButtons, { cat = cat, btn = b })
    b.MouseButton1Click:Connect(function()
        loadCategory(cat)
    end)
end

refreshBtn.MouseButton1Click:Connect(function()
    loadCategory(currentCat)
end)

quickHopBtn.MouseButton1Click:Connect(function()
    for _, srv in ipairs(currentServers) do
        if not visitedJobs[srv.jobId] then
            statusLbl.Text = "Đang Hop nhanh -> " .. srv.jobId:sub(1, 8) .. "..."
            safeTeleport(srv.jobId, srv.placeId)
            return
        end
    end
    if currentServers[1] then
        statusLbl.Text = "Đang Hop nhanh -> " .. currentServers[1].jobId:sub(1, 8) .. "..."
        safeTeleport(currentServers[1].jobId, currentServers[1].placeId)
    else
        statusLbl.Text = "Chưa có server — bấm Làm mới trước!"
    end
end)

loadCategory(CATEGORIES[1])
