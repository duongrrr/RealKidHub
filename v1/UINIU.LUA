-- Custom Hub UI Adapter for UINIU.LUA API
-- Loads BANANA_UI.LUA from duongrrr/RealKidHub and preserves 100% of UINIU.LUA methods & flags.

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local Library = { Controls = {}, Flags = {}, Windows = {}, Version = "3.0-Custom" }

local AVATAR_FALLBACK = "rbxassetid://96220014754961"
local AVATAR_URL = "https://raw.githubusercontent.com/duongrrr/RealKidHub/refs/heads/main/shared/avatar.png"
local AVATAR_FILE = "tamsieudam_hub_avatar_v2.png"
local BANANA_UI_URL = "https://raw.githubusercontent.com/duongrrr/RealKidHub/refs/heads/main/shared/BANANA_UI.LUA"

local MENU_AVATAR = AVATAR_FALLBACK
do
	local getAsset = getcustomasset or getsynasset
	if getAsset and writefile and isfile then
		local ok, asset = pcall(function()
			if not isfile(AVATAR_FILE) then
				local data = game:HttpGet(AVATAR_URL)
				if data and #data > 100 then
					writefile(AVATAR_FILE, data)
				end
			end
			if isfile(AVATAR_FILE) then
				return getAsset(AVATAR_FILE)
			end
		end)
		if ok and type(asset) == "string" and asset ~= "" then
			MENU_AVATAR = asset
		end
	end
end

Library.Themes = {
	Gold = { Color3.fromRGB(255, 214, 94), Color3.fromRGB(250, 190, 50) },
	Violet = { Color3.fromRGB(124, 96, 246), Color3.fromRGB(98, 146, 246) },
	Rose = { Color3.fromRGB(228, 92, 136), Color3.fromRGB(238, 142, 102) },
	Emerald = { Color3.fromRGB(54, 190, 134), Color3.fromRGB(64, 158, 228) },
	Sunset = { Color3.fromRGB(232, 106, 72), Color3.fromRGB(224, 68, 124) },
	Ice = { Color3.fromRGB(96, 178, 238), Color3.fromRGB(154, 132, 236) },
}
Library.ThemeNames = { "Gold", "Violet", "Rose", "Emerald", "Sunset", "Ice" }
Library.EffectNames = { "None", "Snow", "Rain", "Sakura", "Stars", "Embers", "Bubbles", "Fireflies" }
Library.IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local BananaHub
do
	local ok, res = pcall(function()
		return loadstring(game:HttpGet(BANANA_UI_URL))()
	end)
	if ok and type(res) == "table" and res.Library then
		BananaHub = res
	else
		error("[HubUI Adapter] Failed to load UI library: " .. tostring(res))
	end
end

local BananaLib = BananaHub.Library

local function opts(arg)
	if type(arg) == "table" then return arg end
	if type(arg) == "string" then return { Name = arg, Text = arg } end
	return {}
end

local function registerFlag(flag, ctrl)
	if flag ~= nil and tostring(flag) ~= "" then
		Library.Controls[flag] = ctrl
	end
end

function Library:CreateWindow(o)
	o = opts(o)
	local titleText = tostring(o.Name or o.Title or "Hub")
	local subtitle = tostring(o.Subtitle or o.Desc or "Blox Fruits")
	local themeName = o.Theme or "Gold"
	local themePair = Library.Themes[themeName] or Library.Themes.Gold

	local env = (getgenv and getgenv()) or _G
	if env then env.HubDisplayTitle = titleText end
	if env and type(env.UIColor) == "table" then
		env.UIColor["Logo Image"] = MENU_AVATAR
		env.UIColor["Title Text Color"] = themePair[1]
		env.UIColor["Page Selected Color"] = themePair[1]
		env.UIColor["Toggle Border Color"] = themePair[1]
		env.UIColor["Toggle Checked Color"] = themePair[2]
		env.UIColor["Button Color"] = themePair[1]
		env.UIColor["Slider Highlight Color"] = themePair[1]
		env.UIColor["Dropdown Selected Color"] = themePair[1]
		env.UIColor["Dropdown Selected Check Color"] = themePair[2]
		env.UIColor["Search Icon Highlight Color"] = themePair[1]
		env.UIColor["Section Underline Color"] = themePair[2]
		env.UIColor["Textbox Highlight Color"] = themePair[1]
		env.UIColor["Box Highlight Color"] = themePair[1]
	end

	local bWin = BananaLib:CreateWindow({
		Title = titleText,
		Desc = subtitle,
		Image = MENU_AVATAR,
		MobileScale = 0.88,
		DesktopScale = 1,
	})

	local Window = {
		Alive = true,
		Gui = BananaHub.Gui,
		ThemeName = themeName,
		EffectsEnabled = false,
		EffectsHint = "UI Settings > Menu",
		_Statuses = {},
		_ToggleKey = o.ToggleKey or Enum.KeyCode.LeftControl,
	}
	table.insert(Library.Windows, Window)

	-- Ensure visible immediately on startup
	pcall(function()
		if BananaHub.Gui then BananaHub.Gui.Enabled = true end
		if env then
			env.UIToggled = true
			env.ReadyForGuiLoaded = true
		end
	end)

	function Window:SetEffect(_) end
	function Window:SetEffectOption(_, _) end
	function Window:SetEffectColor(_) end
	function Window:SetBorderAnimation(_) end
	function Window:SetEffectsEnabled(v, _)
		Window.EffectsEnabled = v == true
	end
	function Window:SetOpacity(_) end

	function Window:SetAccent(c1, c2)
		if not env or type(env.UIColor) ~= "table" then return end
		if c1 then
			env.UIColor["Title Text Color"] = c1
			env.UIColor["Page Selected Color"] = c1
			env.UIColor["Toggle Border Color"] = c1
			env.UIColor["Button Color"] = c1
			env.UIColor["Slider Highlight Color"] = c1
			env.UIColor["Dropdown Selected Color"] = c1
		end
		if c2 then
			env.UIColor["Toggle Checked Color"] = c2
			env.UIColor["Section Underline Color"] = c2
			env.UIColor["Dropdown Selected Check Color"] = c2
		end
	end

	function Window:SetTheme(name)
		local pair = Library.Themes[name]
		if pair then
			Window.ThemeName = name
			Window:SetAccent(pair[1], pair[2])
		end
	end

	function Window:SetStatus(key, text)
		Window._Statuses[tostring(key)] = tostring(text or "")
	end

	function Window:ClearStatus(key)
		Window._Statuses[tostring(key)] = nil
	end

	function Window:Notify(arg)
		local n = opts(arg)
		pcall(function()
			BananaLib:Notify({
				Title = tostring(n.Title or "Hub"),
				Description = tostring(n.Content or n.Desc or n.Text or ""),
				Duration = tonumber(n.Duration or n.ShowTime or 3) or 3,
			}, true)
		end)
	end

	function Window:Toggle()
		pcall(function()
			if BananaLib.ToggleUI then BananaLib.ToggleUI() end
		end)
	end

	function Window:SetVisible(v)
		pcall(function()
			local show = v == true
			if env then env.UIToggled = show end
			if BananaHub.Gui then BananaHub.Gui.Enabled = show end
		end)
	end

	function Window:SetToggleKey(key)
		if key then Window._ToggleKey = key end
	end

	function Window:Destroy()
		Window.Alive = false
		pcall(function()
			if BananaLib.DestroyUI then BananaLib.DestroyUI() end
		end)
	end

	local function buildApi(pageObj, fixedSection)
		local api = {}
		local currentSec = fixedSection

		local function getSec()
			if fixedSection then return fixedSection end
			if not currentSec then
				currentSec = pageObj:AddLeftGroupbox("General")
			end
			return currentSec
		end

		function api:Section(arg)
			local sOpt = opts(arg)
			local name = tostring(sOpt.Name or sOpt.Title or sOpt.Text or "Section")
			local sec = pageObj:AddLeftGroupbox(name)
			if not fixedSection then
				currentSec = sec
			end
			return buildApi(pageObj, sec)
		end

		function api:AddParagraph(o2)
			o2 = opts(o2)
			local title = tostring(o2.Title or o2.Name or "")
			local body = tostring(o2.Text or o2.Desc or o2.Content or "")
			local function fmt(t, b)
				if t ~= "" and b ~= "" then return t .. "\n" .. b end
				if t ~= "" then return t end
				return b
			end
			local ok, raw = pcall(function() return getSec():AddLabel(fmt(title, body)) end)
			local inst = (ok and raw and raw.Frame) or nil
			if not inst then
				pcall(function()
					inst = Instance.new("Frame")
					inst.Visible = false
				end)
			end
			if inst and type(inst.SetAttribute) == "function" then
				pcall(function() inst:SetAttribute("RealKidParagraphText", body) end)
			end
			local obj = { Instance = inst }
			function obj:Set(newBody)
				body = tostring(newBody or "")
				if Window.Alive and ok and raw and type(raw.SetText) == "function" then
					pcall(function() raw:SetText(fmt(title, body)) end)
				end
			end
			function obj:SetText(newBody)
				obj:Set(newBody)
			end
			function obj:SetTitle(newTitle)
				title = tostring(newTitle or "")
				if Window.Alive and ok and raw and type(raw.SetText) == "function" then
					pcall(function() raw:SetText(fmt(title, body)) end)
				end
			end
			function obj:SetDesc(newBody)
				obj:Set(newBody)
			end
			return obj
		end

		function api:Label(arg)
			local o2 = opts(arg)
			local text = tostring(o2.Name or o2.Text or o2.Title or "")
			local ok, raw = pcall(function() return getSec():AddLabel(text) end)
			local obj = {}
			function obj:Set(t)
				if Window.Alive and ok and raw and type(raw.SetText) == "function" then
					pcall(function() raw:SetText(tostring(t or "")) end)
				end
			end
			function obj:SetText(t)
				obj:Set(t)
			end
			return obj
		end

		function api:Button(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Button")
			local desc = o2.Desc or o2.Description
			local cb = o2.Callback or o2.Func or function() end
			local safeCb = function()
				local okC, errC = pcall(cb)
				if not okC then warn("[HubUI Button '" .. name .. "'] " .. tostring(errC)) end
			end
			local ok, raw = pcall(function()
				return getSec():AddButton({
					Title = name,
					Desc = desc,
					Callback = safeCb,
				})
			end)
			local obj = {}
			function obj:Fire()
				safeCb()
			end
			function obj:SetText(t)
				if ok and raw and type(raw.SetTitle) == "function" then
					pcall(function() raw:SetTitle(tostring(t or "")) end)
				end
			end
			return obj
		end

		function api:Toggle(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Toggle")
			local desc = o2.Desc or o2.Description
			local flag = o2.Flag
			local val = o2.Default == true
			local cb = o2.Callback or function() end
			local suppress = false
			if flag ~= nil then Library.Flags[flag] = val end

			local function onToggle(v)
				v = v == true
				val = v
				if flag ~= nil then Library.Flags[flag] = v end
				if suppress then return end
				local okC, errC = pcall(cb, v)
				if not okC then warn("[HubUI Toggle '" .. name .. "'] " .. tostring(errC)) end
			end

			local ok, raw = pcall(function()
				return getSec():AddToggle(nil, {
					Text = name,
					Title = name,
					Desc = desc,
					Description = desc,
					Default = val,
					Callback = onToggle,
				})
			end)

			local obj = {}
			function obj:Set(v, silent)
				local target = v == true
				val = target
				if flag ~= nil then Library.Flags[flag] = target end
				if ok and raw and type(raw.SetStage) == "function" then
					suppress = silent == true
					pcall(raw.SetStage, target)
					suppress = false
				elseif not silent then
					pcall(cb, target)
				end
			end
			function obj:Get()
				return val
			end
			registerFlag(flag, obj)
			return obj
		end

		function api:Slider(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Slider")
			local minV = tonumber(o2.Min) or 0
			local maxV = tonumber(o2.Max) or 100
			local val = math.clamp(tonumber(o2.Default) or minV, minV, maxV)
			local flag = o2.Flag
			local cb = o2.Callback or function() end
			local inc = tonumber(o2.Increase or o2.Increment)
			local precise = (o2.Precise == true) or (inc ~= nil and inc < 1)
			local suppress = false
			if flag ~= nil then Library.Flags[flag] = val end

			local function onSlide(v)
				local num = tonumber(v) or val
				val = num
				if flag ~= nil then Library.Flags[flag] = num end
				if suppress then return end
				local okC, errC = pcall(cb, num)
				if not okC then warn("[HubUI Slider '" .. name .. "'] " .. tostring(errC)) end
			end

			local ok, raw = pcall(function()
				return getSec():AddSlider({
					Title = name,
					Text = name,
					Min = minV,
					Max = maxV,
					Default = val,
					Precise = precise,
					Callback = onSlide,
				})
			end)

			local obj = {}
			function obj:Set(v, silent)
				local num = math.clamp(tonumber(v) or val, minV, maxV)
				val = num
				if flag ~= nil then Library.Flags[flag] = num end
				if ok and raw and type(raw.SetValue) == "function" then
					suppress = silent == true
					pcall(raw.SetValue, num)
					suppress = false
				elseif not silent then
					pcall(cb, num)
				end
			end
			function obj:Get()
				return val
			end
			registerFlag(flag, obj)
			return obj
		end

		function api:Dropdown(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Dropdown")
			local list = {}
			if type(o2.Options or o2.List or o2.Values) == "table" then
				for _, v in ipairs(o2.Options or o2.List or o2.Values) do
					table.insert(list, v)
				end
			end
			local multi = (o2.MultiSelect == true) or (o2.Multi == true) or (o2.Selected == true)
			local flag = o2.Flag
			local cb = o2.Callback or function() end
			local val = o2.Default
			if val == nil then
				val = multi and {} or list[1]
			end
			local suppress = false
			local multiMap = {}
			local function syncMultiMapFromTable(tbl)
				multiMap = {}
				if type(tbl) ~= "table" then return end
				for k, v in pairs(tbl) do
					if type(k) == "number" and type(v) == "string" then
						multiMap[v] = true
					elseif type(k) == "string" and v == true then
						multiMap[k] = true
					end
				end
			end
			local function buildMultiArray()
				local arr, seen = {}, {}
				for _, opt in ipairs(list) do
					if multiMap[opt] and not seen[opt] then
						seen[opt] = true
						table.insert(arr, opt)
					end
				end
				for k, on in pairs(multiMap) do
					if on and not seen[k] then
						seen[k] = true
						table.insert(arr, k)
					end
				end
				return arr
			end
			if multi then
				syncMultiMapFromTable(val)
				val = buildMultiArray()
			end
			if flag ~= nil then Library.Flags[flag] = val end

			local function onPick(a, b)
				local outVal = a
				if multi then
					if type(a) == "table" then
						syncMultiMapFromTable(a)
					elseif type(a) == "string" then
						if type(b) == "boolean" then
							multiMap[a] = b and true or nil
						else
							multiMap[a] = (not multiMap[a]) and true or nil
						end
					end
					outVal = buildMultiArray()
				end
				val = outVal
				if flag ~= nil then Library.Flags[flag] = outVal end
				if suppress then return end
				local okC, errC = pcall(cb, outVal)
				if not okC then warn("[HubUI Dropdown '" .. name .. "'] " .. tostring(errC)) end
			end

			local ok, raw = pcall(function()
				return getSec():AddDropdown(nil, {
					Title = name,
					Text = name,
					Values = list,
					Search = o2.Search == true,
					Selected = multi,
					Multi = multi,
					Default = val,
					Callback = onPick,
				})
			end)

			local obj = {}
			function obj:Set(v, silent)
				val = v
				if flag ~= nil then Library.Flags[flag] = v end
				if ok and raw and type(raw.SetValue) == "function" then
					suppress = silent == true
					pcall(function() raw:SetValue(v) end)
					suppress = false
				elseif not silent then
					pcall(cb, v)
				end
			end
			function obj:Get()
				return val
			end
			function obj:Refresh(newOptions)
				if type(newOptions) == "table" then
					list = newOptions
					if ok and raw and type(raw.GetNewList) == "function" then
						pcall(function() raw:GetNewList(newOptions) end)
					end
				end
			end
			registerFlag(flag, obj)
			return obj
		end

		function api:Textbox(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Textbox")
			local placeholder = tostring(o2.Placeholder or "")
			local val = tostring(o2.Default or "")
			local flag = o2.Flag
			local cb = o2.Callback or function() end
			if flag ~= nil then Library.Flags[flag] = val end

			local ok, raw = pcall(function()
				return getSec():AddInput(nil, {
					Title = name,
					Text = name,
					Placeholder = placeholder,
					Default = val ~= "" and val or nil,
					Numeric = o2.Numeric == true or o2.Number == true,
					Callback = function(v)
						val = tostring(v or "")
						if flag ~= nil then Library.Flags[flag] = val end
						local okC, errC = pcall(cb, val)
						if not okC then warn("[HubUI Textbox '" .. name .. "'] " .. tostring(errC)) end
					end,
				})
			end)

			local obj = {}
			function obj:Set(t)
				val = tostring(t or "")
				if flag ~= nil then Library.Flags[flag] = val end
				if ok and raw and type(raw.SetValue) == "function" then
					pcall(raw.SetValue, val)
				end
			end
			function obj:Get()
				return val
			end
			registerFlag(flag, obj)
			return obj
		end

		function api:Keybind(arg)
			local o2 = opts(arg)
			local name = tostring(o2.Name or o2.Text or o2.Title or "Keybind")
			local def = o2.Default or o2.Key or Enum.KeyCode.LeftControl
			local cb = o2.Changed or o2.Callback or function() end
			local val = def

			local ok, raw = pcall(function()
				return getSec():AddKeyBind({
					Title = name,
					Text = name,
					Default = def,
					Callback = function(k)
						val = k or val
						pcall(cb, val)
					end,
				})
			end)

			local obj = {}
			function obj:Set(k)
				val = k
				if ok and raw and type(raw.Set) == "function" then
					pcall(function() raw:Set(k) end)
				end
			end
			function obj:Get()
				return val
			end
			return obj
		end

		function api:ColorPicker(arg)
			local o2 = opts(arg)
			local val = o2.Default or Color3.fromRGB(255, 214, 94)
			local cb = o2.Callback or function() end
			local obj = {}
			function obj:Set(c, silent)
				val = c
				if not silent then pcall(cb, c) end
			end
			function obj:Get()
				return val
			end
			return obj
		end

		return api
	end

	function Window:AddTab(arg)
		local o2 = opts(arg)
		local name = tostring(o2.Name or o2.Title or "Tab")
		local pageObj = bWin:AddTab(name, name)
		return buildApi(pageObj, nil)
	end

	function Window:SelectTab(_) end

	function Window:AddSettingsTab(arg)
		local o2 = opts(arg)
		local tabName = o2.Name or "Settings"
		local tab = Window:AddTab({ Name = tabName, Icon = o2.Icon or "≡" })

		local ui = tab:Section("Interface")
		ui:Dropdown({
			Name = "Theme",
			Options = Library.ThemeNames,
			Default = Window.ThemeName,
			Callback = function(v)
				Window:SetTheme(v)
			end,
		})
		ui:Keybind({
			Name = "Toggle Menu Key",
			Default = Window._ToggleKey,
			Changed = function(key)
				Window:SetToggleKey(key)
			end,
		})

		local menu = tab:Section("Menu")
		menu:Button({
			Name = "Export Debug Log",
			Desc = "Xuất file hub_debug_log.txt & copy log lỗi/trạng thái để gửi fix",
			Callback = function()
				local lines = {}
				local function add(s) table.insert(lines, tostring(s)) end
				add("=== HUB DEBUG LOG ===")
				add("Time: " .. os.date("%Y-%m-%d %H:%M:%S"))
				local execName = "unknown"
				pcall(function() if type(identifyexecutor) == "function" then execName = tostring(identifyexecutor()) end end)
				add("Executor: " .. execName)
				add("PlaceId: " .. tostring(game.PlaceId) .. " | JobId: " .. tostring(game.JobId))

				local lp = Players.LocalPlayer
				pcall(function()
					if not lp then return end
					local data = lp:FindFirstChild("Data")
					if data then
						local lv = data:FindFirstChild("Level")
						add("Level: " .. tostring(lv and lv.Value or "nil"))
						local cur = {}
						for _, c in ipairs(data:GetChildren()) do
							local n = string.lower(c.Name)
							if n:find("candy") or n:find("candies") or n:find("winter") or n:find("christmas") or n:find("holiday") or n:find("beli") or n:find("frag") then
								local okV, v = pcall(function() return c.Value end)
								if okV then table.insert(cur, c.Name .. "=" .. tostring(v)) end
							end
						end
						add("DataCurrencies: " .. table.concat(cur, ", "))
					end
					local char = lp.Character
					local hrp = char and char:FindFirstChild("HumanoidRootPart")
					if hrp then
						add(string.format("HRP Pos: %.1f, %.1f, %.1f | Anchored=%s | BodyClip=%s",
							hrp.Position.X, hrp.Position.Y, hrp.Position.Z,
							tostring(hrp.Anchored), tostring(hrp:FindFirstChild("BodyClip") ~= nil)))
					else
						add("HRP: nil")
					end
					pcall(function()
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						local seat = hum and hum.SeatPart
						local seatStr = seat and (seat.Name .. " (" .. seat.ClassName .. ", Anchored=" .. tostring(seat.Anchored) .. ")") or "nil"
						local drivenStr = "nil"
						local rs = game:GetService("ReplicatedStorage")
						local cFolder = rs:FindFirstChild("Controllers")
						local bcMod = cFolder and cFolder:FindFirstChild("BoatController")
						if bcMod then
							local okBC, bc = pcall(require, bcMod)
							if okBC and bc and type(bc.getDrivenBoat) == "function" then
								local okDB, db = pcall(bc.getDrivenBoat)
								if okDB and db then
									local pp = db.PrimaryPart
									drivenStr = db.Name .. " (PP=" .. tostring(pp and pp.Name) .. ", Anch=" .. tostring(pp and pp.Anchored) .. ", Y=" .. tostring(pp and string.format("%.1f", pp.Position.Y) or "nil") .. ")"
								end
							end
						end
						add("Boat: SeatPart=" .. seatStr .. " | DrivenBoat=" .. drivenStr)
						pcall(function()
							if bcMod then
								local okBC, bc = pcall(require, bcMod)
								if okBC and bc then
									if type(bc.getDrivenBoat) == "function" then
										local okDB, db = pcall(bc.getDrivenBoat)
										if okDB and db and db.PrimaryPart then
											local movers = {}
											for _, ch in ipairs(db.PrimaryPart:GetChildren()) do
												if ch:IsA("BodyMover") or ch:IsA("Constraint") or ch:IsA("LinearVelocity") or ch:IsA("AlignPosition") or ch:IsA("AlignOrientation") or ch:IsA("VectorForce") then
													table.insert(movers, ch.Name .. ":" .. ch.ClassName)
												end
											end
											add("BoatMovers: " .. (#movers > 0 and table.concat(movers, ", ") or "none"))
										end
									end
									if type(bc.getSailing) == "function" then
										local okS, s = pcall(bc.getSailing)
										if okS and type(s) == "table" then
											local keys = {}
											for k, v in pairs(s) do
												table.insert(keys, tostring(k) .. "=" .. tostring(v))
											end
											table.sort(keys)
											add("BoatSailing: " .. table.concat(keys, ", "))
										end
									end
								end
							end
						end)
					end)
				end)

				-- SnowGlobe / Christmas Chimney diagnostics
				pcall(function()
					local envG = (getgenv and getgenv()) or _G
					local sd = envG and envG._SnowGlobeDebug
					if type(sd) == "table" then
						local parts = {}
						for k, v in pairs(sd) do
							table.insert(parts, tostring(k) .. "=" .. tostring(v))
						end
						table.sort(parts)
						add("SnowGlobeDebug: " .. table.concat(parts, " | "))
					else
						add("SnowGlobeDebug: not_called_yet")
					end
					local map = workspace:FindFirstChild("Map")
					local rooms = map and map:FindFirstChild("ChristmasChimneyRooms")
					if rooms then
						local info = {}
						for _, r in ipairs(rooms:GetChildren()) do
							local sg = r:FindFirstChild("SnowGlobe", true)
							local seat = r:FindFirstChild("CannonSeat", true)
							local glass = r:FindFirstChild("SnowGlobeGlass", true)
							local bubble = r:FindFirstChild("Bubble", true)
							local bT = (bubble and bubble:IsA("BasePart")) and string.format("%.2f", bubble.Transparency) or "nil"
							local occ = (seat and seat:IsA("Seat") and seat.Occupant) and seat.Occupant.Parent.Name or "none"
							if sg or seat or glass or bubble then
								table.insert(info, r.Name .. "(sg=" .. tostring(sg ~= nil) .. ",seat=" .. tostring(seat ~= nil) .. ",occ=" .. occ .. ",glass=" .. tostring(glass ~= nil) .. ",bubbleT=" .. bT .. ")")
							end
						end
						add("ChimneyRooms: " .. (#info > 0 and table.concat(info, "; ") or ("children=" .. #rooms:GetChildren())))
					end
					if type(getconnections) == "function" then
						local uis = game:GetService("UserInputService")
						local scrs = {}
						local okC, conns = pcall(getconnections, uis.InputBegan)
						if okC and type(conns) == "table" then
							for _, c in ipairs(conns) do
								if c and type(c.Function) == "function" then
									local okE, e = pcall(getfenv, c.Function)
									local sc = okE and type(e) == "table" and e.script
									if typeof(sc) == "Instance" then
										local nm = sc.Name
										local ln = string.lower(nm)
										if ln:find("snow") or ln:find("house") or ln:find("christ") or ln:find("cannon") or ln:find("chimney") then
											table.insert(scrs, sc:GetFullName())
										end
									end
								end
							end
							add("InputBeganChristmas: total=" .. #conns .. " | matched=" .. (#scrs > 0 and table.concat(scrs, ", ") or "none"))
						end
					end
					-- Detailed SnowGlobe inspector
					pcall(function()
						local cam = workspace.CurrentCamera
						local char = lp and lp.Character
						local hum = char and char:FindFirstChildOfClass("Humanoid")
						local vs = cam and cam.ViewportSize or Vector2.new(0, 0)
						local tagged = false
						pcall(function() tagged = char and char:HasTag("ServerSeated") or false end)
						add(string.format("SG_Cam: VS=%.0fx%.0f | Type=%s | Sit=%s | SeatedTag=%s",
							vs.X, vs.Y, tostring(cam and cam.CameraType), tostring(hum and hum.Sit), tostring(tagged)))
					end)
					pcall(function()
						local ps = lp and lp:FindFirstChild("PlayerScripts")
						local cl = ps and ps:FindFirstChild("ChristmasLocal")
						local hf = cl and cl:FindFirstChild("HouseFx")
						local sg = hf and hf:FindFirstChild("SnowGlobe")
						if sg then
							local ch = {}
							for _, c in ipairs(sg:GetChildren()) do table.insert(ch, c.Name .. ":" .. c.ClassName) end
							add("SG_Children: " .. (#ch > 0 and table.concat(ch, ", ") or "none"))
							local okM, mod = pcall(require, sg)
							if okM and type(mod) == "table" then
								local ks = {}
								for k, v in pairs(mod) do table.insert(ks, tostring(k) .. ":" .. type(v)) end
								table.sort(ks)
								add("SG_Module: " .. table.concat(ks, ", "))
							else
								add("SG_Module: ok=" .. tostring(okM) .. " type=" .. type(mod))
							end
						end
						if cl then
							local clc = {}
							for _, c in ipairs(cl:GetChildren()) do table.insert(clc, c.Name .. ":" .. c.ClassName) end
							add("SG_CLChildren: " .. table.concat(clc, ", "))
						end
					end)
					pcall(function()
						local rs = game:GetService("ReplicatedStorage")
						local rems = {}
						for _, d in ipairs(rs:GetDescendants()) do
							if d:IsA("RemoteEvent") or d:IsA("RemoteFunction") then
								local ln = string.lower(d.Name)
								if ln:find("christ") or ln:find("snow") or ln:find("globe") or ln:find("chimney") or ln:find("santa") or ln:find("house") then
									table.insert(rems, d.Name)
								end
							end
						end
						add("SG_Remotes: " .. (#rems > 0 and table.concat(rems, ", ") or "none"))
					end)
					if type(getconnections) == "function" then
						pcall(function()
							local uis = game:GetService("UserInputService")
							local mouse = lp and lp:GetMouse()
							local function dumpSig(label, sig)
								if not sig then return end
								local seen, out = {}, {}
								local okC, conns = pcall(getconnections, sig)
								if not (okC and type(conns) == "table") then return end
								for _, c in ipairs(conns) do
									if c and type(c.Function) == "function" then
										local okE, e = pcall(getfenv, c.Function)
										local sc = okE and type(e) == "table" and e.script
										local nm = (typeof(sc) == "Instance") and sc.Name or "nil"
										if nm ~= "nil" and not seen[nm] then
											seen[nm] = true
											table.insert(out, nm)
										end
									end
								end
								table.sort(out)
								add("SG_Sig_" .. label .. "(" .. #conns .. "): " .. table.concat(out, ", "))
							end
							dumpSig("InputBegan", uis.InputBegan)
							dumpSig("TouchTap", uis.TouchTap)
							dumpSig("TouchTapInWorld", uis.TouchTapInWorld)
							dumpSig("TouchStarted", uis.TouchStarted)
							dumpSig("MouseDown", mouse and mouse.Button1Down)
						end)
					end
					pcall(function()
						local pg = lp and lp:FindFirstChild("PlayerGui")
						if not pg then return end
						local btns = {}
						for _, d in ipairs(pg:GetDescendants()) do
							if d:IsA("GuiButton") and d.Visible then
								local sg = d:FindFirstAncestorOfClass("ScreenGui")
								if sg and sg.Enabled then
									local ln = string.lower(d.Name)
									local lt = (d:IsA("TextButton") and string.lower(d.Text or "")) or ""
									if ln:find("fire") or ln:find("shoot") or ln:find("cannon") or ln:find("globe") or ln:find("snow") or ln:find("exit") or lt == "fire" or lt == "shoot" then
										table.insert(btns, sg.Name .. "." .. d.Name .. "(" .. lt .. ")")
									end
								end
							end
						end
						add("SG_Buttons: " .. (#btns > 0 and table.concat(btns, ", ") or "none"))
					end)
					-- Inspect nearest mark part, CAS bound actions, and SnowGlobe Cannon/Shot modules
					pcall(function()
						local cas = game:GetService("ContextActionService")
						local info = cas:GetAllBoundActionInfo()
						if type(info) == "table" then
							local names = {}
							for k in pairs(info) do table.insert(names, tostring(k)) end
							table.sort(names)
							add("SG_CAS: " .. (#names > 0 and table.concat(names, ", ") or "none"))
						end
					end)
					pcall(function()
						local envG = (getgenv and getgenv()) or _G
						local sd = envG and envG._SnowGlobeDebug
						local map = workspace:FindFirstChild("Map")
						local rooms = map and map:FindFirstChild("ChristmasChimneyRooms")
						if rooms then
							for _, d in ipairs(rooms:GetDescendants()) do
								if d:IsA("ClickDetector") or d:IsA("ProximityPrompt") then
									add("SG_Interactable: " .. d.ClassName .. " @ " .. d:GetFullName())
								end
							end
							if sd and type(sd.arg1) == "string" then
								local x, y, z = sd.arg1:match("([%-%d%.]+),([%-%d%.]+),([%-%d%.]+)")
								if x then
									local target = Vector3.new(tonumber(x), tonumber(y), tonumber(z))
									local best, bd = nil, 15
									for _, d in ipairs(rooms:GetDescendants()) do
										if d:IsA("BasePart") then
											local dd = (d.Position - target).Magnitude
											if dd < bd then bd = dd; best = d end
										end
									end
									if best then
										local ch = {}
										for _, c in ipairs(best:GetChildren()) do table.insert(ch, c.Name .. ":" .. c.ClassName) end
										add("SG_MarkPart: " .. best:GetFullName() .. " T=" .. string.format("%.2f", best.Transparency) .. " children=" .. table.concat(ch, ","))
									end
								end
							end
						end
					end)
					pcall(function()
						local ps = lp and lp:FindFirstChild("PlayerScripts")
						local cl = ps and ps:FindFirstChild("ChristmasLocal")
						local hf = cl and cl:FindFirstChild("HouseFx")
						local sg = hf and hf:FindFirstChild("SnowGlobe")
						if not sg then return end
						for _, mName in ipairs({ "Cannon", "Shot", "Config" }) do
							local modInst = sg:FindFirstChild(mName)
							if modInst then
								local okM, mod = pcall(require, modInst)
								if okM and type(mod) == "table" then
									local ks = {}
									for k, v in pairs(mod) do table.insert(ks, tostring(k) .. ":" .. type(v)) end
									table.sort(ks)
									add("SG_Sub_" .. mName .. ": " .. table.concat(ks, ", "))
								end

							end
						end
					end)
				end)

				pcall(function()
					local cache = env and env.RealKidInventoryCache
					if type(cache) == "table" and type(cache.Materials) == "table" then
						local mats = {}
						for k, v in pairs(cache.Materials) do
							local lk = string.lower(tostring(k))
							if lk:find("candy") or lk:find("stocking") or lk:find("gift") or lk:find("winter") or lk:find("christmas") then
								table.insert(mats, tostring(k) .. "=" .. tostring(v))
							end
						end
						add("InvMaterials: " .. table.concat(mats, ", "))
					end
				end)

				pcall(function()
					local flags = {}
					for k, v in pairs(_G) do
						if v == true then table.insert(flags, tostring(k)) end
					end
					table.sort(flags)
					add("Active _G flags (" .. #flags .. "): " .. table.concat(flags, ", "))
				end)

				pcall(function()
					local rs = game:GetService("ReplicatedStorage")
					local dm = rs:FindFirstChild("DialogueController")
					if dm then
						local okD, dc = pcall(require, dm)
						if okD and type(dc) == "table" then
							add("DialogueController.Active=" .. tostring(dc.Active))
						end
					end
					local pg = lp and lp:FindFirstChild("PlayerGui")
					if pg then
						local dg = pg:FindFirstChild("DialogueGui")
						add("DialogueGui: " .. (dg and ("exists, Enabled=" .. tostring(dg.Enabled)) or "nil"))
						local main = pg:FindFirstChild("Main")
						if main then
							local vis = {}
							for _, n in ipairs({ "Dialogue", "FruitShop", "FruitShopAndDealer", "Gacha", "Shop" }) do
								local uiItem = main:FindFirstChild(n)
								if uiItem then table.insert(vis, n .. "=" .. tostring(uiItem.Visible)) end
							end
							add("MainUIs: " .. table.concat(vis, ", "))
						end
					end
					local mods = rs:FindFirstChild("Modules")
					local net = mods and mods:FindFirstChild("Net")
					if net then
						local gnets = {}
						for _, c in ipairs(net:GetChildren()) do
							local ln = string.lower(c.Name)
							if ln:find("gacha") or ln:find("winter") or ln:find("christmas") or ln:find("candy") or ln:find("holiday") then
								table.insert(gnets, c.Name)
							end
						end
						add("NetRemotes: " .. table.concat(gnets, ", "))
					end
				end)

				pcall(function()
					local ls = game:GetService("LogService")
					local hist = ls:GetLogHistory()
					add("=== RECENT CONSOLE LOGS (last 35) ===")
					local startI = math.max(1, #hist - 34)
					for i = startI, #hist do
						local h = hist[i]
						local tname = tostring(h.messageType):gsub("Enum%.MessageType%.", "")
						add("[" .. tname .. "] " .. tostring(h.message))
					end
				end)

				local out = table.concat(lines, "\n")
				local saved, copied = false, false
				if type(writefile) == "function" then
					saved = pcall(writefile, "hub_debug_log.txt", out)
				end
				local clip = setclipboard or toclipboard
				if type(clip) == "function" then
					copied = pcall(clip, out)
				end
				local msg = (saved and "Đã xuất hub_debug_log.txt" or "Không ghi được file") .. (copied and " + đã copy vào clipboard!" or "")
				Window:Notify({ Title = "Debug Log", Content = msg, Duration = 5 })
			end,
		})
		menu:Button({
			Name = "Unload UI",
			Desc = "Completely removes the menu from the game",
			Callback = function()
				Window:Destroy()
			end,
		})
		return tab
	end

	return Window
end

return Library
