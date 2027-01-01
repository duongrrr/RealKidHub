-- Hub V2 Full Winter / Christmas Event Engine (No-Key, Clean Non-VM, SnowGlobe Safe-Click Patched)
if getgenv().HubV2_WinterEngineLoaded then return end
getgenv().HubV2_WinterEngineLoaded = true

local Players = game:GetService("Players")
local replicated = game:GetService("ReplicatedStorage")
local RunSer = game:GetService("RunService")
local vim1 = game:GetService("VirtualInputManager")
local plr = Players.LocalPlayer
local Sec = 0.1
local World3 = (game.PlaceId == 7449423635 or game.PlaceId == 100117331123089)
local vector_ = Vector3.zero
local n16, v27, v31, v37 = 1, 0, 0, 0

getgenv().Flags = getgenv().Flags or { InterfaceLanguage = "Vietnamese" }
local bridge = getgenv().HubV2_WinterBridge or {}

local function __geniter(f, s, var)
	local c = coroutine.wrap(function(a, b, v)
		coroutine.yield()
		for k, v2, v3, v4, v5, v6, v7, v8 in a, b, v do
			coroutine.yield(true, k, v2, v3, v4, v5, v6, v7, v8)
		end
	end)
	c(f, s, var)
	return c
end

local function fn4(arg2, arg3, arg4)
	if type(arg2) == "function" then
		return { arg2, arg3, arg4 }
	end
	if type(arg2) == "table" then
		return { next, arg2, nil }
	end
	return { function() return nil end, nil, nil }
end

local function fn6()
	local ch = plr and plr.Character
	return ch and ch:FindFirstChild("HumanoidRootPart")
end

local function fn8()
	pcall(function()
		local hrp = fn6()
		if hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
	end)
end

local function _tp(cf)
	if not cf then return end
	if type(bridge.Tween) == "function" then
		pcall(bridge.Tween, cf)
	else
		local hrp = fn6()
		if hrp then hrp.CFrame = cf end
	end
end

local _invCache = { at = 0, data = {} }
local function GetM(name)
	local now = os.clock()
	if now - _invCache.at > 4 then
		_invCache.at = now
		pcall(function()
			local commF = replicated:FindFirstChild("Remotes") and replicated.Remotes:FindFirstChild("CommF_")
			local inv = commF and commF:InvokeServer("getInventory")
			if type(inv) == "table" then
				local map = {}
				for _, item in ipairs(inv) do
					if type(item) == "table" and item.Name then
						map[item.Name] = tonumber(item.Count) or 1
					end
				end
				_invCache.data = map
			end
		end)
	end
	return tonumber(_invCache.data[name]) or 0
end

local function GetNpcCFrame(npcName)
	local npcs = workspace:FindFirstChild("NPCs")
	local found = npcs and npcs:FindFirstChild(npcName)
	if not found then
		local rNpcs = replicated:FindFirstChild("NPCs")
		found = rNpcs and rNpcs:FindFirstChild(npcName)
	end
	if found then
		local hrp = found:FindFirstChild("HumanoidRootPart") or found:FindFirstChildWhichIsA("BasePart")
		if hrp then return hrp.CFrame end
	end
	if npcName == "Blox Fruit Gacha" or npcName == "Zioles" then
		if game.PlaceId == 2753915549 then return CFrame.new(-1442.1, 7.3, -2835.7)
		elseif game.PlaceId == 4442272183 or game.PlaceId == 79091703265657 then return CFrame.new(-380.4, 73.1, 297.2)
		elseif World3 then return CFrame.new(-12550.8, 337.2, -7475.1) end
	end
	return nil
end

local Window = {
	ChristmasTab = {
		Status = {
			SetText = function(_, txt)
				if type(bridge.SetStatus) == "function" then pcall(bridge.SetStatus, tostring(txt)) end
			end,
			Set = function(_, txt)
				if type(bridge.SetStatus) == "function" then pcall(bridge.SetStatus, tostring(txt)) end
			end,
		},
		PresentStatus = {
			SetText = function(_, txt)
				if type(bridge.SetPresentStatus) == "function" then pcall(bridge.SetPresentStatus, tostring(txt)) end
			end,
			Set = function(_, txt)
				if type(bridge.SetPresentStatus) == "function" then pcall(bridge.SetPresentStatus, tostring(txt)) end
			end,
		},
	},
}

local index = {
	CancelVersion = 0,
	Christmas = { Busy = false, GameMotion = false, Rings = {}, Models = {} },
	Priority = {
		Claim = function() return true end,
		Demand = { Christmas = false },
		Threads = { Christmas = nil },
	},
	Alive = function(mob)
		if not mob or not mob.Parent then return false end
		local hum = mob:FindFirstChildOfClass("Humanoid")
		local hrp = mob:FindFirstChild("HumanoidRootPart")
		return hum ~= nil and hum.Health > 0 and hrp ~= nil
	end,
	Kill = function(mob, _, standCF, yOff)
		if not mob or not mob.Parent then return end
		local mHrp = mob:FindFirstChild("HumanoidRootPart")
		if not mHrp then return end
		if type(bridge.EquipWeapon) == "function" then pcall(bridge.EquipWeapon) end
		local targetCF = (typeof(standCF) == "CFrame" and standCF or mHrp.CFrame) * CFrame.new(0, tonumber(yOff) or 12, 0)
		_tp(targetCF)
		if type(bridge.Attack) == "function" then pcall(bridge.Attack, mob) end
	end,
}

local t324 = { t21 = {} }

-- Extra Krampus dropped Candy / Stocking / Ornament auto-collector
task.spawn(function()
	while task.wait(0.8) do
		if _G.AutoChristmasKrampus then
			pcall(function()
				local hrp = fn6()
				if not hrp then return end
				local function tryCollect(obj)
					if not (obj and obj.Parent) then return end
					local lname = string.lower(obj.Name)
					if not (lname:find("candy") or lname:find("candies") or lname:find("stocking") or lname:find("ornament")) then return end
					local part = obj:IsA("BasePart") and obj or obj:FindFirstChildWhichIsA("BasePart", true)
					if not part or (part.Position - hrp.Position).Magnitude > 600 then return end
					local prompt = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
					if prompt and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, prompt) end
					if type(firetouchinterest) == "function" then
						pcall(firetouchinterest, hrp, part, 0)
						pcall(firetouchinterest, hrp, part, 1)
					else
						pcall(function() part.CFrame = hrp.CFrame end)
					end
				end
				for _, ch in ipairs(workspace:GetChildren()) do tryCollect(ch) end
				local wo = workspace:FindFirstChild("_WorldOrigin")
				if wo then for _, ch in ipairs(wo:GetChildren()) do tryCollect(ch) end end
			end)
		end
	end
end)

			t324.Christmas = index.Christmas
			t324.CollectionService = game:GetService("CollectionService")

			local t33 = {
				Random = { "Auto Random Winter Fruit đang bật", "Auto Random Winter Fruit is on" },
				RandomTravel = { "Đang đến Blox Fruit Gacha", "Approaching Blox Fruit Gacha" },
				RandomCheck = { "Đang kiểm tra điều kiện random Winter", "Checking Winter roll requirements" },
				RandomBuy = { "Đang random trái Winter", "Purchasing a Winter roll" },
				HourlyCollect = { "Đang nhặt quà sự kiện", "Collecting event presents" },
				HourlyWait = { "Đang chờ thả quà", "Waiting for presents to drop" },
				HourlyIdle = { "Đang chờ đợt quà tiếp theo", "Waiting for the next present event" },
				Off = { "Event Giáng sinh đang tắt.", "Christmas Event is off." },
				Yield = { "Đang nhường việc ưu tiên cao hơn", "Yielding to a higher-priority task" },
				Loading = { "Đang chờ dữ liệu event Giáng sinh", "Waiting for Christmas event data" },
				Character = { "Đang chờ nhân vật", "Waiting for character" },
				Film = {
					"Đang vào/ra khu event hoặc xem đoạn phim",
					"Entering/leaving the event or watching a cutscene",
				},
				Dialogue = { "Đang tiếp tục hội thoại", "Continuing dialogue" },
				House = { "Đang làm nhiệm vụ trong nhà", "Completing house quest" },
				Input = { "Đang tương tác nhiệm vụ", "Interacting with house challenge" },
				Fight = { "Đang đánh quái", "Fighting enemy" },
				Ring = { "Đang đến vòng nói chuyện", "Approaching conversation ring" },
				ExitHouse = { "Đang ra khỏi nhà", "Leaving the house" },
			}


			t33.Chimney = { "Đang đến ống khói", "Approaching chimney" }
			t33.NoChimney = { "Chưa có ống khói mở; đang chờ", "No open chimney; waiting" }
			t33.Stock = { "Đang đến Santa đổi thêm lượt", "Approaching Santa to restock deliveries" }
			t33.Restock = { "Kết quả đổi lượt", "Delivery restock result" }
			t33.Empty = { "Hết lượt giao quà; chờ đợt mới", "No deliveries left; waiting for reset" }
			t33.Gift = { "Đang phá hộp quà", "Breaking gift box" }
			t33.NoGift = { "Chưa có hộp quà được tải", "No gift boxes currently loaded" }
			t33.BossEntry = { "Đang vào khu Krampus", "Entering Krampus arena" }
			t33.BossWait = { "Đang chờ Krampus", "Waiting for Krampus" }
			t33.BossStorm = { "Đang núp bão tuyết", "Sheltering from the blizzard" }

			t33.BossFalling = {
				"Krampus bị văng khỏi khu boss, đang chờ nó về",
				"Krampus was flung out of the arena, waiting for it",
			}

			t33.BossLost = {
				"Krampus đã rơi mất, trận này hỏng. Hãy đổi server",
				"Krampus fell out of the arena, this fight is broken. Change server",
			}

			t33.Loot = { "Đang nhặt phần thưởng", "Collecting rewards" }
			t33.ExitBoss = { "Đang tìm cổng ra khu Krampus", "Finding the Krampus arena exit" }
			t33.Area = { "Đang tải khu event", "Loading the event area" }
			t324.t33 = t33

			t324.Christmas.Status = function(arg2, arg3)
				local v38, str3

				if getgenv().Flags.InterfaceLanguage ~= "English" then
					if t324.t33[arg2] then
						v38 = t324.t33[arg2][1]

						if v38 then
							arg2 = v38

							if arg3 then
								str3 = " | " .. tostring(arg3)
							else
								str3 = ""
							end
						else
							v38 = arg2
							arg2 = v38

							if arg3 then
								str3 = " | " .. tostring(arg3)
								t324.Christmas.LastStatus = arg2 .. str3
								return
							else
								str3 = ""
								t324.Christmas.LastStatus = arg2 .. str3
								return
							end
						end
					elseif arg3 then
						str3 = " | " .. tostring(arg3)
						t324.Christmas.LastStatus = arg2 .. str3
						return
					else
						str3 = ""
						t324.Christmas.LastStatus = arg2 .. str3
						return
					end
				elseif t324.t33[arg2] then
					v38 = t324.t33[arg2][2]

					if not v38 then
						if arg3 then
							str3 = " | " .. tostring(arg3)
							t324.Christmas.LastStatus = arg2 .. str3
							return
						else
							str3 = ""
							t324.Christmas.LastStatus = arg2 .. str3
							return
						end
					end

					arg2 = v38

					if arg3 then
						str3 = " | " .. tostring(arg3)
						t324.Christmas.LastStatus = arg2 .. str3
						return
					else
						str3 = ""
						t324.Christmas.LastStatus = arg2 .. str3
						return
					end
				elseif arg3 then
					str3 = " | " .. tostring(arg3)
					t324.Christmas.LastStatus = arg2 .. str3
					return
				else
					str3 = ""
					t324.Christmas.LastStatus = arg2 .. str3
					return
				end

				t324.Christmas.LastStatus = arg2 .. str3
			end

			local christmas = t324.Christmas

			local function setBusy(busy, arg2)
				local cancelVersion

				if t324.Christmas.Busy ~= busy then
					cancelVersion = index.CancelVersion

					if cancelVersion then
						index.CancelVersion = cancelVersion + 1
					else
						index.CancelVersion = 1
					end

					if v2 then
						v2:Cancel()
						v2 = nil
					end

					fn8()
					vector_ = Vector3.zero
					n2 = -math.huge
				elseif arg2 then
					if not t324.Christmas.GameMotion then
						cancelVersion = index.CancelVersion

						if cancelVersion then
							index.CancelVersion = cancelVersion + 1
						else
							index.CancelVersion = 1
						end

						if v2 then
							v2:Cancel()
							v2 = nil
						end

						fn8()
						vector_ = Vector3.zero
						n2 = -math.huge
					end
				end

				t324.Christmas.Busy = busy
				t324.Christmas.GameMotion = busy and arg2 == true
				if busy then
					return
				end
				index.Priority.Claim("Christmas", nil)
			end

			christmas.SetBusy = setBusy

			t324.Christmas.Claim = function(christmas2)
				if index.Priority.Claim("Christmas", christmas2) then
					return true
				end
				t324.Christmas.SetBusy(false, false)
				index.Priority.Demand.Christmas = christmas2

				if t324.Christmas.EventTravel == "Waiting" then
					t324.Christmas.EventTravel = true
				end

				t324.Christmas.Status("Yield")
				return false
			end

			t324.Christmas.Enabled = function()
				local autoChristmasDeliveries = _G.AutoChristmasDeliveries

				if not autoChristmasDeliveries then
					autoChristmasDeliveries = _G.AutoChristmasGiftHunt

					if not autoChristmasDeliveries then
						autoChristmasDeliveries = _G.AutoChristmasKrampus

						if not autoChristmasDeliveries then
							autoChristmasDeliveries = _G.AutoChristmasWinterRandom

							if not autoChristmasDeliveries then
								autoChristmasDeliveries = _G.AutoChristmasHourlyPresents

								if not autoChristmasDeliveries then
									autoChristmasDeliveries = _G.AutoChristmasOpenGifts

									if not autoChristmasDeliveries then
										autoChristmasDeliveries = _G.AutoChristmasStoreGifts
										if not autoChristmasDeliveries then
											return _G.AutoChristmasSummon
										end
									end
								end
							end
						end
					end
				end

				return autoChristmasDeliveries
			end

			t324.Christmas.Click = function(arg2)
				local v40 = arg2
				local currentCamera = workspace.CurrentCamera

				if currentCamera then
					local input = t324.Christmas.Input
					local str3

					if input then
						input = t324.Christmas.Input.Kind == "SnowGlobe"

						if input then
							str3 = "WorldToViewportPoint"
						else
							str3 = "WorldToScreenPoint"
						end
					else
						str3 = "WorldToScreenPoint"
					end

					local v41, v42 = currentCamera[str3](currentCamera, v40)

					if v42 then
						if v41.Z <= 0 then
							return
						end

						if input then
							-- Safe SnowGlobe/Cannon fire: NO VIM mouse click (never clicks UI menus)
							pcall(function()
								local map = workspace:FindFirstChild("Map")
								local rooms = map and map:FindFirstChild("ChristmasChimneyRooms")
								if rooms then
									local bestPart, bestDist = nil, 12
									for _, d in ipairs(rooms:GetDescendants()) do
										if d:IsA("BasePart") then
											local dist = (d.Position - v40).Magnitude
											if dist < bestDist then
												bestDist = dist
												bestPart = d
											end
										end
									end
									if bestPart then
										local cd = bestPart:FindFirstChildOfClass("ClickDetector") or (bestPart.Parent and bestPart.Parent:FindFirstChildOfClass("ClickDetector"))
										if cd and type(fireclickdetector) == "function" then pcall(fireclickdetector, cd) end
										local pp = bestPart:FindFirstChildOfClass("ProximityPrompt") or (bestPart.Parent and bestPart.Parent:FindFirstChildOfClass("ProximityPrompt"))
										if pp and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, pp) end
									end
								end
							end)
							local sgScript = t324.Christmas.Script and t324.Christmas.Script:FindFirstChild("HouseFx") and t324.Christmas.Script.HouseFx:FindFirstChild("SnowGlobe")
							if sgScript and type(getconnections) == "function" then
								pcall(function()
									local vp = currentCamera:WorldToViewportPoint(v40)
									local evt = { UserInputType = Enum.UserInputType.MouseButton1, KeyCode = Enum.KeyCode.Unknown, Position = Vector3.new(vp.X, vp.Y, 0) }
									local okC, conns = pcall(getconnections, game:GetService("UserInputService").InputBegan)
									if okC and type(conns) == "table" then
										for _, conn in ipairs(conns) do
											local fn = conn and conn.Function
											if type(fn) == "function" then
												local okE, env = pcall(getfenv, fn)
												local scr = okE and type(env) == "table" and env.script or nil
												if typeof(scr) == "Instance" and (scr == sgScript or scr:IsDescendantOf(sgScript)) then
													task.spawn(pcall, fn, evt, false)
												end
											end
										end
									end
								end)
							end
							return
						end

						vim1:SendMouseMoveEvent(v41.X, v41.Y, game)
						RunSer.PreRender:Wait()
						local input2 = t324.Christmas.Input
							and t324.Christmas.Script.HouseFx:FindFirstChild(t324.Christmas.Input.Kind)
						local tbl6 = { UserInputType = Enum.UserInputType.MouseButton1 }
						tbl6.KeyCode = Enum.KeyCode.Unknown
						tbl6.Position = Vector3.new(v41.X, v41.Y, 0)
						local v43 = table.pack(getconnections(game:GetService("UserInputService").InputBegan))
						table.unpack(v43, 1, v43.n)
						for _, v49 in ipairs(table.unpack(v43, 1, v43.n)) do
							local function_ = v49.Function
							local flag7 = type(function_) == "function"
							local flag8, spawn, n18, fn16, v50

							if flag7 then
								flag7 = getfenv(function_).script

								if input2 then
									flag8 = typeof(flag7) == "Instance"

									if flag8 then
										flag8 = flag7 == input2

										if flag8 then
											if flag8 then
												spawn = task.spawn

												fn16 = function()
													pcall(function_, tbl6, false)
												end

												spawn(fn16)
											end
										elseif flag7:IsDescendantOf(input2) then
											spawn = task.spawn

											fn16 = function()
												pcall(function_, tbl6, false)
											end

											spawn(fn16)
										end
									elseif flag8 then
										spawn = task.spawn

										fn16 = function()
											pcall(function_, tbl6, false)
										end

										spawn(fn16)
									end
								else
									flag8 = input2

									if flag8 then
										spawn = task.spawn

										fn16 = function()
											pcall(function_, tbl6, false)
										end

										spawn(fn16)
									end
								end
							elseif input2 then
								flag8 = typeof(flag7) == "Instance"

								if flag8 then
									flag8 = flag7 == input2

									if flag8 then
										if flag8 then
											spawn = task.spawn

											fn16 = function()
												pcall(function_, tbl6, false)
											end

											spawn(fn16)
										end
									elseif flag7:IsDescendantOf(input2) then
										spawn = task.spawn

										fn16 = function()
											pcall(function_, tbl6, false)
										end

										spawn(fn16)
									end
								elseif flag8 then
									spawn = task.spawn

									fn16 = function()
										pcall(function_, tbl6, false)
									end

									spawn(fn16)
								end
							else
								flag8 = input2

								if flag8 then
									spawn = task.spawn

									fn16 = function()
										pcall(function_, tbl6, false)
									end

									spawn(fn16)
								end
							end
						end

						return
					end
				end
			end

			local christmas2 = t324.Christmas

			local function trace(arg2, ...)
				if arg2:match("^([^/]+)/") == "RichMan" then
					t324.Christmas.TraceAt = t324.Christmas.TraceAt or {}
					local now = tick()
					local v41 = t324.Christmas.TraceAt[arg2]

					if v41 and not (v41 <= now) then
						return
					end

					t324.Christmas.TraceAt[arg2] = tick() + 2
					print("[Christmas Quest] " .. arg2, ...)
					return
				end
			end

			christmas2.Trace = trace

			t324.Christmas.Bind = function()
				if t324.Christmas.Script then
					if t324.Christmas.Script.Parent then
						return true
					end
					local playerScripts = plr:FindFirstChild("PlayerScripts")
					playerScripts = playerScripts and playerScripts:FindFirstChild("ChristmasLocal")
					local christmasEvent = replicated.Remotes:FindFirstChild("ChristmasEvent")

					if playerScripts then
						if not christmasEvent then
							return false
						end

						t324.Christmas.Script = playerScripts
						t324.Christmas.Remote = christmasEvent
						t324.Christmas.Travel = require(playerScripts.ChimneyTravel)
						t324.Christmas.Watch = require(playerScripts.ChimneyWatch)
						local christmas3 = t324.Christmas
						local v43 = require

						christmas3.Scene = v43(playerScripts.RoomScene)
						t324.Christmas.Arena = require(playerScripts.KrampusArena)
						t324.Christmas.Gate = require(playerScripts.KrampusGate.Config)
						t324.Christmas.SantaConfig = require(playerScripts.SantaConfig)
						t324.Christmas.GiftConfig = require(playerScripts.GiftBoxConfig)
						local christmas4 = t324.Christmas
						local onClientEvent = christmasEvent.OnClientEvent
						local v46 = onClientEvent
						local connect = onClientEvent.Connect

						local function fn16(arg2, ...)
							local state = 1
							local v47, n19, n20, v48, n21, n22, v49, v50, v51, n23, v52, v53, n24, v54, flag7

							while true do
								if state <= 20 then
									if state == 1 then
										local v55 = arg2

										v47 = table.pack(...)

										if v55 ~= t324.Christmas.Travel.COMMANDS.Scene then
											if v55 ~= t324.Christmas.Travel.COMMANDS.House then
												local rest = t324.Christmas.Travel.COMMANDS.Rest

												if v55 ~= rest then
													if v55 == t324.Christmas.Travel.COMMANDS.Leave then
														state = 39
														continue
													end

													if v55 == t324.Christmas.Travel.COMMANDS.Arrive then
														state = 39
														continue
													end
													local travel = t324.Christmas.Travel

													if v55 ~= travel.COMMANDS.Cancel then
														state = 40
														continue
													end
													t324.Christmas.TransferUntil = 0
													local christmas5 = t324.Christmas

													christmas5.Mouth = nil
													t324.Christmas.RoomActive = false
													state = 40
												else
													local v57 = v47[1]

													if v57 ~= t324.Christmas.Mouth then
														state = 38
														continue
													end
													t324.Christmas.Mouth = nil
													state = 38
												end
											else
												local trace2 = t324.Christmas.Trace
												local str3 = tostring(v47[1])
												local str4 = tostring(v47[2])
												local v56 = tostring
												local v57 = v47[3]

												local v59 = v56(v57)
												local str5

												if typeof(v47[4]) ~= "boolean" then
													str5 = ""
												else
													str5 = "/" .. tostring(v47[4])
												end

												trace2(
													str3 .. "/Event/" .. str4 .. "/" .. v59 .. str5,
													"P1=",
													v47[4],
													"P2=",
													v47[5],
													"P3=",
													v47[6],
													"P4=",
													v47[7],
													"P5=",
													v47[8]
												)

												t324.Christmas.RoomActive = true
												t324.Christmas.House = v47[1]
												t324.Christmas.Action = v47[2]

												if v47[2] ~= "Open" then
													state = 3
													continue
												end

												if typeof(v47[4]) ~= "Instance" then
													if type(v47[4]) ~= "table" then
														state = 3
														continue
													end
													local models = t324.Christmas.Models
													local v60 = v47[1]
													local v61 = v47[4]

													models[v60] = v61

													state = 3
												else
													local models = t324.Christmas.Models
													local v60 = v47[1]

													models[v60] = v47[4]

													state = 3
												end
											end
										else
											local v56 = v47[1]
											local christmas5 = t324.Christmas

											if v56 ~= christmas5.Travel.SCENES.Ring then
												if v47[1] ~= t324.Christmas.Travel.SCENES.Finish then
													if v47[1] ~= t324.Christmas.Travel.SCENES.End then
														t324.Christmas.RoomActive = true
													else
														t324.Christmas.RoomActive = false
														t324.Christmas.Room = nil
														t324.Christmas.Finish = nil

														t324.Christmas.Input = nil
														t324.Christmas.Mouth = nil
														table.clear(t324.Christmas.Rings)
														table.clear(t324.Christmas.Models)
													end
												else
													local christmas6, v58

													if typeof(v47[2]) ~= "CFrame" then
														christmas6 = t324.Christmas
														v58 = nil
													else
														v58 = v47[2]

														if v58 then
															christmas6 = t324.Christmas
														else
															christmas6 = t324.Christmas

															v58 = nil
														end
													end

													christmas6.Finish = v58

													t324.Christmas.NextClimb = nil
												end

												return
											else
												if type(v47[2]) ~= "number" then
													return
												end
												local rings = t324.Christmas.Rings
												local v58 = v47[2]
												local v59

												if type(v47[3]) ~= "table" then
													v59 = nil
												else
													v59 = table.clone(v47[3])
												end

												rings[v58] = v59
												if not t324.Christmas.Rings[v47[2]] then
													state = 2
													continue
												end
												local v60 = t324.Christmas.Rings[v47[2]]

												local radius = tonumber(v47[4])

												if radius then
													v60.Radius = radius
												else
													v60.Radius = 1
												end

												state = 2
											end
										end
									elseif state == 2 then
										return
									elseif state == 3 then
										if v47[1] ~= "Decoy" then
											state = 4
											continue
										end

										if v47[2] ~= "Pick" then
											state = 4
											continue
										end
										local input = { Kind = "Decoy" }

										local now = tick()
										local num = tonumber(v47[5])
										local christmas5, until_

										if num then
											christmas5 = t324.Christmas
											until_ = now + num
										else
											christmas5 = t324.Christmas
											until_ = now + 8
										end

										input.Until = until_
										christmas5.Input = input

										state = 37
									elseif state == 4 then
										if v47[1] ~= "Inspector" then
											state = 5
											continue
										end

										if v47[2] ~= "Course" then
											state = 5
											continue
										end
										t324.Christmas.Input = { Kind = "Inspector" }
										state = 37
									elseif state == 5 then
										if v47[1] ~= "Inspector" then
											state = 7
											continue
										end

										if v47[2] == "Calm" then
											state = 6
											continue
										end

										if v47[2] ~= "Press" then
											state = 7
										else
											state = 6
										end
									elseif state == 6 then
										t324.Christmas.Input = nil
										state = 36
									elseif state == 7 then
										if v47[1] ~= "Nutcracker" then
											state = 8
											continue
										end

										if v47[2] ~= "Fight" then
											state = 8
											continue
										end

										local input, christmas5

										if v47[5] == true then
											input = { Kind = "Nutcracker", Target = v47[4], Open = false }
											christmas5 = t324.Christmas
										else
											christmas5 = t324.Christmas
											input = nil
										end

										christmas5.Input = input

										state = 36
									elseif state == 8 then
										if v47[1] ~= "Nutcracker" then
											state = 10
											continue
										end

										if v47[2] ~= "Glow" then
											state = 10
											continue
										end

										if not t324.Christmas.Input then
											state = 9
											continue
										end

										if t324.Christmas.Input.Kind ~= "Nutcracker" then
											state = 9
											continue
										end
										t324.Christmas.Input.Open = v47[4] == true
										state = 9
									elseif state == 9 then
										state = 36
									elseif state == 10 then
										if v47[1] ~= "Ignatius" then
											state = 11
											continue
										end

										if v47[2] ~= "Stabilize" then
											state = 11
											continue
										end
										local christmas5 = t324.Christmas
										local input = { Kind = "Ignatius", Target = v47[4] }
										local v55 = tonumber

										local v56 = v55(v47[5])

										if v56 then
											input.Reach = v56
										else
											input.Reach = 18
										end

										local now = tick()
										local num = tonumber(v47[6])
										local until_

										if num then
											until_ = now + num
										else
											until_ = now + 0
										end

										input.Until = until_
										christmas5.Input = input
										state = 36
									elseif state == 11 then
										if v47[1] ~= "Ignatius" then
											state = 14
											continue
										end
										n22 = 0
										if v47[2] == "Throw" then
											state = 12
											continue
										end

										if v47[2] == "Calm" then
											state = 12
											continue
										end
										n22 = 29
										state = 12
									elseif state == 12 then
										if n22 ~= 0 then
											state = 13
											continue
										end
										t324.Christmas.Input = nil
										n22 = 107
										state = 13
									elseif state == 13 then
										if n22 ~= 29 then
											state = 36
										else
											state = 14
										end
									elseif state == 14 then
										local flag8 = v47[1] == "ToyTrain"

										if not flag8 then
											state = 15
											continue
										end

										if v47[2] ~= "Switches" then
											state = 15
											continue
										end
										t324.Christmas.Input = { Kind = "ToyTrain", Switches = table.clone(v47[4]) }
										state = 35
									elseif state == 15 then
										if v47[1] ~= "ToyTrain" then
											state = 17
											continue
										end

										if v47[2] ~= "Flip" then
											state = 17
											continue
										end

										if not t324.Christmas.Input then
											state = 35
											continue
										end
										local kind = t324.Christmas.Input.Kind

										if kind ~= "ToyTrain" then
											state = 16
											continue
										end

										t324.Christmas.Input.Switches[v47[4]] = nil

										state = 16
									elseif state == 16 then
										state = 35
									elseif state == 17 then
										n23 = 0
										if v47[1] ~= "ToyTrain" then
											state = 18
											continue
										end

										if v47[2] ~= "Dim" then
											state = 18
											continue
										end
										t324.Christmas.Input = nil
										n23 = 107
										state = 18
									elseif state == 18 then
										if n23 ~= 0 then
											state = 34
											continue
										end

										if v47[1] ~= "RichMan" then
											state = 19
											continue
										end

										if v47[2] ~= "Open" then
											state = 19
											continue
										end
										local input = { Kind = "RichMan" }

										input.Props = v47[8]
										t324.Christmas.Input = input

										state = 34
									elseif state == 19 then
										if v47[1] ~= "RichMan" then
											state = 20
											continue
										end

										if v47[2] ~= "Errand" then
											state = 20
											continue
										end
										local christmas5 = t324.Christmas

										christmas5.Input = { Kind = "RichManAwait", Confirmed = true }

										state = 34
									elseif state == 20 then
										if v47[1] ~= "SnowballFight" then
											state = 21
											continue
										end

										if v47[2] ~= "Muster" then
											state = 21
											continue
										end
										t324.Christmas.Models.SnowballFight = v47[7]
										state = 34
									end
								elseif state == 21 then
									if v47[1] ~= "SnowballFight" then
										state = 22
										continue
									end

									if v47[2] ~= "Battle" then
										state = 22
										continue
									end
									t324.Christmas.Input =
										{ Kind = "SnowballFight", Origin = t324.Christmas.Models.SnowballFight }
									state = 34
								elseif state == 22 then
									if v47[1] ~= "SnowballFight" then
										state = 23
										continue
									end

									if v47[2] ~= "Cease" then
										state = 23
										continue
									end
									t324.Christmas.Input = nil
									state = 34
								elseif state == 23 then
									if v47[1] ~= "Shafi" then
										state = 24
										continue
									end

									if v47[2] ~= "Hunt" then
										state = 24
										continue
									end
									local christmas5 = t324.Christmas

									christmas5.Input = { Kind = "Shafi" }

									state = 34
								elseif state == 24 then
									local v55 = v47[1]

									if v55 ~= "SnowGlobe" then
										state = 25
										continue
									end

									if v47[2] ~= "Guide" then
										state = 25
										continue
									end
									t324.Christmas.Input = { Kind = "SnowGlobeBoard" }
									state = 33
								elseif state == 25 then
									if v47[1] ~= "SnowGlobe" then
										state = 26
										continue
									end
									local v55 = v47[2]

									if v55 ~= "Cannon" then
										state = 26
										continue
									end
									t324.Christmas.Input = { Kind = "SnowGlobe" }
									state = 32
								elseif state == 26 then
									if v47[1] ~= "SealedKing" then
										state = 27
										continue
									end

									if v47[2] ~= "Lash" then
										state = 27
										continue
									end
									local v55 = v47[4]
									local Shared = require(t324.Christmas.Script.HouseFx.SealedKing.Shared)

									local storm = Shared.STORM
									local tell = v55.Tell

									t324.Christmas.Input = {
										Kind = "Chains",
										Until = tick()
											+ tell
											+ (#v55.Chains - 1) * v55.Step
											+ storm.Crack
											+ storm.Window,
									}

									state = 32
								elseif state == 27 then
									if v47[1] ~= "SealedKing" then
										state = 28
										continue
									end

									if v47[2] ~= "Tired" then
										state = 28
										continue
									end

									t324.Christmas.Input = nil

									state = 32
								elseif state == 28 then
									if v47[2] == "Stop" then
										state = 31
										continue
									end

									if v47[2] == "Rest" then
										state = 31
										continue
									end
									local v55 = v47[1]

									flag7 = v55 == "Shafi"
									if not flag7 then
										state = 29
										continue
									end
									flag7 = v47[2] == "Flood"
									state = 29
								elseif state == 29 then
									if flag7 then
										state = 31
										continue
									end

									if v47[1] ~= "SnowGlobe" then
										state = 30
										continue
									end

									if v47[2] ~= "Escape" then
										state = 30
									else
										state = 31
									end
								elseif state == 30 then
									if v47[1] ~= "RichMan" then
										state = 32
										continue
									end

									if v47[2] ~= "Release" then
										state = 32
										continue
									end
									t324.Christmas.Input = nil
									state = 32
								elseif state == 31 then
									t324.Christmas.Input = nil
									state = 32
								elseif state == 32 then
									state = 33
								elseif state == 33 then
									state = 34
								elseif state == 34 then
									state = 35
								elseif state == 35 then
									state = 36
								elseif state == 36 then
									state = 37
								elseif state == 37 then
									return
								elseif state == 38 then
									return
								elseif state == 39 then
									t324.Christmas.TransferUntil = tick() + 3
									return
								elseif state == 40 then
									return
								end
							end
						end

						christmas4.EventConnection = connect(v46, fn16)
						return true
					end
				else
					local playerScripts = plr:FindFirstChild("PlayerScripts")
					playerScripts = playerScripts and playerScripts:FindFirstChild("ChristmasLocal")
					local christmasEvent = replicated.Remotes:FindFirstChild("ChristmasEvent")

					if playerScripts then
						if not christmasEvent then
							return false
						end

						t324.Christmas.Script = playerScripts
						t324.Christmas.Remote = christmasEvent
						t324.Christmas.Travel = require(playerScripts.ChimneyTravel)
						t324.Christmas.Watch = require(playerScripts.ChimneyWatch)
						local christmas3 = t324.Christmas
						local v43 = require

						christmas3.Scene = v43(playerScripts.RoomScene)
						t324.Christmas.Arena = require(playerScripts.KrampusArena)
						t324.Christmas.Gate = require(playerScripts.KrampusGate.Config)
						t324.Christmas.SantaConfig = require(playerScripts.SantaConfig)
						t324.Christmas.GiftConfig = require(playerScripts.GiftBoxConfig)
						local christmas4 = t324.Christmas
						local onClientEvent = christmasEvent.OnClientEvent
						local v46 = onClientEvent
						local connect = onClientEvent.Connect

						local function fn16(arg2, ...)
							local state = 1
							local v47, n19, n20, v48, n21, n22, v49, v50, v51, n23, v52, v53, n24, v54, flag7

							while true do
								if state <= 20 then
									if state == 1 then
										local v55 = arg2

										v47 = table.pack(...)

										if v55 ~= t324.Christmas.Travel.COMMANDS.Scene then
											if v55 ~= t324.Christmas.Travel.COMMANDS.House then
												local rest = t324.Christmas.Travel.COMMANDS.Rest

												if v55 ~= rest then
													if v55 == t324.Christmas.Travel.COMMANDS.Leave then
														state = 39
														continue
													end

													if v55 == t324.Christmas.Travel.COMMANDS.Arrive then
														state = 39
														continue
													end
													local travel = t324.Christmas.Travel

													if v55 ~= travel.COMMANDS.Cancel then
														state = 40
														continue
													end
													t324.Christmas.TransferUntil = 0
													local christmas5 = t324.Christmas

													christmas5.Mouth = nil
													t324.Christmas.RoomActive = false
													state = 40
												else
													local v57 = v47[1]

													if v57 ~= t324.Christmas.Mouth then
														state = 38
														continue
													end
													t324.Christmas.Mouth = nil
													state = 38
												end
											else
												local trace2 = t324.Christmas.Trace
												local str3 = tostring(v47[1])
												local str4 = tostring(v47[2])
												local v56 = tostring
												local v57 = v47[3]

												local v59 = v56(v57)
												local str5

												if typeof(v47[4]) ~= "boolean" then
													str5 = ""
												else
													str5 = "/" .. tostring(v47[4])
												end

												trace2(
													str3 .. "/Event/" .. str4 .. "/" .. v59 .. str5,
													"P1=",
													v47[4],
													"P2=",
													v47[5],
													"P3=",
													v47[6],
													"P4=",
													v47[7],
													"P5=",
													v47[8]
												)

												t324.Christmas.RoomActive = true
												t324.Christmas.House = v47[1]
												t324.Christmas.Action = v47[2]

												if v47[2] ~= "Open" then
													state = 3
													continue
												end

												if typeof(v47[4]) ~= "Instance" then
													if type(v47[4]) ~= "table" then
														state = 3
														continue
													end
													local models = t324.Christmas.Models
													local v60 = v47[1]
													local v61 = v47[4]

													models[v60] = v61

													state = 3
												else
													local models = t324.Christmas.Models
													local v60 = v47[1]

													models[v60] = v47[4]

													state = 3
												end
											end
										else
											local v56 = v47[1]
											local christmas5 = t324.Christmas

											if v56 ~= christmas5.Travel.SCENES.Ring then
												if v47[1] ~= t324.Christmas.Travel.SCENES.Finish then
													if v47[1] ~= t324.Christmas.Travel.SCENES.End then
														t324.Christmas.RoomActive = true
													else
														t324.Christmas.RoomActive = false
														t324.Christmas.Room = nil
														t324.Christmas.Finish = nil

														t324.Christmas.Input = nil
														t324.Christmas.Mouth = nil
														table.clear(t324.Christmas.Rings)
														table.clear(t324.Christmas.Models)
													end
												else
													local christmas6, v58

													if typeof(v47[2]) ~= "CFrame" then
														christmas6 = t324.Christmas
														v58 = nil
													else
														v58 = v47[2]

														if v58 then
															christmas6 = t324.Christmas
														else
															christmas6 = t324.Christmas

															v58 = nil
														end
													end

													christmas6.Finish = v58

													t324.Christmas.NextClimb = nil
												end

												return
											else
												if type(v47[2]) ~= "number" then
													return
												end
												local rings = t324.Christmas.Rings
												local v58 = v47[2]
												local v59

												if type(v47[3]) ~= "table" then
													v59 = nil
												else
													v59 = table.clone(v47[3])
												end

												rings[v58] = v59
												if not t324.Christmas.Rings[v47[2]] then
													state = 2
													continue
												end
												local v60 = t324.Christmas.Rings[v47[2]]

												local radius = tonumber(v47[4])

												if radius then
													v60.Radius = radius
												else
													v60.Radius = 1
												end

												state = 2
											end
										end
									elseif state == 2 then
										return
									elseif state == 3 then
										if v47[1] ~= "Decoy" then
											state = 4
											continue
										end

										if v47[2] ~= "Pick" then
											state = 4
											continue
										end
										local input = { Kind = "Decoy" }

										local now = tick()
										local num = tonumber(v47[5])
										local christmas5, until_

										if num then
											christmas5 = t324.Christmas
											until_ = now + num
										else
											christmas5 = t324.Christmas
											until_ = now + 8
										end

										input.Until = until_
										christmas5.Input = input

										state = 37
									elseif state == 4 then
										if v47[1] ~= "Inspector" then
											state = 5
											continue
										end

										if v47[2] ~= "Course" then
											state = 5
											continue
										end
										t324.Christmas.Input = { Kind = "Inspector" }
										state = 37
									elseif state == 5 then
										if v47[1] ~= "Inspector" then
											state = 7
											continue
										end

										if v47[2] == "Calm" then
											state = 6
											continue
										end

										if v47[2] ~= "Press" then
											state = 7
										else
											state = 6
										end
									elseif state == 6 then
										t324.Christmas.Input = nil
										state = 36
									elseif state == 7 then
										if v47[1] ~= "Nutcracker" then
											state = 8
											continue
										end

										if v47[2] ~= "Fight" then
											state = 8
											continue
										end

										local input, christmas5

										if v47[5] == true then
											input = { Kind = "Nutcracker", Target = v47[4], Open = false }
											christmas5 = t324.Christmas
										else
											christmas5 = t324.Christmas
											input = nil
										end

										christmas5.Input = input

										state = 36
									elseif state == 8 then
										if v47[1] ~= "Nutcracker" then
											state = 10
											continue
										end

										if v47[2] ~= "Glow" then
											state = 10
											continue
										end

										if not t324.Christmas.Input then
											state = 9
											continue
										end

										if t324.Christmas.Input.Kind ~= "Nutcracker" then
											state = 9
											continue
										end
										t324.Christmas.Input.Open = v47[4] == true
										state = 9
									elseif state == 9 then
										state = 36
									elseif state == 10 then
										if v47[1] ~= "Ignatius" then
											state = 11
											continue
										end

										if v47[2] ~= "Stabilize" then
											state = 11
											continue
										end
										local christmas5 = t324.Christmas
										local input = { Kind = "Ignatius", Target = v47[4] }
										local v55 = tonumber

										local v56 = v55(v47[5])

										if v56 then
											input.Reach = v56
										else
											input.Reach = 18
										end

										local now = tick()
										local num = tonumber(v47[6])
										local until_

										if num then
											until_ = now + num
										else
											until_ = now + 0
										end

										input.Until = until_
										christmas5.Input = input
										state = 36
									elseif state == 11 then
										if v47[1] ~= "Ignatius" then
											state = 14
											continue
										end
										n22 = 0
										if v47[2] == "Throw" then
											state = 12
											continue
										end

										if v47[2] == "Calm" then
											state = 12
											continue
										end
										n22 = 29
										state = 12
									elseif state == 12 then
										if n22 ~= 0 then
											state = 13
											continue
										end
										t324.Christmas.Input = nil
										n22 = 107
										state = 13
									elseif state == 13 then
										if n22 ~= 29 then
											state = 36
										else
											state = 14
										end
									elseif state == 14 then
										local flag8 = v47[1] == "ToyTrain"

										if not flag8 then
											state = 15
											continue
										end

										if v47[2] ~= "Switches" then
											state = 15
											continue
										end
										t324.Christmas.Input = { Kind = "ToyTrain", Switches = table.clone(v47[4]) }
										state = 35
									elseif state == 15 then
										if v47[1] ~= "ToyTrain" then
											state = 17
											continue
										end

										if v47[2] ~= "Flip" then
											state = 17
											continue
										end

										if not t324.Christmas.Input then
											state = 35
											continue
										end
										local kind = t324.Christmas.Input.Kind

										if kind ~= "ToyTrain" then
											state = 16
											continue
										end

										t324.Christmas.Input.Switches[v47[4]] = nil

										state = 16
									elseif state == 16 then
										state = 35
									elseif state == 17 then
										n23 = 0
										if v47[1] ~= "ToyTrain" then
											state = 18
											continue
										end

										if v47[2] ~= "Dim" then
											state = 18
											continue
										end
										t324.Christmas.Input = nil
										n23 = 107
										state = 18
									elseif state == 18 then
										if n23 ~= 0 then
											state = 34
											continue
										end

										if v47[1] ~= "RichMan" then
											state = 19
											continue
										end

										if v47[2] ~= "Open" then
											state = 19
											continue
										end
										local input = { Kind = "RichMan" }

										input.Props = v47[8]
										t324.Christmas.Input = input

										state = 34
									elseif state == 19 then
										if v47[1] ~= "RichMan" then
											state = 20
											continue
										end

										if v47[2] ~= "Errand" then
											state = 20
											continue
										end
										local christmas5 = t324.Christmas

										christmas5.Input = { Kind = "RichManAwait", Confirmed = true }

										state = 34
									elseif state == 20 then
										if v47[1] ~= "SnowballFight" then
											state = 21
											continue
										end

										if v47[2] ~= "Muster" then
											state = 21
											continue
										end
										t324.Christmas.Models.SnowballFight = v47[7]
										state = 34
									end
								elseif state == 21 then
									if v47[1] ~= "SnowballFight" then
										state = 22
										continue
									end

									if v47[2] ~= "Battle" then
										state = 22
										continue
									end
									t324.Christmas.Input =
										{ Kind = "SnowballFight", Origin = t324.Christmas.Models.SnowballFight }
									state = 34
								elseif state == 22 then
									if v47[1] ~= "SnowballFight" then
										state = 23
										continue
									end

									if v47[2] ~= "Cease" then
										state = 23
										continue
									end
									t324.Christmas.Input = nil
									state = 34
								elseif state == 23 then
									if v47[1] ~= "Shafi" then
										state = 24
										continue
									end

									if v47[2] ~= "Hunt" then
										state = 24
										continue
									end
									local christmas5 = t324.Christmas

									christmas5.Input = { Kind = "Shafi" }

									state = 34
								elseif state == 24 then
									local v55 = v47[1]

									if v55 ~= "SnowGlobe" then
										state = 25
										continue
									end

									if v47[2] ~= "Guide" then
										state = 25
										continue
									end
									t324.Christmas.Input = { Kind = "SnowGlobeBoard" }
									state = 33
								elseif state == 25 then
									if v47[1] ~= "SnowGlobe" then
										state = 26
										continue
									end
									local v55 = v47[2]

									if v55 ~= "Cannon" then
										state = 26
										continue
									end
									t324.Christmas.Input = { Kind = "SnowGlobe" }
									state = 32
								elseif state == 26 then
									if v47[1] ~= "SealedKing" then
										state = 27
										continue
									end

									if v47[2] ~= "Lash" then
										state = 27
										continue
									end
									local v55 = v47[4]
									local Shared = require(t324.Christmas.Script.HouseFx.SealedKing.Shared)

									local storm = Shared.STORM
									local tell = v55.Tell

									t324.Christmas.Input = {
										Kind = "Chains",
										Until = tick()
											+ tell
											+ (#v55.Chains - 1) * v55.Step
											+ storm.Crack
											+ storm.Window,
									}

									state = 32
								elseif state == 27 then
									if v47[1] ~= "SealedKing" then
										state = 28
										continue
									end

									if v47[2] ~= "Tired" then
										state = 28
										continue
									end

									t324.Christmas.Input = nil

									state = 32
								elseif state == 28 then
									if v47[2] == "Stop" then
										state = 31
										continue
									end

									if v47[2] == "Rest" then
										state = 31
										continue
									end
									local v55 = v47[1]

									flag7 = v55 == "Shafi"
									if not flag7 then
										state = 29
										continue
									end
									flag7 = v47[2] == "Flood"
									state = 29
								elseif state == 29 then
									if flag7 then
										state = 31
										continue
									end

									if v47[1] ~= "SnowGlobe" then
										state = 30
										continue
									end

									if v47[2] ~= "Escape" then
										state = 30
									else
										state = 31
									end
								elseif state == 30 then
									if v47[1] ~= "RichMan" then
										state = 32
										continue
									end

									if v47[2] ~= "Release" then
										state = 32
										continue
									end
									t324.Christmas.Input = nil
									state = 32
								elseif state == 31 then
									t324.Christmas.Input = nil
									state = 32
								elseif state == 32 then
									state = 33
								elseif state == 33 then
									state = 34
								elseif state == 34 then
									state = 35
								elseif state == 35 then
									state = 36
								elseif state == 36 then
									state = 37
								elseif state == 37 then
									return
								elseif state == 38 then
									return
								elseif state == 39 then
									t324.Christmas.TransferUntil = tick() + 3
									return
								elseif state == 40 then
									return
								end
							end
						end

						christmas4.EventConnection = connect(v46, fn16)
						return true
					end
				end

				return false
			end

			t324.Christmas.RoomAt = function(arg2)
				local v42, children, christmasChimneyRooms

				if t324.Christmas.Room then
					if t324.Christmas.Room.Parent then
						if t324.Christmas.RoomActive then
							return t324.Christmas.Room
						end
						local christmasChimneyRooms2 = workspace.Map:FindFirstChild("ChristmasChimneyRooms")

						if christmasChimneyRooms2 then
							v42 = ipairs
							children = christmasChimneyRooms2:GetChildren() or {}
						else
							v42 = ipairs
							children = {}
						end
					else
						christmasChimneyRooms = workspace.Map:FindFirstChild("ChristmasChimneyRooms")

						if christmasChimneyRooms then
							v42 = ipairs
							children = christmasChimneyRooms:GetChildren() or {}
						else
							v42 = ipairs
							children = {}
						end
					end
				else
					christmasChimneyRooms = workspace.Map:FindFirstChild("ChristmasChimneyRooms")

					if christmasChimneyRooms then
						v42 = ipairs
						children = christmasChimneyRooms:GetChildren() or {}
					else
						v42 = ipairs
						children = {}
					end
				end

				local v43, v44, v45 = v42(children)
				local v46 = fn4(v43, v44, v45)

				while true do
					local v47, v48 = v46[1](v46[2], v46[3])
					v46[3] = v47

					if v47 == nil then
						break
					end

					if v48:IsA("Model") then
						local magnitude = (arg2.Position - v48:GetPivot().Position).Magnitude
						if not (magnitude < 100) then
							continue
						end
						local v49 = v48
						local v50 = v46[1]
						local v51 = v46[2]

						while true do
							local v52, v53 = v50(v51, v46[3])
							v46[3] = v52

							if v52 == nil then
								break
							end

							if v53:IsA("Model") then
								local magnitude2 = (arg2.Position - v53:GetPivot().Position).Magnitude

								if magnitude2 < magnitude then
									magnitude = magnitude2
									v49 = v53
								end
							end

							v50 = v46[1]
							v51 = v46[2]
						end

						t324.Christmas.Room = v49
						return v49
					end
				end

				t324.Christmas.Room = nil
				return nil
			end

			t324.Christmas.Enemy = function(arg2, arg3, arg4)
				local state = 1
				local v42, v43, v44, v45, __fit89, __fis89, __fic89, v46, humanoidRootPart, flag7

				while true do
					if state == 1 then
						v42 = arg2
						v43 = arg3
						v44 = arg4
						v45 = nil
						__fit89, __fis89, __fic89 = ipairs(Enemies:GetChildren())
						if type(__fit89) ~= "table" then
							state = 2
							continue
						end
						__fit89, __fis89, __fic89 = pairs(__fit89)
						state = 2
					elseif state == 2 then
						local v47
						v47, v46 = __fit89(__fis89, __fic89)
						__fic89 = v47
						if v47 == nil then
							return v45
						end
						humanoidRootPart = v46:FindFirstChild("HumanoidRootPart")
						local attribute = v46:GetAttribute("LocalEnemy")

						if humanoidRootPart then
							flag7 = index.Alive(v46)
							if not flag7 then
								state = 3
								continue
							end
							flag7 = not attribute
							if not attribute then
								state = 3
								continue
							end
							flag7 = attribute == plr.Name
							if flag7 then
								state = 3
								continue
							end

							if attribute == plr.UserId then
								state = 4
							else
								state = 2
							end
						else
							flag7 = humanoidRootPart
							state = 3
						end
					elseif state == 3 then
						if flag7 then
							state = 4
						else
							state = 2
						end
					elseif state == 4 then
						if v44 and not t324.CollectionService:HasTag(v46, t324.Christmas.GiftConfig.MOB_TAG) then
							state = 2
							continue
						end

						local magnitude = (humanoidRootPart.Position - v42).Magnitude
						if not (magnitude < v43) then
							state = 2
							continue
						end
						v43 = magnitude
						v45 = v46
						state = 2
					end
				end
			end

			t324.Christmas.BoardCannon = function(arg2)
				local n17 = 1830429322

				local v42 = arg2
				local v43 = fn6()
				local parent, humanoid

				if v43 then
					parent = v43.Parent
					humanoid = parent and parent:FindFirstChildOfClass("Humanoid")
				else
					parent = v43
					humanoid = parent
				end

				local snowGlobe = t324.Christmas.Models.SnowGlobe

				if snowGlobe then
					snowGlobe = snowGlobe:FindFirstChild("CannonSeat")

					if snowGlobe then
						if snowGlobe:IsA("BasePart") then
							if not snowGlobe then
								return
							end
						else
							snowGlobe = snowGlobe:FindFirstChildWhichIsA("BasePart", true)
							if not snowGlobe then
								return
							end
						end
					elseif not snowGlobe then
						return
					end
				elseif not snowGlobe then
					return
				end

				if humanoid then
					if not t324.Christmas.Scene.free() then
						return
					end

					if not humanoid.Sit and not parent:HasTag("ServerSeated") then
						local function fn16(step, arg3)
							local v44 = v42
							local v45 = v42
							local v46 = v42
							local v47 = tick

							local v48 = v47()
							v44.Step = step
							v45.StepAt = v48
							v46.Asked = nil
						end

						if not v42.Step then
							fn16("Side", n17 + 2756969294)
						end

						local stepAt = v42.StepAt
						local n21 = tick() - stepAt
						local hipHeight

						if humanoid.RigType ~= Enum.HumanoidRigType.R6 then
							hipHeight = humanoid.HipHeight
						else
							hipHeight = 2
						end

						local n22 = snowGlobe.CFrame
							* CFrame.new(0, -snowGlobe.Size.Y / 2 + hipHeight + v43.Size.Y / 2, 0)

						if v42.Step ~= "Wait" then
							local flag7 = v42.Step == "Side"

							if flag7 then
								local tbl6 = { Vector3.new(1, 0, 0), Vector3.new(0, 0, 1), Vector3.new(-1, 0, 0) }
								local try = v42.Try
								n22 *= CFrame.new(
									tbl6[(try or 0) % 3 + 1] * (snowGlobe.Size / 2 + Vector3.new(3, 0, 3))
								)
							end

							t324.Christmas.SetBusy(true, false)

							if not ((v43.Position - n22.Position).Magnitude > 1) then
								local str3

								if flag7 then
									str3 = "Seat"
								else
									str3 = "Wait"
								end

								fn16(str3, 292431320)
								return
							end

							if not (n21 < 3) then
								local str3

								if flag7 then
									str3 = "Seat"
								else
									str3 = "Wait"
								end

								fn16(str3, 292431320)
								return
							end

							_tp(n22)
							return
						end

						t324.Christmas.SetBusy(true, true)

						if not (n21 > 1) then
							if n21 > 2.5 then
								local try = v42.Try or 0
								v42.Try = try + 1
								fn16("Side", 292431320)
								return
							end
						elseif v42.Asked then
							if n21 > 2.5 then
								v42.Try = (v42.Try or 0) + 1
								fn16("Side", 292431320)
								return
							end
						else
							v42.Asked = true
							local ServerSeatUtil = require(replicated.Util.ServerSeatUtil)
							if snowGlobe:IsA("Seat") then
								snowGlobe:Sit(humanoid)
								return
							end

							if ServerSeatUtil.isSeatPart(snowGlobe) then
								if
									not ServerSeatUtil.isDisabled(snowGlobe)
									and not ServerSeatUtil.getOccupantUserId(snowGlobe)
								then
									require(replicated.Modules.Net)
										:RemoteEvent(ServerSeatUtil.REMOTE_NAME)
										:FireServer("Sit", snowGlobe)
								end

								return
							end
						end

						return
					end

					t324.Christmas.SetBusy(true, true)
					return
				end
			end

			t324.Christmas.PlayInput = function()
				local n17 = 3537028995
				local n18 = 4274881868
				local n19 = 59616523
				local input = t324.Christmas.Input

				if input then
					local christmas3, v42, trace2, str3, action, position, target, open, n20, v43, v44, cameraType, n21, kind, v45, flag7
					local v46, snowGlobe, n22, parent, v47, Config, v48, v49, v50, v51, v52, v53, v54, Shared, v55, raycastParams
					local hit, height, max, v56, y, v57, shafiDupes, v58, descendants, v59, v60, v61, v62, v63, v64, v65
					local christmas4, v66, inspector, pivot, position2, v67, humanoid, hit2, Snow, v68, v69, unpack_, v70, v71, v72, v73
					local n23, v74, balls, n24, v75, v76, n25, n26, v77, v78, v79, n27, v80, v81, v82, hipHeight
					local vector_2, v83, v84, v85, v86, v87, exitTo2, v88, v89, v90, started, n28, v91, v92, v93, v94
					local _L = {}
					local exitTo, v95, v96, n29, n30, v97, v98, n31, exitTo3, v99
					local v100, v101, started2, n32
					local v102, v103, v104, v105, n33, ming, parent2, parent3, pivot2
					local v106, exitTo4, v107, character, n34, v108
					local exitTo5, v109, prompt, model, v110, worldPosition, parent4, target2, n35, proximityPrompt
					local clickDetector
					local position3, maxActivationDistance, pivot3, position4, maxActivationDistance2, magnitude, v111, pivot4, reach

					if input.Until then
						_L.t39 = nil

						if not (input.Until < tick()) then
							t324.Christmas.Status("Input", input.Kind)
							christmas3 = t324.Christmas
							v42 = bit32.bxor(n18, 4274209973)
							trace2 = christmas3.Trace
							str3 = input.Kind .. "/Input"
							action = t324.Christmas.Action
							position = fn6()

							if position then
								position = fn6().Position
								n17 = bit32.band(n17, n19) - 799915392
							end

							target = input.Target
							open = input.Open
							n20 = input.Until and input.Until - tick()
							v43 = bit32.bxor(n19, n17)
							v44 = t324.Christmas.Scene.free()
							cameraType = workspace.CurrentCamera.CameraType
							n21 = bit32.band(n17, v42)
							trace2(
								str3,
								"Action=",
								action,
								"Root=",
								position,
								"Target=",
								target,
								"Open=",
								open,
								"Remaining=",
								n20,
								"Free=",
								v44,
								"Camera=",
								cameraType,
								"GameMotion=",
								t324.Christmas.GameMotion
							)

							if input.Kind ~= "Decoy" then
								_L.t3_3 = input.Kind

								if _L.t3_3 ~= "Nutcracker" then
									if input.Kind ~= "Ignatius" then
										if input.Kind ~= "ToyTrain" then
											kind = input.Kind
											v45 = bit32.bxor(v43, n21)

											if kind ~= "RichManAwait" then
												if input.Kind ~= "RichMan" then
													if input.Kind ~= "SnowballFight" then
														if input.Kind ~= "Inspector" then
															if input.Kind ~= "Shafi" then
																if input.Kind ~= "Chains" then
																	if input.Kind ~= "SnowGlobeBoard" then
																		flag7 = input.Kind == "SnowGlobe"
																		v46 = bit32.bxor(v45, v42)

																		if flag7 then
																			if t324.Christmas.Scene.free() then
																				_L.t39 = t324.Christmas
																				_L.t39.Input = nil
																				return false
																			end

																			snowGlobe = t324.Christmas.Models.SnowGlobe
																			n22 = 0

																			if snowGlobe then
																				parent = snowGlobe.Parent

																				if parent then
																					snowGlobe =
																						snowGlobe:FindFirstChild(
																							"SnowGlobe"
																						)

																					if not snowGlobe then
																						n22 = 29

																						if n22 == 0 then
																							snowGlobe = snowGlobe
																								and snowGlobe:FindFirstChild(
																									"SnowGlobeGlass"
																								)
																						end

																						v47 = ipairs
																						Config = require(
																							t324.Christmas.Script.HouseFx.SnowGlobe.Config
																						)
																						v48 = bit32.bxor(v46, n21)
																						v49, v50, v51 =
																							v47(Config.MARKS)
																						v52 = __geniter(v49, v50, v51)

																						while true do
																							local t1288_534_d1_1 =
																								table.pack(v52())

																							if
																								not t1288_534_d1_1[1]
																							then
																								break
																							end

																							v53 = t1288_534_d1_1[3]

																							if snowGlobe then
																								v54 =
																									snowGlobe:FindFirstChild(
																										v53.Part
																									)

																								if
																									v54
																									and v54:IsA(
																										"BasePart"
																									)
																								then
																									if
																										not (
																											v54.Transparency
																											<= 0.01
																										)
																									then
																										continue
																									end
																									t324.Christmas.Click(
																										v54.Position
																									)
																									break
																								end
																							end
																						end

																						v46 = bit32.bxor(v48, 180609)
																						v45 = bit32.bxor(v46, 967161)
																						return true
																					end

																					snowGlobe =
																						snowGlobe:FindFirstChild(
																							"Bubble"
																						)
																				else
																					snowGlobe = parent
																					n22 = 29
																				end
																			end

																			if n22 == 0 then
																				snowGlobe = snowGlobe
																					and snowGlobe:FindFirstChild(
																						"SnowGlobeGlass"
																					)
																			end

																			v47 = ipairs
																			Config = require(
																				t324.Christmas.Script.HouseFx.SnowGlobe.Config
																			)
																			v48 = bit32.bxor(v46, n21)
																			v49, v50, v51 = v47(Config.MARKS)
																			v52 = __geniter(v49, v50, v51)

																			while true do
																				local t1288_534_d1_1 = table.pack(v52())

																				if not t1288_534_d1_1[1] then
																					break
																				end

																				v53 = t1288_534_d1_1[3]

																				if snowGlobe then
																					v54 = snowGlobe:FindFirstChild(
																						v53.Part
																					)

																					if v54 and v54:IsA("BasePart") then
																						if
																							not (
																								v54.Transparency
																								<= 0.01
																							)
																						then
																							continue
																						end
																						t324.Christmas.Click(
																							v54.Position
																						)
																						break
																					end
																				end
																			end

																			v46 = bit32.bxor(v48, 180609)
																		end

																		v45 = bit32.bxor(v46, 967161)
																	else
																		t324.Christmas.BoardCannon(input)
																	end
																else
																	Shared = require(
																		t324.Christmas.Script.HouseFx.SealedKing.Shared
																	)
																	v55 = fn6()
																	raycastParams = RaycastParams.new()
																	raycastParams.FilterType =
																		Enum.RaycastFilterType.Exclude
																	raycastParams.FilterDescendantsInstances =
																		{ plr.Character }
																	hit = workspace:Raycast(
																		v55.Position,
																		Vector3.new(0, -Shared.STORM.Probe, 0),
																		raycastParams
																	)
																	height = input.Height

																	if not height then
																		max = math.max
																		v56 = v42

																		if hit then
																			y = hit.Position.Y
																			v57 = bit32.bxor(v45, v56)
																			y = y or Shared.state.Frame.Y
																			v45 = bit32.bxor(v57, 967161)
																		else
																			y = Shared.state.Frame.Y
																		end

																		_L.t3_13 = Shared.state
																		height = max(y, _L.t3_13.Frame.Y)
																			+ Shared.STORM.Tall
																			+ 3
																		n21 = v56 - 786552
																	end

																	input.Height = height
																	t324.Christmas.SetBusy(true, false)
																	_L.t9_1 = _tp
																	_L.t7_1 = CFrame.new
																	_L.t4_3 = v55.Position.X
																	_L.t5_6 = input.Height
																	_L.t6_2 = v55.Position.Z
																	_L.t9_1(_L.t7_1(_L.t4_3, _L.t5_6, _L.t6_2))
																end
															else
																shafiDupes = workspace:FindFirstChild("ShafiDupes")

																if shafiDupes then
																	v58 = ipairs
																	descendants = shafiDupes:GetDescendants() or {}
																else
																	v58 = ipairs
																	descendants = {}
																end

																v59, v60, v61 = v58(descendants)
																v62 = __geniter(v59, v60, v61)

																while true do
																	local t1095_1273_d1_1 = table.pack(v62())

																	if not t1095_1273_d1_1[1] then
																		break
																	end

																	v63 = t1095_1273_d1_1[3]

																	if
																		v63:IsA("Highlight")
																		and v63.Adornee
																		and v63.Adornee.Parent
																	then
																		_L.t3_20 = v63.Adornee

																		if _L.t3_20:IsA("Model") then
																			v64, v65 =
																				workspace.CurrentCamera:WorldToScreenPoint(
																					v63.Adornee:GetPivot().Position
																				)

																			if v65 then
																				if not (v64.Z > 0) then
																					continue
																				end
																				christmas4 = t324.Christmas
																				v66 = bit32.bxor(v45, 3661391183)
																				christmas4.Click(
																					v63.Adornee:GetPivot().Position
																				)
																				v45 = bit32.bxor(v66, 3661391183)
																				break
																			end

																			continue
																		end

																		continue
																	end
																end
															end
														else
															inspector = t324.Christmas.Models.Inspector
															inspector = inspector and inspector.Button

															if inspector and inspector.Parent then
																pivot = inspector:GetPivot()
																_L.t3_22 = t324.Christmas.Scene.free()

																if not _L.t3_22 then
																	t324.Christmas.Click(pivot.Position)
																	return true
																end

																position2 = pivot.Position

																if not ((fn6().Position - position2).Magnitude > 6) then
																	t324.Christmas.Click(pivot.Position)
																else
																	_L.t9_5 = _tp
																	_L.t7_4 = CFrame.new
																	_L.t9_5(pivot * _L.t7_4(0, 3, 2))
																end
															end
														end
													elseif typeof(input.Origin) == "Vector3" then
														v67 = fn6()
														humanoid = plr.Character:FindFirstChildOfClass("Humanoid")
														_L.t3_23 = require
														_L.t4_11 = t324.Christmas.Script.HouseFx
														hit2 = _L.t3_23(_L.t4_11.SnowballFight.Config).HIT
														Snow = require(t324.Christmas.Script.HouseFx.SnowballFight.Snow)
														_L.t35 = type(getupvalues)

														if _L.t35 == "function" then
															v68 = table.pack(getupvalues(Snow.step))
															table.unpack(v68, 1, v68.n)
															v69 = pairs
															unpack_ = table.unpack
															v70 = bit32.bxor(v45, v42)
															v71, v72, v73 = v69(unpack_(v68, 1, v68.n))
															n23 = bit32.bxor(v42, v70)
															v74 = __geniter(v71, v72, v73)

															while true do
																balls = nil
																n24 = 0
																local v112 = table.pack(v74())

																if not v112[1] then
																	break
																end

																v75 = v112[3]

																if type(v75) == "table" and v75.Balls then
																	balls = v75.Balls
																	n24 = 95
																	break
																end
															end

															if n24 == 0 then
																balls = nil
															end

															if balls then
																v76 = n23
																n25 = -hit2.Lane + 3
																n26 = hit2.Lane - 3

																v77, v78, v79 = ipairs({
																	math.clamp(
																		v67.Position.X - input.Origin.X,
																		-hit2.Lane + 3,
																		hit2.Lane - 3
																	),
																	n25,
																	0,
																	n26,
																})

																n27 = -math.huge
																v80 = nil
																v81 = __geniter(v77, v78, v79)
																local t793_1734_d1_1 = table.pack(v81())

																if t793_1734_d1_1[1] then
																	v82 = t793_1734_d1_1[3]

																	while true do
																		hipHeight = humanoid.HipHeight
																		vector_2 = Vector3.new(
																			input.Origin.X + v82,
																			Snow.floor() + hipHeight + v67.Size.Y / 2,
																			math.max(
																				v67.Position.Z,
																				input.Origin.Z + hit2.Hearth + 3
																			)
																		)
																		v83, v84, v85 = ipairs(balls)
																		v86 = fn4(v83, v84, v85)
																		v87 = bit32.bxor(v70, 3555777608)
																		exitTo2 = nil

																		while true do
																			v88, v89 = v86[1](v86[2], v86[3])
																			v90 = v89
																			v86[3] = v88

																			if v88 == nil then
																				break
																			end

																			if
																				v90.Harmful
																				and v90.Part
																				and v90.Part.Parent
																			then
																				started = v90.Started
																				n28 = math.clamp(
																					(os.clock() + 0.35 - started)
																						/ v90.Seconds,
																					0,
																					1
																				)

																				v91, v92, v93 = ipairs({
																					v90.Part.Position,
																					v90.From:Lerp(v90.To, n28)
																						+ Vector3.new(
																							0,
																							4
																								* v90.Arc
																								* n28
																								* (1 - n28),
																							0
																						),
																				})

																				v94 = fn4(v91, v92, v93)
																				exitTo = nil

																				while true do
																					v95, v96 = v94[1](v94[2], v94[3])
																					v94[3] = v95

																					if v95 == nil then
																						break
																					end

																					n29 = hit2.Tall + 2
																					if
																						math.abs(v96.Y - vector_2.Y)
																						<= n29
																					then
																						exitTo = 1
																						break
																					end
																				end

																				if exitTo == 1 then
																					exitTo2 = 1
																					break
																				end
																			end
																		end

																		if exitTo2 == 1 then
																			n30 = math.min(
																				math.huge,
																				(
																					(vector_2 - v96)
																					* Vector3.new(1, 0, 1)
																				).Magnitude
																			)

																			while true do
																				v97, v98 = v94[1](v94[2], v94[3])
																				v94[3] = v97

																				if v97 ~= nil then
																					n31 = hit2.Tall + 2
																					if
																						not (
																							math.abs(v98.Y - vector_2.Y)
																							<= n31
																						)
																					then
																						continue
																					end
																					n30 = math.min(
																						n30,
																						((vector_2 - v98) * Vector3.new(
																							1,
																							0,
																							1
																						)).Magnitude
																					)
																					continue
																				end

																				exitTo3 = nil

																				while true do
																					v99, v100 = v86[1](v86[2], v86[3])
																					v101 = v100
																					v86[3] = v99

																					if v99 == nil then
																						break
																					end

																					if
																						v101.Harmful
																						and v101.Part
																						and v101.Part.Parent
																					then
																						exitTo3 = 1
																						break
																					end
																				end

																				if exitTo3 == 1 then
																					started2 = v101.Started
																					n32 = math.clamp(
																						(os.clock() + 0.35 - started2)
																							/ v101.Seconds,
																						0,
																						1
																					)

																					_L.t28_3, _L.t29_1, _L.t30_1 =
																						ipairs({
																							v101.Part.Position,
																							v101.From:Lerp(
																								v101.To,
																								n32
																							)
																								+ Vector3.new(
																									0,
																									4
																										* v101.Arc
																										* n32
																										* (1 - n32),
																									0
																								),
																						})

																					v94 = fn4(
																						_L.t28_3,
																						_L.t29_1,
																						_L.t30_1
																					)
																					continue
																				end

																				break
																			end

																			if n27 < n30 then
																				n27 = n30
																				v80 = vector_2
																			end

																			v70 = bit32.bxor(v87, 3555777608)
																			local t642_2134_d1_1 = table.pack(v81())
																			if t642_2134_d1_1[1] then
																				v82 = t642_2134_d1_1[3]
																				continue
																			end
																			break
																		end

																		if n27 < math.huge then
																			n27 = math.huge
																			v80 = vector_2
																		end

																		v70 = bit32.bxor(v87, 3555777608)
																		local v112 = table.pack(v81())
																		if v112[1] then
																			v82 = v112[3]
																			continue
																		end
																		break
																	end
																end

																t324.Christmas.SetBusy(true, false)

																if v80 then
																	_tp(CFrame.new(v80))
																	v102 = bit32.band(n23, 4294967295)
																	v103 = bit32.band(v76, 4294967295)
																	v104 = bit32.band(v102, 65535)
																	_L.t950014 = bit32.rshift(v102, 16)
																	v105 = bit32.band(v103, 65535)
																	n23 = bit32.band(
																		v104 * v105
																			+ bit32.lshift(
																				bit32.band(
																					v104 * bit32.rshift(v103, 16)
																						+ _L.t950014 * v105,
																					65535
																				),
																				16
																			),
																		4294967295
																	) - 2540788552
																end

																return true
															end

															v45 = bit32.bxor(v70, 967161)
														end

														_L.t1_13 = bit32.bxor(v45, 3565788489)
														t324.Christmas.Status(
															"Input",
															"SnowballFight: projectile state unavailable"
														)
														v45 = bit32.bxor(_L.t1_13, 3565788489)
													end

													return true
												else
													ming = type(input.Props) == "table" and input.Props.Ming
													_L.t13 = t324.Christmas.Trace
													_L.t6_4 = input.Props

													if ming then
														parent2 = ming.Parent
														parent3 = ming.Parent

														if parent3 then
															parent3 = (fn6().Position - ming:GetPivot().Position).Magnitude
														end
													else
														parent2 = ming
														parent3 = ming
													end

													_L.t13(
														"RichMan/Vase",
														"Props=",
														_L.t6_4,
														"Ming=",
														ming,
														"Parent=",
														parent2,
														"Distance=",
														parent3
													)

													if ming and ming.Parent then
														pivot2 = ming:GetPivot()
														_L.t4_8 = pivot2.Position
														_L.t3_16 = (fn6().Position - _L.t4_8).Magnitude
														v106 = bit32.bxor(v45, 3262042802)

														if not (_L.t3_16 > 8) then
															_L.t7_3, _L.t8_5, _L.t9_4 = ipairs(ming:GetDescendants())
															_L.t900002_2 = __geniter(_L.t7_3, _L.t8_5, _L.t9_4)
															exitTo4 = nil

															while true do
																local v112 = table.pack(_L.t900002_2())

																if not v112[1] then
																	break
																end

																v107 = v112[3]

																if v107:IsA("BasePart") then
																	_L.t23 = v107.Position
																	_L.t4_9 = v107.Position
																	t324.Christmas.Trace(
																		"RichMan/Part/" .. v107:GetFullName(),
																		"Registered=",
																		t324.CollectionService:HasTag(
																			v107,
																			"M1HitRegistry"
																		),
																		"Position=",
																		_L.t23,
																		"Distance=",
																		(fn6().Position - _L.t4_9).Magnitude
																	)
																end

																if v107:IsA("BasePart") then
																	_L.t4_10 = t324.CollectionService
																	if _L.t4_10:HasTag(v107, "M1HitRegistry") then
																		exitTo4 = 1
																		break
																	end
																end
															end

															if exitTo4 == 1 then
																character = plr.Character
																_L.t23_1 = character.FindFirstChildOfClass
																t324.Christmas.Trace(
																	"RichMan/HitBegin",
																	"Part=",
																	v107:GetFullName(),
																	"Tool=",
																	_L.t23_1(character, "Tool")
																)
																n34 = 0
																v108 = nil

																while true do
																	n34 += 1

																	if not (n34 <= 3) then
																		break
																	else
																		v108 = t324.t21.Handlers.HitHiddenPart(v107)

																		if n34 < 3 then
																			task.wait(0.1)
																		end
																	end
																end

																t324.Christmas.Trace(
																	"RichMan/HitResult",
																	"Hits=",
																	3,
																	"Result=",
																	v108,
																	"Tool=",
																	plr.Character:FindFirstChildOfClass("Tool")
																)

																if v108 then
																	_L.t4_12 = t324.Christmas.Input
																	v106 = bit32.bxor(bit32.bxor(v106, n21), 180609)

																	if _L.t4_12 == input then
																		input.Kind = "RichManAwait"
																		_L.t3_24 = t324
																		_L.t1_11 = bit32.bxor(v106, n21)
																		_L.t3_24.Christmas.SetBusy(true, true)
																		v106 = bit32.bxor(_L.t1_11, 180609)
																	end
																else
																	return true
																end

																return true
															end

															t324.Christmas.Status(
																"Input",
																"RichMan: Ming has no M1HitRegistry hitbox"
															)
														else
															t324.Christmas.SetBusy(true, false)
															_tp(pivot2 * CFrame.new(0, 0, 5))
														end

														v45 = bit32.bxor(v106, 3262042802)
													end

													return true
												end
											else
												t324.Christmas.SetBusy(true, true)
												_L.t3_14 = t324.Christmas.Trace
												_L.t4_5 = input.Confirmed
												_L.t3_14(
													"RichMan/WaitConfirmation",
													"ServerConfirmed=",
													_L.t4_5 == true,
													"Action=",
													t324.Christmas.Action
												)
											end

											return true
										end

										_L.t6_5 = pairs
										_L.t7_2 = input.Switches or {}
										_L.t3_15, _L.t4_6, _L.t5_7 = _L.t6_5(_L.t7_2)
										_L.t900002_1 = __geniter(_L.t3_15, _L.t4_6, _L.t5_7)
										exitTo5 = nil

										while true do
											local v112 = table.pack(_L.t900002_1())

											if not v112[1] then
												break
											end

											v109 = v112[3]
											prompt = v109.Prompt
											model = v109.Model
											v110 = bit32.bxor(v43, n21)

											if prompt then
												if prompt.Parent then
													if prompt.Enabled then
														if model then
															if model.Parent then
																exitTo5 = 1
																break
															else
																v43 = bit32.bxor(v110, 180609)
															end
														else
															v43 = bit32.bxor(v110, 180609)
														end
													else
														v43 = bit32.bxor(v110, 180609)
													end
												else
													v43 = bit32.bxor(v110, 180609)
												end
											else
												v43 = bit32.bxor(v110, 180609)
											end
										end

										if exitTo5 ~= 1 then
											return true
										end

										_L.t6_6 = prompt.Parent

										if _L.t6_6:IsA("Attachment") then
											worldPosition = prompt.Parent.WorldPosition

											if worldPosition then
												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end

												return true
											end

											parent4 = prompt.Parent

											if parent4:IsA("BasePart") then
												worldPosition = prompt.Parent.Position

												if worldPosition then
													if
														not (
															prompt.MaxActivationDistance - 1
															< (fn6().Position - worldPosition).Magnitude
														)
													then
														fireproximityprompt(prompt)
													else
														t324.Christmas.SetBusy(true, false)
														_tp(
															CFrame.new(
																worldPosition
																	+ Vector3.new(
																		0,
																		0,
																		math.max(1, prompt.MaxActivationDistance - 2)
																	)
															)
														)
													end
												else
													worldPosition = model:GetPivot().Position

													if
														not (
															prompt.MaxActivationDistance - 1
															< (fn6().Position - worldPosition).Magnitude
														)
													then
														fireproximityprompt(prompt)
													else
														t324.Christmas.SetBusy(true, false)
														_tp(
															CFrame.new(
																worldPosition
																	+ Vector3.new(
																		0,
																		0,
																		math.max(1, prompt.MaxActivationDistance - 2)
																	)
															)
														)
													end
												end
											else
												worldPosition = model:GetPivot().Position

												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end
											end
										else
											parent4 = prompt.Parent

											if not parent4:IsA("BasePart") then
												worldPosition = model:GetPivot().Position

												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end

												return true
											end

											worldPosition = prompt.Parent.Position

											if worldPosition then
												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end

												return true
											end

											worldPosition = model:GetPivot().Position

											if
												not (
													prompt.MaxActivationDistance - 1
													< (fn6().Position - worldPosition).Magnitude
												)
											then
												fireproximityprompt(prompt)
											else
												t324.Christmas.SetBusy(true, false)
												_tp(
													CFrame.new(
														worldPosition
															+ Vector3.new(
																0,
																0,
																math.max(1, prompt.MaxActivationDistance - 2)
															)
													)
												)
											end
										end

										return true
									end

									target2 = input.Target

									if not target2 then
										return true
									end

									_L.t3_4 = target2.Parent
									n35 = bit32.lshift(v42, 9)

									if not _L.t3_4 then
										return true
									end

									proximityPrompt = target2:FindFirstChildWhichIsA("ProximityPrompt", true)
									clickDetector = target2:FindFirstChildOfClass("ClickDetector")

									if proximityPrompt then
										_L.t3_7 = proximityPrompt.Parent

										if _L.t3_7:IsA("BasePart") then
											position3 = proximityPrompt.Parent.Position

											if position3 then
												maxActivationDistance = proximityPrompt.MaxActivationDistance
													or input.Reach
												_L.t3_8 = (fn6().Position - position3).Magnitude
												_L.t800002_4 = bit32.bxor(n35, v43)

												if not (maxActivationDistance - 1 < _L.t3_8) then
													if proximityPrompt.Enabled then
														fireproximityprompt(proximityPrompt)
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															position3
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, maxActivationDistance - 2)
																)
														)
													)
												end

												n35 = _L.t800002_4 + 1353144696
												return true
											end

											pivot3 = target2:GetPivot()
											position4 = pivot3.Position

											if proximityPrompt then
												maxActivationDistance2 = proximityPrompt.MaxActivationDistance
													or input.Reach
											else
												maxActivationDistance2 = input.Reach
											end

											magnitude = (fn6().Position - position4).Magnitude

											if not (maxActivationDistance2 - 1 < magnitude) then
												if proximityPrompt then
													if proximityPrompt.Enabled then
														fireproximityprompt(proximityPrompt)
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												elseif clickDetector then
													fireclickdetector(clickDetector)
												end
											else
												t324.Christmas.SetBusy(true, false)
												_tp(
													CFrame.new(
														position4
															+ Vector3.new(0, 0, math.max(1, maxActivationDistance2 - 2))
													)
												)
											end
										else
											pivot3 = target2:GetPivot()
											position4 = pivot3.Position

											if proximityPrompt then
												maxActivationDistance2 = proximityPrompt.MaxActivationDistance
													or input.Reach
											else
												maxActivationDistance2 = input.Reach
											end

											magnitude = (fn6().Position - position4).Magnitude

											if not (maxActivationDistance2 - 1 < magnitude) then
												if proximityPrompt then
													if proximityPrompt.Enabled then
														fireproximityprompt(proximityPrompt)
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												elseif clickDetector then
													fireclickdetector(clickDetector)
												end
											else
												t324.Christmas.SetBusy(true, false)
												_tp(
													CFrame.new(
														position4
															+ Vector3.new(0, 0, math.max(1, maxActivationDistance2 - 2))
													)
												)
											end
										end

										return true
									else
										pivot3 = target2:GetPivot()
										position4 = pivot3.Position

										if proximityPrompt then
											maxActivationDistance2 = proximityPrompt.MaxActivationDistance
												or input.Reach
										else
											maxActivationDistance2 = input.Reach
										end

										magnitude = (fn6().Position - position4).Magnitude

										if not (maxActivationDistance2 - 1 < magnitude) then
											if proximityPrompt then
												if proximityPrompt.Enabled then
													fireproximityprompt(proximityPrompt)
												elseif clickDetector then
													fireclickdetector(clickDetector)
												end
											elseif clickDetector then
												fireclickdetector(clickDetector)
											end
										else
											t324.Christmas.SetBusy(true, false)
											_tp(
												CFrame.new(
													position4
														+ Vector3.new(0, 0, math.max(1, maxActivationDistance2 - 2))
												)
											)
										end
									end

									return true
								end

								_L.t4_1 = typeof(input.Target) == "Instance"
								v111 = bit32.bxor(v43, v42)

								if _L.t4_1 and input.Target.Parent then
									pivot4 = input.Target:GetPivot()
									_L.t800002_3 = v42 * 100
									reach = require(t324.Christmas.Script.HouseFx.Nutcracker.Config).WHACK.Reach
									_L.t5_1 = pivot4.Position

									if
										not (reach - 1 < ((fn6().Position - _L.t5_1) * Vector3.new(1, 0, 1)).Magnitude)
									then
										if input.Open then
											_L.t3_6 = t324
											_L.t1_3 = bit32.bxor(v111, _L.t800002_3)
											_L.t3_6.Christmas.Click(pivot4.Position)
											v111 = bit32.bxor(_L.t1_3, 96716100)
										end
									else
										t324.Christmas.SetBusy(true, false)
										_tp(pivot4 * CFrame.new(0, 0, reach - 2))
									end
								end

								return true
							end

							if input.Sent then
								return true
							end
							vim1:SendKeyEvent(true, Enum.KeyCode.One, false, game)
							vim1:SendKeyEvent(false, Enum.KeyCode.One, false, game)
							input.Sent = true
							return true
						else
							_L.t39 = t324.Christmas
						end

						_L.t39.Input = nil
						return false
					else
						t324.Christmas.Status("Input", input.Kind)
						christmas3 = t324.Christmas
						v42 = bit32.bxor(n18, 4274209973)
						trace2 = christmas3.Trace
						str3 = input.Kind .. "/Input"
						action = t324.Christmas.Action
						position = fn6()

						if position then
							position = fn6().Position
							n17 = bit32.band(n17, n19) - 799915392
						end

						target = input.Target
						open = input.Open
						n20 = input.Until and input.Until - tick()
						v43 = bit32.bxor(n19, n17)
						v44 = t324.Christmas.Scene.free()
						cameraType = workspace.CurrentCamera.CameraType
						n21 = bit32.band(n17, v42)
						trace2(
							str3,
							"Action=",
							action,
							"Root=",
							position,
							"Target=",
							target,
							"Open=",
							open,
							"Remaining=",
							n20,
							"Free=",
							v44,
							"Camera=",
							cameraType,
							"GameMotion=",
							t324.Christmas.GameMotion
						)

						if input.Kind ~= "Decoy" then
							if input.Kind ~= "Nutcracker" then
								if input.Kind ~= "Ignatius" then
									if input.Kind ~= "ToyTrain" then
										kind = input.Kind
										v45 = bit32.bxor(v43, n21)

										if kind ~= "RichManAwait" then
											if input.Kind ~= "RichMan" then
												if input.Kind ~= "SnowballFight" then
													if input.Kind ~= "Inspector" then
														if input.Kind ~= "Shafi" then
															if input.Kind ~= "Chains" then
																if input.Kind ~= "SnowGlobeBoard" then
																	flag7 = input.Kind == "SnowGlobe"
																	v46 = bit32.bxor(v45, v42)

																	if flag7 then
																		if t324.Christmas.Scene.free() then
																			t324.Christmas.Input = nil
																			return false
																		end
																		snowGlobe = t324.Christmas.Models.SnowGlobe
																		n22 = 0

																		if snowGlobe then
																			parent = snowGlobe.Parent

																			if parent then
																				snowGlobe = snowGlobe:FindFirstChild(
																					"SnowGlobe"
																				)

																				if snowGlobe then
																					snowGlobe =
																						snowGlobe:FindFirstChild(
																							"Bubble"
																						)

																					if n22 == 0 then
																						snowGlobe = snowGlobe
																							and snowGlobe:FindFirstChild(
																								"SnowGlobeGlass"
																							)
																					end

																					v47 = ipairs
																					Config = require(
																						t324.Christmas.Script.HouseFx.SnowGlobe.Config
																					)
																					v48 = bit32.bxor(v46, n21)
																					v49, v50, v51 = v47(Config.MARKS)
																					v52 = __geniter(v49, v50, v51)

																					while true do
																						local t1288_534_d1_1 =
																							table.pack(v52())

																						if not t1288_534_d1_1[1] then
																							break
																						end

																						v53 = t1288_534_d1_1[3]

																						if snowGlobe then
																							v54 =
																								snowGlobe:FindFirstChild(
																									v53.Part
																								)

																							if
																								v54
																								and v54:IsA("BasePart")
																							then
																								if
																									not (
																										v54.Transparency
																										<= 0.01
																									)
																								then
																									continue
																								end
																								t324.Christmas.Click(
																									v54.Position
																								)
																								break
																							end
																						end
																					end

																					v46 = bit32.bxor(v48, 180609)
																				else
																					n22 = 29

																					if n22 == 0 then
																						snowGlobe = snowGlobe
																							and snowGlobe:FindFirstChild(
																								"SnowGlobeGlass"
																							)
																					end

																					v47 = ipairs
																					Config = require(
																						t324.Christmas.Script.HouseFx.SnowGlobe.Config
																					)
																					v48 = bit32.bxor(v46, n21)
																					v49, v50, v51 = v47(Config.MARKS)
																					v52 = __geniter(v49, v50, v51)

																					while true do
																						local t1288_534_d1_1 =
																							table.pack(v52())

																						if not t1288_534_d1_1[1] then
																							break
																						end

																						v53 = t1288_534_d1_1[3]

																						if snowGlobe then
																							v54 =
																								snowGlobe:FindFirstChild(
																									v53.Part
																								)

																							if
																								v54
																								and v54:IsA("BasePart")
																							then
																								if
																									not (
																										v54.Transparency
																										<= 0.01
																									)
																								then
																									continue
																								end
																								t324.Christmas.Click(
																									v54.Position
																								)
																								break
																							end
																						end
																					end

																					v46 = bit32.bxor(v48, 180609)
																				end
																			else
																				snowGlobe = parent
																				n22 = 29

																				if n22 == 0 then
																					snowGlobe = snowGlobe
																						and snowGlobe:FindFirstChild(
																							"SnowGlobeGlass"
																						)
																				end

																				v47 = ipairs
																				Config = require(
																					t324.Christmas.Script.HouseFx.SnowGlobe.Config
																				)
																				v48 = bit32.bxor(v46, n21)
																				v49, v50, v51 = v47(Config.MARKS)
																				v52 = __geniter(v49, v50, v51)

																				while true do
																					local t1288_534_d1_1 =
																						table.pack(v52())

																					if not t1288_534_d1_1[1] then
																						break
																					end

																					v53 = t1288_534_d1_1[3]

																					if snowGlobe then
																						v54 = snowGlobe:FindFirstChild(
																							v53.Part
																						)

																						if
																							v54 and v54:IsA("BasePart")
																						then
																							if
																								not (
																									v54.Transparency
																									<= 0.01
																								)
																							then
																								continue
																							end
																							t324.Christmas.Click(
																								v54.Position
																							)
																							break
																						end
																					end
																				end

																				v46 = bit32.bxor(v48, 180609)
																			end
																		else
																			if n22 == 0 then
																				snowGlobe = snowGlobe
																					and snowGlobe:FindFirstChild(
																						"SnowGlobeGlass"
																					)
																			end

																			v47 = ipairs
																			Config = require(
																				t324.Christmas.Script.HouseFx.SnowGlobe.Config
																			)
																			v48 = bit32.bxor(v46, n21)
																			v49, v50, v51 = v47(Config.MARKS)
																			v52 = __geniter(v49, v50, v51)

																			while true do
																				local t1288_534_d1_1 = table.pack(v52())

																				if not t1288_534_d1_1[1] then
																					break
																				end

																				v53 = t1288_534_d1_1[3]

																				if snowGlobe then
																					v54 = snowGlobe:FindFirstChild(
																						v53.Part
																					)

																					if v54 and v54:IsA("BasePart") then
																						if
																							not (
																								v54.Transparency
																								<= 0.01
																							)
																						then
																							continue
																						end
																						t324.Christmas.Click(
																							v54.Position
																						)
																						break
																					end
																				end
																			end

																			v46 = bit32.bxor(v48, 180609)
																		end

																		v45 = bit32.bxor(v46, 967161)
																		return true
																	end

																	v45 = bit32.bxor(v46, 967161)
																	return true
																end

																t324.Christmas.BoardCannon(input)
																return true
															end

															Shared =
																require(t324.Christmas.Script.HouseFx.SealedKing.Shared)
															v55 = fn6()
															raycastParams = RaycastParams.new()
															raycastParams.FilterType = Enum.RaycastFilterType.Exclude
															raycastParams.FilterDescendantsInstances = { plr.Character }
															hit = workspace:Raycast(
																v55.Position,
																Vector3.new(0, -Shared.STORM.Probe, 0),
																raycastParams
															)
															height = input.Height

															if not height then
																max = math.max
																v56 = v42

																if hit then
																	y = hit.Position.Y
																	v57 = bit32.bxor(v45, v56)
																	y = y or Shared.state.Frame.Y
																	v45 = bit32.bxor(v57, 967161)
																else
																	y = Shared.state.Frame.Y
																end

																height = max(y, Shared.state.Frame.Y)
																	+ Shared.STORM.Tall
																	+ 3
																n21 = v56 - 786552
															end

															input.Height = height
															t324.Christmas.SetBusy(true, false)
															_tp(
																CFrame.new(v55.Position.X, input.Height, v55.Position.Z)
															)
															return true
														end

														shafiDupes = workspace:FindFirstChild("ShafiDupes")

														if shafiDupes then
															v58 = ipairs
															descendants = shafiDupes:GetDescendants() or {}
														else
															v58 = ipairs
															descendants = {}
														end

														v59, v60, v61 = v58(descendants)
														v62 = __geniter(v59, v60, v61)

														while true do
															local t1095_1273_d1_1 = table.pack(v62())

															if not t1095_1273_d1_1[1] then
																break
															end

															v63 = t1095_1273_d1_1[3]

															if
																v63:IsA("Highlight")
																and v63.Adornee
																and v63.Adornee.Parent
															then
																if v63.Adornee:IsA("Model") then
																	v64, v65 =
																		workspace.CurrentCamera:WorldToScreenPoint(
																			v63.Adornee:GetPivot().Position
																		)

																	if v65 then
																		if not (v64.Z > 0) then
																			continue
																		end
																		christmas4 = t324.Christmas
																		v66 = bit32.bxor(v45, 3661391183)
																		christmas4.Click(
																			v63.Adornee:GetPivot().Position
																		)
																		v45 = bit32.bxor(v66, 3661391183)
																		break
																	end

																	continue
																end

																continue
															end
														end

														return true
													end

													inspector = t324.Christmas.Models.Inspector
													inspector = inspector and inspector.Button

													if inspector and inspector.Parent then
														pivot = inspector:GetPivot()

														if not t324.Christmas.Scene.free() then
															t324.Christmas.Click(pivot.Position)
															return true
														end

														position2 = pivot.Position

														if not ((fn6().Position - position2).Magnitude > 6) then
															t324.Christmas.Click(pivot.Position)
														else
															_tp(pivot * CFrame.new(0, 3, 2))
														end
													end

													return true
												end

												if typeof(input.Origin) == "Vector3" then
													v67 = fn6()
													humanoid = plr.Character:FindFirstChildOfClass("Humanoid")
													hit2 =
														require(t324.Christmas.Script.HouseFx.SnowballFight.Config).HIT
													Snow = require(t324.Christmas.Script.HouseFx.SnowballFight.Snow)

													if type(getupvalues) == "function" then
														v68 = table.pack(getupvalues(Snow.step))
														table.unpack(v68, 1, v68.n)
														v69 = pairs
														unpack_ = table.unpack
														v70 = bit32.bxor(v45, v42)
														v71, v72, v73 = v69(unpack_(v68, 1, v68.n))
														n23 = bit32.bxor(v42, v70)
														v74 = __geniter(v71, v72, v73)

														while true do
															balls = nil
															n24 = 0
															local v112 = table.pack(v74())

															if not v112[1] then
																break
															end

															v75 = v112[3]

															if type(v75) == "table" and v75.Balls then
																balls = v75.Balls
																n24 = 95
																break
															end
														end

														if n24 == 0 then
															balls = nil
														end

														if balls then
															v76 = n23
															n25 = -hit2.Lane + 3
															n26 = hit2.Lane - 3

															v77, v78, v79 = ipairs({
																math.clamp(
																	v67.Position.X - input.Origin.X,
																	-hit2.Lane + 3,
																	hit2.Lane - 3
																),
																n25,
																0,
																n26,
															})

															n27 = -math.huge
															v80 = nil
															v81 = __geniter(v77, v78, v79)
															local t793_1734_d1_1 = table.pack(v81())

															if t793_1734_d1_1[1] then
																v82 = t793_1734_d1_1[3]

																while true do
																	hipHeight = humanoid.HipHeight
																	vector_2 = Vector3.new(
																		input.Origin.X + v82,
																		Snow.floor() + hipHeight + v67.Size.Y / 2,
																		math.max(
																			v67.Position.Z,
																			input.Origin.Z + hit2.Hearth + 3
																		)
																	)
																	v83, v84, v85 = ipairs(balls)
																	v86 = fn4(v83, v84, v85)
																	v87 = bit32.bxor(v70, 3555777608)
																	exitTo2 = nil

																	while true do
																		v88, v89 = v86[1](v86[2], v86[3])
																		v90 = v89
																		v86[3] = v88

																		if v88 == nil then
																			break
																		end

																		if
																			v90.Harmful
																			and v90.Part
																			and v90.Part.Parent
																		then
																			started = v90.Started
																			n28 = math.clamp(
																				(os.clock() + 0.35 - started)
																					/ v90.Seconds,
																				0,
																				1
																			)

																			v91, v92, v93 = ipairs({
																				v90.Part.Position,
																				v90.From:Lerp(v90.To, n28)
																					+ Vector3.new(
																						0,
																						4 * v90.Arc * n28 * (1 - n28),
																						0
																					),
																			})

																			v94 = fn4(v91, v92, v93)
																			exitTo = nil

																			while true do
																				v95, v96 = v94[1](v94[2], v94[3])
																				v94[3] = v95

																				if v95 == nil then
																					break
																				end

																				n29 = hit2.Tall + 2
																				if
																					math.abs(v96.Y - vector_2.Y)
																					<= n29
																				then
																					exitTo = 1
																					break
																				end
																			end

																			if exitTo == 1 then
																				exitTo2 = 1
																				break
																			end
																		end
																	end

																	if exitTo2 == 1 then
																		n30 = math.min(
																			math.huge,
																			((vector_2 - v96) * Vector3.new(1, 0, 1)).Magnitude
																		)

																		while true do
																			v97, v98 = v94[1](v94[2], v94[3])
																			v94[3] = v97

																			if v97 ~= nil then
																				n31 = hit2.Tall + 2
																				if
																					not (
																						math.abs(v98.Y - vector_2.Y)
																						<= n31
																					)
																				then
																					continue
																				end
																				n30 = math.min(
																					n30,
																					((vector_2 - v98) * Vector3.new(
																						1,
																						0,
																						1
																					)).Magnitude
																				)
																				continue
																			end

																			exitTo3 = nil

																			while true do
																				v99, v100 = v86[1](v86[2], v86[3])
																				v101 = v100
																				v86[3] = v99

																				if v99 == nil then
																					break
																				end

																				if
																					v101.Harmful
																					and v101.Part
																					and v101.Part.Parent
																				then
																					exitTo3 = 1
																					break
																				end
																			end

																			if exitTo3 == 1 then
																				started2 = v101.Started
																				n32 = math.clamp(
																					(os.clock() + 0.35 - started2)
																						/ v101.Seconds,
																					0,
																					1
																				)

																				_L.t28_3, _L.t29_1, _L.t30_1 = ipairs({
																					v101.Part.Position,
																					v101.From:Lerp(v101.To, n32)
																						+ Vector3.new(
																							0,
																							4
																								* v101.Arc
																								* n32
																								* (1 - n32),
																							0
																						),
																				})

																				v94 = fn4(_L.t28_3, _L.t29_1, _L.t30_1)
																				continue
																			end

																			break
																		end

																		if n27 < n30 then
																			n27 = n30
																			v80 = vector_2
																		end

																		v70 = bit32.bxor(v87, 3555777608)
																		local t642_2134_d1_1 = table.pack(v81())
																		if t642_2134_d1_1[1] then
																			v82 = t642_2134_d1_1[3]
																			continue
																		end
																		break
																	end

																	if n27 < math.huge then
																		n27 = math.huge
																		v80 = vector_2
																	end

																	v70 = bit32.bxor(v87, 3555777608)
																	local v112 = table.pack(v81())
																	if v112[1] then
																		v82 = v112[3]
																		continue
																	end
																	break
																end
															end

															t324.Christmas.SetBusy(true, false)

															if v80 then
																_tp(CFrame.new(v80))
																v102 = bit32.band(n23, 4294967295)
																v103 = bit32.band(v76, 4294967295)
																v104 = bit32.band(v102, 65535)
																_L.t950014 = bit32.rshift(v102, 16)
																v105 = bit32.band(v103, 65535)
																n23 = bit32.band(
																	v104 * v105
																		+ bit32.lshift(
																			bit32.band(
																				v104 * bit32.rshift(v103, 16)
																					+ _L.t950014 * v105,
																				65535
																			),
																			16
																		),
																	4294967295
																) - 2540788552
															end

															return true
														end

														v45 = bit32.bxor(v70, 967161)
													end

													_L.t1_13 = bit32.bxor(v45, 3565788489)
													t324.Christmas.Status(
														"Input",
														"SnowballFight: projectile state unavailable"
													)
													v45 = bit32.bxor(_L.t1_13, 3565788489)
												end

												return true
											else
												ming = type(input.Props) == "table" and input.Props.Ming
												_L.t13 = t324.Christmas.Trace
												_L.t6_4 = input.Props

												if ming then
													parent2 = ming.Parent
													parent3 = ming.Parent

													if parent3 then
														parent3 = (fn6().Position - ming:GetPivot().Position).Magnitude
													end
												else
													parent2 = ming
													parent3 = ming
												end

												_L.t13(
													"RichMan/Vase",
													"Props=",
													_L.t6_4,
													"Ming=",
													ming,
													"Parent=",
													parent2,
													"Distance=",
													parent3
												)

												if ming and ming.Parent then
													pivot2 = ming:GetPivot()
													_L.t4_8 = pivot2.Position
													_L.t3_16 = (fn6().Position - _L.t4_8).Magnitude
													v106 = bit32.bxor(v45, 3262042802)

													if not (_L.t3_16 > 8) then
														_L.t7_3, _L.t8_5, _L.t9_4 = ipairs(ming:GetDescendants())
														_L.t900002_2 = __geniter(_L.t7_3, _L.t8_5, _L.t9_4)
														exitTo4 = nil

														while true do
															local v112 = table.pack(_L.t900002_2())

															if not v112[1] then
																break
															end

															v107 = v112[3]

															if v107:IsA("BasePart") then
																_L.t23 = v107.Position
																_L.t4_9 = v107.Position
																t324.Christmas.Trace(
																	"RichMan/Part/" .. v107:GetFullName(),
																	"Registered=",
																	t324.CollectionService:HasTag(v107, "M1HitRegistry"),
																	"Position=",
																	_L.t23,
																	"Distance=",
																	(fn6().Position - _L.t4_9).Magnitude
																)
															end

															if
																v107:IsA("BasePart")
																and t324.CollectionService:HasTag(v107, "M1HitRegistry")
															then
																exitTo4 = 1
																break
															end
														end

														if exitTo4 == 1 then
															character = plr.Character
															_L.t23_1 = character.FindFirstChildOfClass
															t324.Christmas.Trace(
																"RichMan/HitBegin",
																"Part=",
																v107:GetFullName(),
																"Tool=",
																_L.t23_1(character, "Tool")
															)
															n34 = 0
															v108 = nil

															while true do
																n34 += 1

																if not (n34 <= 3) then
																	break
																else
																	v108 = t324.t21.Handlers.HitHiddenPart(v107)

																	if n34 < 3 then
																		task.wait(0.1)
																	end
																end
															end

															t324.Christmas.Trace(
																"RichMan/HitResult",
																"Hits=",
																3,
																"Result=",
																v108,
																"Tool=",
																plr.Character:FindFirstChildOfClass("Tool")
															)

															if v108 then
																_L.t4_12 = t324.Christmas.Input
																v106 = bit32.bxor(bit32.bxor(v106, n21), 180609)

																if _L.t4_12 == input then
																	input.Kind = "RichManAwait"
																	_L.t3_24 = t324
																	_L.t1_11 = bit32.bxor(v106, n21)
																	_L.t3_24.Christmas.SetBusy(true, true)
																	v106 = bit32.bxor(_L.t1_11, 180609)
																end
															else
																return true
															end

															return true
														end

														t324.Christmas.Status(
															"Input",
															"RichMan: Ming has no M1HitRegistry hitbox"
														)
													else
														t324.Christmas.SetBusy(true, false)
														_tp(pivot2 * CFrame.new(0, 0, 5))
													end

													v45 = bit32.bxor(v106, 3262042802)
												end

												return true
											end
										end

										t324.Christmas.SetBusy(true, true)
										t324.Christmas.Trace(
											"RichMan/WaitConfirmation",
											"ServerConfirmed=",
											input.Confirmed == true,
											"Action=",
											t324.Christmas.Action
										)
										return true
									end

									_L.t3_15, _L.t4_6, _L.t5_7 = pairs(input.Switches or {})
									_L.t900002_1 = __geniter(_L.t3_15, _L.t4_6, _L.t5_7)
									exitTo5 = nil

									while true do
										local v112 = table.pack(_L.t900002_1())

										if not v112[1] then
											break
										end

										v109 = v112[3]
										prompt = v109.Prompt
										model = v109.Model
										v110 = bit32.bxor(v43, n21)

										if prompt then
											if prompt.Parent then
												if prompt.Enabled then
													if model then
														if model.Parent then
															exitTo5 = 1
															break
														else
															v43 = bit32.bxor(v110, 180609)
														end
													else
														v43 = bit32.bxor(v110, 180609)
													end
												else
													v43 = bit32.bxor(v110, 180609)
												end
											else
												v43 = bit32.bxor(v110, 180609)
											end
										else
											v43 = bit32.bxor(v110, 180609)
										end
									end

									if exitTo5 == 1 then
										if prompt.Parent:IsA("Attachment") then
											worldPosition = prompt.Parent.WorldPosition

											if worldPosition then
												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end
											else
												parent4 = prompt.Parent

												if parent4:IsA("BasePart") then
													worldPosition = prompt.Parent.Position

													if worldPosition then
														if
															not (
																prompt.MaxActivationDistance - 1
																< (fn6().Position - worldPosition).Magnitude
															)
														then
															fireproximityprompt(prompt)
														else
															t324.Christmas.SetBusy(true, false)
															_tp(
																CFrame.new(
																	worldPosition
																		+ Vector3.new(
																			0,
																			0,
																			math.max(
																				1,
																				prompt.MaxActivationDistance - 2
																			)
																		)
																)
															)
														end
													else
														worldPosition = model:GetPivot().Position

														if
															not (
																prompt.MaxActivationDistance - 1
																< (fn6().Position - worldPosition).Magnitude
															)
														then
															fireproximityprompt(prompt)
														else
															t324.Christmas.SetBusy(true, false)
															_tp(
																CFrame.new(
																	worldPosition
																		+ Vector3.new(
																			0,
																			0,
																			math.max(
																				1,
																				prompt.MaxActivationDistance - 2
																			)
																		)
																)
															)
														end
													end
												else
													worldPosition = model:GetPivot().Position

													if
														not (
															prompt.MaxActivationDistance - 1
															< (fn6().Position - worldPosition).Magnitude
														)
													then
														fireproximityprompt(prompt)
													else
														t324.Christmas.SetBusy(true, false)
														_tp(
															CFrame.new(
																worldPosition
																	+ Vector3.new(
																		0,
																		0,
																		math.max(1, prompt.MaxActivationDistance - 2)
																	)
															)
														)
													end
												end
											end
										elseif prompt.Parent:IsA("BasePart") then
											worldPosition = prompt.Parent.Position

											if worldPosition then
												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end
											else
												worldPosition = model:GetPivot().Position

												if
													not (
														prompt.MaxActivationDistance - 1
														< (fn6().Position - worldPosition).Magnitude
													)
												then
													fireproximityprompt(prompt)
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															worldPosition
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, prompt.MaxActivationDistance - 2)
																)
														)
													)
												end
											end
										else
											worldPosition = model:GetPivot().Position

											if
												not (
													prompt.MaxActivationDistance - 1
													< (fn6().Position - worldPosition).Magnitude
												)
											then
												fireproximityprompt(prompt)
											else
												t324.Christmas.SetBusy(true, false)
												_tp(
													CFrame.new(
														worldPosition
															+ Vector3.new(
																0,
																0,
																math.max(1, prompt.MaxActivationDistance - 2)
															)
													)
												)
											end
										end
									end

									return true
								end

								target2 = input.Target

								if target2 then
									_L.t3_4 = target2.Parent
									n35 = bit32.lshift(v42, 9)

									if not _L.t3_4 then
										return true
									end

									proximityPrompt = target2:FindFirstChildWhichIsA("ProximityPrompt", true)
									clickDetector = target2:FindFirstChildOfClass("ClickDetector")

									if proximityPrompt then
										if proximityPrompt.Parent:IsA("BasePart") then
											position3 = proximityPrompt.Parent.Position

											if position3 then
												maxActivationDistance = proximityPrompt.MaxActivationDistance
													or input.Reach
												_L.t3_8 = (fn6().Position - position3).Magnitude
												_L.t800002_4 = bit32.bxor(n35, v43)

												if not (maxActivationDistance - 1 < _L.t3_8) then
													if proximityPrompt.Enabled then
														fireproximityprompt(proximityPrompt)
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															position3
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, maxActivationDistance - 2)
																)
														)
													)
												end

												n35 = _L.t800002_4 + 1353144696
											else
												pivot3 = target2:GetPivot()
												position4 = pivot3.Position

												if proximityPrompt then
													maxActivationDistance2 = proximityPrompt.MaxActivationDistance
														or input.Reach
												else
													maxActivationDistance2 = input.Reach
												end

												magnitude = (fn6().Position - position4).Magnitude

												if not (maxActivationDistance2 - 1 < magnitude) then
													if proximityPrompt then
														if proximityPrompt.Enabled then
															fireproximityprompt(proximityPrompt)
														elseif clickDetector then
															fireclickdetector(clickDetector)
														end
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												else
													t324.Christmas.SetBusy(true, false)
													_tp(
														CFrame.new(
															position4
																+ Vector3.new(
																	0,
																	0,
																	math.max(1, maxActivationDistance2 - 2)
																)
														)
													)
												end
											end
										else
											pivot3 = target2:GetPivot()
											position4 = pivot3.Position

											if proximityPrompt then
												maxActivationDistance2 = proximityPrompt.MaxActivationDistance
													or input.Reach
											else
												maxActivationDistance2 = input.Reach
											end

											magnitude = (fn6().Position - position4).Magnitude

											if not (maxActivationDistance2 - 1 < magnitude) then
												if proximityPrompt then
													if proximityPrompt.Enabled then
														fireproximityprompt(proximityPrompt)
													elseif clickDetector then
														fireclickdetector(clickDetector)
													end
												elseif clickDetector then
													fireclickdetector(clickDetector)
												end
											else
												t324.Christmas.SetBusy(true, false)
												_tp(
													CFrame.new(
														position4
															+ Vector3.new(0, 0, math.max(1, maxActivationDistance2 - 2))
													)
												)
											end
										end
									else
										position4 = target2:GetPivot().Position

										if proximityPrompt then
											maxActivationDistance2 = proximityPrompt.MaxActivationDistance
												or input.Reach
										else
											maxActivationDistance2 = input.Reach
										end

										if
											not (maxActivationDistance2 - 1 < (fn6().Position - position4).Magnitude)
										then
											if proximityPrompt then
												if proximityPrompt.Enabled then
													fireproximityprompt(proximityPrompt)
												elseif clickDetector then
													fireclickdetector(clickDetector)
												end
											elseif clickDetector then
												fireclickdetector(clickDetector)
											end
										else
											t324.Christmas.SetBusy(true, false)
											_tp(
												CFrame.new(
													position4
														+ Vector3.new(0, 0, math.max(1, maxActivationDistance2 - 2))
												)
											)
										end
									end
								else
									return true
								end

								return true
							end

							_L.t4_1 = typeof(input.Target) == "Instance"
							v111 = bit32.bxor(v43, v42)

							if _L.t4_1 and input.Target.Parent then
								pivot4 = input.Target:GetPivot()
								_L.t800002_3 = v42 * 100
								reach = require(t324.Christmas.Script.HouseFx.Nutcracker.Config).WHACK.Reach
								_L.t5_1 = pivot4.Position

								if not (reach - 1 < ((fn6().Position - _L.t5_1) * Vector3.new(1, 0, 1)).Magnitude) then
									if input.Open then
										_L.t3_6 = t324
										_L.t1_3 = bit32.bxor(v111, _L.t800002_3)
										_L.t3_6.Christmas.Click(pivot4.Position)
										v111 = bit32.bxor(_L.t1_3, 96716100)
									end
								else
									t324.Christmas.SetBusy(true, false)
									_tp(pivot4 * CFrame.new(0, 0, reach - 2))
								end
							end

							return true
						end

						if input.Sent then
							return true
						end
						vim1:SendKeyEvent(true, Enum.KeyCode.One, false, game)
						vim1:SendKeyEvent(false, Enum.KeyCode.One, false, game)
						input.Sent = true
						return true
					end
				end

				return false
			end

			t324.Christmas.FarmGift = function(arg2)
				local v42 = arg2

				local v43 = t324.Christmas.Enemy(v42.Position, 300, true)

				if v43 then
					if not t324.Christmas.Claim(5) then
						return true
					end

					t324.Christmas.SetBusy(true, false)
					t324.Christmas.Status("Fight", v43.Name)
					index.Kill(v43, true, v43.HumanoidRootPart.CFrame, 10)
					return true
				end

				local v44 = workspace:FindFirstChild(t324.Christmas.GiftConfig.FOLDER)
				local gift = t324.Christmas.Gift
				local n20, christmas3, n21, v45, v46, v47, v48, v49, n22, children, v50, v51, v52, v53, v54, exitTo
				local v55, v56, v57, broken, magnitude, exitTo2, v58, v59, v60, broken2, magnitude2

				if gift then
					local parent = gift.Parent

					local v61

					if parent then
						local broken3 = t324.Christmas.GiftConfig.STATES.Broken

						if gift:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) == broken3 then
							t324.Christmas.Gift = nil
							christmas3 = t324.Christmas

							christmas3.GiftHit = nil

							if v44 then
								children = v44:GetChildren()

								if children then
									v50 = ipairs
								else
									v50 = ipairs
									children = {}
								end
							else
								v50 = ipairs
								children = {}
							end

							v51, v52, v53 = v50(children)
							v54 = fn4(v51, v52, v53)
							exitTo = nil

							while true do
								v55, v61 = v54[1](v54[2], v54[3])
								v56 = v61
								v54[3] = v55

								if v55 == nil then
									break
								end

								v57 = v56:FindFirstChild(t324.Christmas.GiftConfig.CORE)

								if v56:IsA("Model") and v57 and v57:IsA("BasePart") then
									broken = t324.Christmas.GiftConfig.STATES.Broken

									if v56:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) ~= broken then
										magnitude = (v42.Position - v57.Position).Magnitude
										if magnitude < math.huge then
											exitTo = 1
											break
										end
									end
								end
							end

							if exitTo == 1 then
								while true do
									t324.Christmas.Gift = v56
									exitTo2 = nil

									while true do
										v58, v59 = v54[1](v54[2], v54[3])
										v54[3] = v58

										if v58 == nil then
											break
										end

										v60 = v59:FindFirstChild(t324.Christmas.GiftConfig.CORE)

										if v59:IsA("Model") and v60 and v60:IsA("BasePart") then
											broken2 = t324.Christmas.GiftConfig.STATES.Broken

											if
												v59:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State)
												~= broken2
											then
												magnitude2 = (v42.Position - v60.Position).Magnitude
												if magnitude2 < magnitude then
													exitTo2 = 1
													break
												end
											end
										end
									end

									if exitTo2 == 1 then
										v56 = v59
										magnitude = magnitude2
										continue
									end

									break
								end
							end

							gift = t324.Christmas.Gift

							if not gift then
								return false
							end
						end
					else
						t324.Christmas.Gift = nil
						christmas3 = t324.Christmas

						christmas3.GiftHit = nil

						if v44 then
							children = v44:GetChildren()

							if children then
								v50 = ipairs
							else
								v50 = ipairs
								children = {}
							end
						else
							v50 = ipairs
							children = {}
						end

						v51, v52, v53 = v50(children)
						v54 = fn4(v51, v52, v53)
						exitTo = nil

						while true do
							v55, v61 = v54[1](v54[2], v54[3])
							v56 = v61
							v54[3] = v55

							if v55 == nil then
								break
							end

							v57 = v56:FindFirstChild(t324.Christmas.GiftConfig.CORE)

							if v56:IsA("Model") and v57 and v57:IsA("BasePart") then
								broken = t324.Christmas.GiftConfig.STATES.Broken

								if v56:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) ~= broken then
									magnitude = (v42.Position - v57.Position).Magnitude
									if magnitude < math.huge then
										exitTo = 1
										break
									end
								end
							end
						end

						if exitTo == 1 then
							while true do
								t324.Christmas.Gift = v56
								exitTo2 = nil

								while true do
									v58, v59 = v54[1](v54[2], v54[3])
									v54[3] = v58

									if v58 == nil then
										break
									end

									v60 = v59:FindFirstChild(t324.Christmas.GiftConfig.CORE)

									if v59:IsA("Model") and v60 and v60:IsA("BasePart") then
										broken2 = t324.Christmas.GiftConfig.STATES.Broken

										if v59:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) ~= broken2 then
											magnitude2 = (v42.Position - v60.Position).Magnitude
											if magnitude2 < magnitude then
												exitTo2 = 1
												break
											end
										end
									end
								end

								if exitTo2 == 1 then
									v56 = v59
									magnitude = magnitude2
									continue
								end

								break
							end
						end

						gift = t324.Christmas.Gift

						if not gift then
							return false
						end
					end
				else
					t324.Christmas.Gift = nil
					christmas3 = t324.Christmas

					christmas3.GiftHit = nil

					if v44 then
						children = v44:GetChildren()

						if children then
							v50 = ipairs
						else
							v50 = ipairs
							children = {}
						end
					else
						v50 = ipairs
						children = {}
					end

					v51, v52, v53 = v50(children)
					v54 = fn4(v51, v52, v53)
					exitTo = nil

					while true do
						v55, v56 = v54[1](v54[2], v54[3])
						v54[3] = v55

						if v55 == nil then
							break
						end

						v57 = v56:FindFirstChild(t324.Christmas.GiftConfig.CORE)

						if v56:IsA("Model") and v57 and v57:IsA("BasePart") then
							broken = t324.Christmas.GiftConfig.STATES.Broken

							if v56:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) ~= broken then
								magnitude = (v42.Position - v57.Position).Magnitude
								if magnitude < math.huge then
									exitTo = 1
									break
								end
							end
						end
					end

					if exitTo == 1 then
						while true do
							t324.Christmas.Gift = v56
							exitTo2 = nil

							while true do
								v58, v59 = v54[1](v54[2], v54[3])
								v54[3] = v58

								if v58 == nil then
									break
								end

								v60 = v59:FindFirstChild(t324.Christmas.GiftConfig.CORE)

								if v59:IsA("Model") and v60 and v60:IsA("BasePart") then
									broken2 = t324.Christmas.GiftConfig.STATES.Broken

									if v59:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.State) ~= broken2 then
										magnitude2 = (v42.Position - v60.Position).Magnitude
										if magnitude2 < magnitude then
											exitTo2 = 1
											break
										end
									end
								end
							end

							if exitTo2 == 1 then
								v56 = v59
								magnitude = magnitude2
								continue
							end

							break
						end
					end

					gift = t324.Christmas.Gift

					if not gift then
						return false
					end
				end

				if not t324.Christmas.Claim(5) then
					return true
				end

				t324.Christmas.SetBusy(true, false)
				local status = t324.Christmas.Status
				local attribute = gift:GetAttribute(t324.Christmas.GiftConfig.ATTRIBUTES.Hits)
				local str3

				if attribute then
					str3 = tostring(attribute)
				else
					str3 = tostring(0)
				end

				status("Gift", str3 .. "/" .. t324.Christmas.GiftConfig.HITS_TO_BREAK)
				local v61, v62, v63, v64, v65

				if t324.Christmas.GiftHit then
					if not t324.Christmas.GiftHit:IsDescendantOf(gift) then
						v61, v62, v63 = ipairs(gift:GetDescendants())
						v64 = __geniter(v61, v62, v63)

						while true do
							local v66 = table.pack(v64())

							if not v66[1] then
								break
							end

							v65 = v66[3]

							if v65:IsA("BasePart") then
								local collectionService = t324.CollectionService
								if collectionService:HasTag(v65, "M1HitRegistry") then
									t324.Christmas.GiftHit = v65
									break
								end
							end
						end
					end
				else
					v61, v62, v63 = ipairs(gift:GetDescendants())
					v64 = __geniter(v61, v62, v63)

					while true do
						local v66 = table.pack(v64())

						if not v66[1] then
							break
						end

						v65 = v66[3]

						if v65:IsA("BasePart") and t324.CollectionService:HasTag(v65, "M1HitRegistry") then
							t324.Christmas.GiftHit = v65
							break
						end
					end
				end

				local v66 = gift:FindFirstChild(t324.Christmas.GiftConfig.CORE)

				if v66 then
					if not ((v42.Position - v66.Position).Magnitude > 12) then
						if t324.Christmas.GiftHit then
							local handlers = t324.t21.Handlers
							handlers.HitHiddenPart(t324.Christmas.GiftHit)
						end
					else
						_tp(v66.CFrame * CFrame.new(0, 3, 6))
					end
				elseif t324.Christmas.GiftHit then
					t324.t21.Handlers.HitHiddenPart(t324.Christmas.GiftHit)
				end

				return true
			end

			t324.Christmas.WantsBoss = function()
				local autoChristmasKrampus = _G.AutoChristmasKrampus
				if autoChristmasKrampus then
					return autoChristmasKrampus
				end
				return _G.AutoChristmasSummon
			end

			t324.Christmas.BossResume = function()
				local v42 = t324.Christmas.WantsBoss()
				if v42 then
					return tick() - (t324.Christmas.BossFighting or 0) < 90
				end
				return v42
			end

			t324.Christmas.BossFell = function()
				local v42 = Enemies:FindFirstChild(t324.Christmas.Arena.BOSS)
				local v43 = t324.Christmas.Arena.center()
				local flag7 = v42 ~= nil

				if flag7 then
					flag7 = v43 ~= nil

					if flag7 then
						local humanoidRootPart = v42:FindFirstChild("HumanoidRootPart")
						flag7 = not humanoidRootPart
						if not humanoidRootPart then
							local n17 = v43.Y - t324.Christmas.Arena.DEPTH
							return v42:GetPivot().Position.Y < n17
						end
					end
				end

				return flag7
			end

			local christmas3 = t324.Christmas

			local function guardBoss(arg2, arg3)
				local humanoidRootPart = arg2.HumanoidRootPart
				local dutditattach = humanoidRootPart:FindFirstChild("dutditattach")

				if dutditattach then
					dutditattach:Destroy()
				end

				local position = humanoidRootPart.Position

				if arg3.Y - 2 <= position.Y and t324.Christmas.Arena.inside(position, arg3) then
					return true
				end

				local ok, result = pcall(isnetworkowner, humanoidRootPart)

				if not (ok and result) then
					return false
				end

				humanoidRootPart.CFrame =
					CFrame.new(arg3.X, arg3.Y + arg2.Humanoid.HipHeight + humanoidRootPart.Size.Y / 2 + 3, arg3.Z)
				humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
				humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
				return false
			end

			christmas3.GuardBoss = guardBoss
			local christmas4 = t324.Christmas

			local function bossStand(arg2, arg3)
				local n17 = (arg3 - arg2) * Vector3.new(1, 0, 1)

				if n17.Magnitude > 150 then
					t324.Christmas.BossSide = n17.Unit
				end

				local cframe = CFrame.new
				local v45 = t324

				return cframe(arg2 + (v45.Christmas.BossSide or Vector3.new(1, 0, 0)) * 14)
			end

			christmas4.BossStand = bossStand

			local function bossShelter(arg2, arg3)
				local v46 = arg2:FindFirstChild(t324.Christmas.Arena.STORM.Name)

				if not v46 then
					return nil
				end

				local v47, v48, v49 = ipairs(v46:GetChildren())
				local huge = math.huge
				local v50 = nil
				local v51 = __geniter(v47, v48, v49)

				while true do
					local v52 = table.pack(v51())

					if not v52[1] then
						break
					end

					local v53 = v52[3]
					local exitTo = nil

					while v53:IsA("Vector3Value") do
						local attribute = v53:GetAttribute("Owner")
						local magnitude = (v53.Value - arg3.Position).Magnitude

						if attribute ~= plr.UserId then
							if attribute ~= nil then
								if attribute == plr.UserId and magnitude < huge then
									huge = magnitude
									v50 = v53
									local v54 = table.pack(v51())

									if not v54[1] then
										exitTo = 2
										break
									end

									v53 = v54[3]
									continue
								end
							elseif magnitude < huge then
								huge = magnitude
								v50 = v53
								local v54 = table.pack(v51())

								if not v54[1] then
									exitTo = 1
									break
								end

								v53 = v54[3]
								continue
							end
						else
							magnitude = -1

							if attribute ~= nil then
								if attribute == plr.UserId and magnitude < huge then
									huge = magnitude
									v50 = v53
									local v54 = table.pack(v51())

									if not v54[1] then
										exitTo = 2
										break
									end

									v53 = v54[3]
									continue
								end
							elseif magnitude < huge then
								huge = magnitude
								v50 = v53
								local v54 = table.pack(v51())

								if not v54[1] then
									exitTo = 1
									break
								end

								v53 = v54[3]
								continue
							end
						end

						break
					end

					if exitTo == 1 then
						break
					end

					if exitTo == 2 then
						break
					end
				end

				if v50 then
					return v50.Value
				end
				return v50
			end

			local n17 = n16 + 434853905
			t324.Christmas.BossShelter = bossShelter

			t324.Christmas.NearestLoot = function(arg2)
				local state = 1
				local v46, v47, christmas5, lootSkip, huge, v48, v49, v50, v51, v52, v53, attribute, flag7, attribute2, flag8, v54
				local v55, v56, flag9, str3, magnitude, n18

				while true do
					if state == 1 then
						v46 = arg2
						v47 = t324.Christmas.Arena.center()
						christmas5 = t324.Christmas
						lootSkip = t324.Christmas.LootSkip
						if lootSkip then
							state = 2
							continue
						end
						lootSkip = {}
						state = 2
					elseif state == 2 then
						christmas5.LootSkip = lootSkip
						local v57, v58, v59 = ipairs({ "HolidayRewardSpill", "HalloweenCandySpill" })
						huge = math.huge
						v48 = nil
						v49 = nil
						v50 = __geniter(v57, v58, v59)
						local t178_62_d1_1 = table.pack(v50())

						if not t178_62_d1_1[1] then
							return v48, v49
						end

						v51 = t178_62_d1_1[3]
						state = 3
					elseif state == 3 then
						local v57, v58, v59 = ipairs(game:GetService("CollectionService"):GetTagged(v51))
						v52 = __geniter(v57, v58, v59)
						state = 4
					elseif state == 4 then
						local t22_87_d1_1 = table.pack(v52())

						if t22_87_d1_1[1] then
							v53 = t22_87_d1_1[3]
							state = 5
						else
							state = 17
						end
					elseif state == 5 then
						attribute = v53:GetAttribute("SpillOwner")
						local attribute3 = v53:GetAttribute("SpillStarted")
						flag7 = type(attribute3) ~= "number"
						if flag7 then
							state = 6
							continue
						end
						flag7 = workspace:GetServerTimeNow() - attribute3 < 90
						state = 6
					elseif state == 6 then
						attribute2 = v53:GetAttribute("SpillSprite")
						if attribute2 then
							state = 7
							continue
						end
						attribute2 = "Candy"
						state = 7
					elseif state == 7 then
						flag8 = attribute2 ~= "Candy"

						if v47 then
							if not flag7 then
								state = 8
								continue
							end
							flag7 = attribute == nil
							if flag7 then
								state = 8
								continue
							end

							if attribute == plr.UserId then
								state = 9
							else
								state = 4
							end
						else
							flag7 = v47
							state = 8
						end
					elseif state == 8 then
						if flag7 then
							state = 9
						else
							state = 4
						end
					elseif state == 9 then
						local v57, v58, v59 = pairs(v53:GetAttributes())
						v54 = __geniter(v57, v58, v59)
						state = 10
					elseif state == 10 then
						local t92_145_d1_1 = table.pack(v54())

						if t92_145_d1_1[1] then
							v55 = t92_145_d1_1[2]
							v56 = t92_145_d1_1[3]
							state = 11
						else
							state = 16
						end
					elseif state == 11 then
						flag9 = typeof(v56) == "Vector3"
						if not flag9 then
							state = 12
							continue
						end
						flag9 = v55:sub(1, 6) == "Candy_"
						if flag9 then
							state = 12
							continue
						end

						if v55:sub(1, 6) == "Chest_" then
							state = 13
						else
							state = 10
						end
					elseif state == 12 then
						if flag9 then
							state = 13
						else
							state = 10
						end
					elseif state == 13 then
						str3 = v53:GetDebugId() .. v55
						magnitude = (v56 - v46.Position).Magnitude

						if flag8 then
							state = 14
						else
							if v55:sub(1, 6) == "Chest_" then
								state = 14
								continue
							end
							n18 = 0
							state = 15
						end
					elseif state == 14 then
						n18 = 10000
						state = 15
					elseif state == 15 then
						local n19 = magnitude - n18
						if not (n19 < huge) then
							state = 10
							continue
						end

						if t324.Christmas.LootSkip[str3] then
							state = 10
							continue
						end

						if not t324.Christmas.Arena.inside(v56, v47) then
							state = 10
							continue
						end
						huge = n19
						v48 = str3
						v49 = v56
						local v57 = table.pack(v54())

						if v57[1] then
							v55 = v57[2]
							v56 = v57[3]
							state = 11
						else
							state = 16
						end
					elseif state == 16 then
						local t98_147_d1_1 = table.pack(v52())

						if t98_147_d1_1[1] then
							v53 = t98_147_d1_1[3]
							state = 5
						else
							state = 17
						end
					elseif state == 17 then
						local v57 = table.pack(v50())

						if not v57[1] then
							return v48, v49
						end

						v51 = v57[3]
						state = 3
					end
				end
			end

			t324.Christmas.ExitArena = function(arg2, arg3)
				local state = 1
				local v46, v47, n18, n19, now, n20, v48, v49, n21, christmas5, lootNear, max, lastLoot, n22, bossSeenAt, v50
				local v51, name, name2

				while true do
					if state == 1 then
						v46 = arg2
						v47 = arg3

						t324.Christmas.SetBusy(true, false)
						now = tick()
						if not workspace.Enemies:FindFirstChild(t324.Christmas.Arena.BOSS) then
							state = 2
							continue
						end
						t324.Christmas.BossSeenAt = now
						state = 2
					elseif state == 2 then
						if not t324.Christmas.LootStart then
							state = 3
							continue
						end

						if now - t324.Christmas.LootStart > 90 then
							state = 3
							continue
						end

						state = 4
					elseif state == 3 then
						t324.Christmas.LootStart = now
						t324.Christmas.LootSkip = {}
						t324.Christmas.LootKey = nil

						state = 4
					elseif state == 4 then
						v48 = nil
						v49 = nil
						if not (now - t324.Christmas.LootStart < 40) then
							state = 5
							continue
						end
						v48, v49 = t324.Christmas.NearestLoot(v47)
						state = 5
					elseif state == 5 then
						if v48 then
							t324.Christmas.LastLoot = now
							local lootKey = t324.Christmas.LootKey

							if lootKey ~= v48 then
								t324.Christmas.LootKey = v48
								t324.Christmas.LootNear = nil
								state = 16
							else
								if not (((v49 - v47.Position) * Vector3.new(1, 0, 1)).Magnitude < 7) then
									state = 15
									continue
								end
								christmas5 = t324.Christmas
								lootNear = t324.Christmas.LootNear
								if lootNear then
									state = 14
									continue
								end
								lootNear = now
								state = 14
							end
						else
							max = math.max
							lastLoot = t324.Christmas.LastLoot
							if lastLoot then
								state = 6
								continue
							end
							lastLoot = 0
							state = 6
						end
					elseif state == 6 then
						n22 = lastLoot + 2
						bossSeenAt = t324.Christmas.BossSeenAt
						if bossSeenAt then
							state = 7
							continue
						end
						bossSeenAt = 0
						state = 7
					elseif state == 7 then
						if not (now < max(n22, bossSeenAt + 6)) then
							state = 8
							continue
						end

						if not (now - t324.Christmas.LootStart < 40) then
							state = 8
							continue
						end
						t324.Christmas.Status("Loot")
						return
					elseif state == 8 then
						t324.Christmas.Status("ExitBoss")
						local exitPortal = v46:FindFirstChild("ExitPortal")

						if exitPortal then
							local core = exitPortal:FindFirstChild("Core")
							if not core then
								state = 9
								continue
							end
							_tp(CFrame.new(core.Position))
							return
						else
							state = 9
						end
					elseif state == 9 then
						if v46:GetAttribute(t324.Christmas.Arena.ATTRIBUTES.Portal) ~= true then
							state = 13
							continue
						end
						local v52, v53, v54 = ipairs(v46:GetDescendants())
						v50 = __geniter(v52, v53, v54)
						state = 10
					elseif state == 10 then
						local t361_279_d1_1 = table.pack(v50())

						if t361_279_d1_1[1] then
							v51 = t361_279_d1_1[3]
							name = v51.Name

							if v51.Parent then
								name2 = v51.Parent.Name
								if name2 then
									state = 11
									continue
								end
							end

							name2 = ""
							state = 11
						else
							state = 12
						end
					elseif state == 11 then
						local str3 = (name .. " " .. name2):lower()
						if not v51:IsA("BasePart") then
							state = 10
							continue
						end

						if not v51.CanTouch then
							state = 10
							continue
						end

						if not v51:FindFirstChildOfClass("TouchTransmitter") then
							state = 10
							continue
						end

						if str3:find("exit", 1, true) then
							_tp(v51.CFrame)
							state = 12
						else
							local v52, cFrame

							if str3:find("return", 1, true) then
								v52 = _tp
								cFrame = v51.CFrame
							else
								if not str3:find("portal", 1, true) then
									state = 10
									continue
								end
								v52 = _tp
								cFrame = v51.CFrame
							end

							v52(cFrame)
							state = 12
						end
					elseif state == 12 then
						state = 13
					elseif state == 13 then
						return
					elseif state == 14 then
						christmas5.LootNear = lootNear
						if not (now - t324.Christmas.LootNear > 4) then
							state = 15
							continue
						end
						local lootSkip = t324.Christmas.LootSkip

						lootSkip[v48] = true

						state = 15
					elseif state == 15 then
						state = 16
					elseif state == 16 then
						t324.Christmas.Status("Loot")
						_tp(CFrame.new(v49 + Vector3.new(0, 2, 0)))
						return
					end
				end
			end

			t324.Christmas.EnterEvent = function(arg2)
				if arg2 then
					t324.Christmas.EventTravel = false
					return false
				end
				local now = tick()
				local eventTravelAt = t324.Christmas.EventTravelAt
				local n18, playerGui, setBusy2

				if eventTravelAt then
					n18 = now - eventTravelAt

					if t324.Christmas.EventTravel ~= "Waiting" then
						t324.Christmas.SetBusy(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					elseif not (n18 >= 4) then
						setBusy2 = t324.Christmas.SetBusy
						setBusy2(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					elseif not (n18 < 60) then
						setBusy2 = t324.Christmas.SetBusy
						setBusy2(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					else
						local presentPad = workspace:FindFirstChild("PresentPad")

						if presentPad then
							if presentPad:IsA("BasePart") then
								t324.Christmas.SetBusy(true, false)
								t324.Christmas.Status("Area")
								_tp(CFrame.new(presentPad.Position + Vector3.new(0, 5, 0)))
								return true
							end

							setBusy2 = t324.Christmas.SetBusy
							setBusy2(true, true)
							t324.Christmas.Status("Area")
							playerGui = plr.PlayerGui
						else
							setBusy2 = t324.Christmas.SetBusy
							setBusy2(true, true)
							t324.Christmas.Status("Area")
							playerGui = plr.PlayerGui
						end
					end
				else
					n18 = now - 0

					if t324.Christmas.EventTravel ~= "Waiting" then
						setBusy2 = t324.Christmas.SetBusy
						setBusy2(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					elseif not (n18 >= 4) then
						setBusy2 = t324.Christmas.SetBusy
						setBusy2(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					elseif not (n18 < 60) then
						setBusy2 = t324.Christmas.SetBusy
						setBusy2(true, true)
						t324.Christmas.Status("Area")
						playerGui = plr.PlayerGui
					else
						local presentPad = workspace:FindFirstChild("PresentPad")

						if presentPad then
							if presentPad:IsA("BasePart") then
								t324.Christmas.SetBusy(true, false)
								t324.Christmas.Status("Area")
								_tp(CFrame.new(presentPad.Position + Vector3.new(0, 5, 0)))
								return true
							end

							setBusy2 = t324.Christmas.SetBusy
							setBusy2(true, true)
							t324.Christmas.Status("Area")
							playerGui = plr.PlayerGui
						else
							t324.Christmas.SetBusy(true, true)
							t324.Christmas.Status("Area")
							playerGui = plr.PlayerGui
						end
					end
				end

				local hudRoot = playerGui:FindFirstChild("HUDRoot")

				if hudRoot then
					local eventChristmasEvent = hudRoot:FindFirstChild("Event_Christmas Event", true)

					if t324.Christmas.EventTravel ~= "Waiting" then
						if eventChristmasEvent then
							t324.Christmas.EventTravel = "Waiting"
							t324.Christmas.EventTravelAt = tick()
							pcall(firesignal, eventChristmasEvent.Activated)
							return true
						end
					elseif n18 >= 60 then
						if eventChristmasEvent then
							t324.Christmas.EventTravel = "Waiting"
							t324.Christmas.EventTravelAt = tick()
							pcall(firesignal, eventChristmasEvent.Activated)
							return true
						end
					end
				else
					if t324.Christmas.EventTravel == "Waiting" and not (n18 >= 60) then
						return true
					end

					return true
				end

				return true
			end

			local v46 = setmetatable
			local tbl6 = {}
			local v47 = bit32.bor(v37, n17)
			tbl6.__mode = "k"
			t324.v190 = v46({}, tbl6)
			t324.v191 = 0

			t324.fn36 = function(arg2, arg3)
				local state = 1
				local v48, now, v49, v50, v51, v52, isTool

				while true do
					if state == 1 then
						local v53 = arg2
						v48 = arg3
						now = os.clock()
						local v54 = ipairs
						local tbl7 = {}
						local backpack = plr:FindFirstChild("Backpack")
						tbl7[1] = v53
						tbl7[2] = backpack
						local v55, v56, v57 = v54(tbl7)
						v49 = __geniter(v55, v56, v57)
						local v58 = table.pack(v49())

						if not v58[1] then
							return
						end

						v50 = v58[3]
						state = 2
					elseif state == 2 then
						local v53, v54, v55 = ipairs(v50:GetChildren())
						v51 = __geniter(v53, v54, v55)
						state = 3
					elseif state == 3 then
						local v53 = table.pack(v51())

						if v53[1] then
							v52 = v53[3]
							isTool = v52:IsA("Tool")
							if not isTool then
								state = 4
								continue
							end
							isTool = v52.Name:find("Holiday Gift", 1, true)
							if isTool then
								state = 4
								continue
							end
							isTool = v52.Name:lower():find("gift", 1, true)
							if not isTool then
								state = 4
								continue
							end

							if v52:FindFirstChild("ConsumeEvent", true) then
								state = 5
							else
								state = 3
							end
						else
							local v54 = table.pack(v49())

							if not v54[1] then
								return
							end

							v50 = v54[3]
							state = 2
						end
					elseif state == 4 then
						if isTool then
							state = 5
						else
							state = 3
						end
					elseif state == 5 then
						if not v48 then
							return v52
						end
						local v53 = t324.v190[v52]

						if v53 and not (v53 <= now) then
							state = 3
							continue
						end

						if v52:FindFirstChild("Ignored") then
							state = 3
						else
							return v52
						end
					end
				end
			end

			t324.Christmas.ProcessHolidayGifts = function(arg2)
				local v48 = arg2

				if not _G.AutoChristmasStoreGifts and not _G.AutoChristmasOpenGifts then
					return false
				end

				local parent = v48.Parent

				local humanoid = parent:FindFirstChildOfClass("Humanoid")

				if humanoid then
					local v49 = nil
					local n21, v50, consumeEvent, n22, n23

					if _G.AutoChristmasStoreGifts then
						local v51 = t324.fn36(parent, true)

						if v51 then
							if not t324.Christmas.Claim(2) then
								return true
							end
							t324.Christmas.SetBusy(true, false)

							if v51.Parent ~= parent then
								n21 = 16
								v49 = v51
								if n21 == 16 then
									humanoid:EquipTool(v49)
									return true
								end

								if n21 == 17 then
									return true
								end
							else
								t324.v190[v51] = os.clock() + 5
								replicated.Remotes.CommF_:InvokeServer("StoreHolidayGift")
								n21 = 17
								v49 = nil
								if n21 == 16 then
									humanoid:EquipTool(v49)
									return true
								end

								if n21 == 17 then
									return true
								end
							end
						elseif _G.AutoChristmasOpenGifts then
							if t324.v191 <= os.clock() then
								v50 = t324.fn36(parent, false)

								if not v50 then
									return false
								end

								local v52 = v50
								local findFirstChild = v50.FindFirstChild
								local str3 = "ConsumeEvent"
								local flag7 = true
								consumeEvent = findFirstChild(v52, str3, flag7)

								if consumeEvent then
									if consumeEvent:IsA("RemoteFunction") then
										if not t324.Christmas.Claim(2) then
											return true
										end
										local v53 = t324
										local setBusy2 = v53.Christmas.SetBusy
										setBusy2(true, false)

										if v50.Parent ~= parent then
											humanoid:EquipTool(v50)
											return true
										end
										t324.v191 = os.clock() + 1
										consumeEvent:InvokeServer("Use")
										n23 = 17
									else
										n23 = 18
									end

									if n23 == 17 then
										return true
									end
								end
							end
						end
					elseif _G.AutoChristmasOpenGifts then
						if t324.v191 <= os.clock() then
							v50 = t324.fn36(parent, false)

							if not v50 then
								return false
							end

							consumeEvent = v50:FindFirstChild("ConsumeEvent", true)

							if not consumeEvent then
								return false
							end

							if consumeEvent:IsA("RemoteFunction") then
								if not t324.Christmas.Claim(2) then
									return true
								end
								t324.Christmas.SetBusy(true, false)

								if v50.Parent ~= parent then
									humanoid:EquipTool(v50)
									return true
								end
								t324.v191 = os.clock() + 1
								consumeEvent:InvokeServer("Use")
								n23 = 17
							else
								n23 = 18
							end

							if n23 == 17 then
								return true
							end
						end
					else
						n21 = 18
						if n21 == 16 then
							humanoid:EquipTool(v49)
							return true
						end

						if n21 == 17 then
							return true
						end
					end
				end

				return false
			end

			t324.Christmas.HourlyPresents = function(arg2)
				local state = 1
				local n18, v48, serverTimeNow, attribute, v49, v50, v51, n19, v52, hourlyAt, v53, presentPad, isBasePart, v54, christmas5, n20
				local hourlyAttempts, v55, children, huge, v56, v57, v58, box, proximityPrompt, v59

				while true do
					if state == 1 then
						v48 = arg2

						if not _G.AutoChristmasHourlyPresents then
							return false
						end
						serverTimeNow = workspace:GetServerTimeNow()
						attribute = workspace:GetAttribute("ChristmasPresentsAt")

						local attribute2 = workspace:GetAttribute("ChristmasPresentsDropped")
						local v60 = require
						local presentCountdown = t324.Christmas.Script.PresentCountdown

						v51 = v60(presentCountdown.Config)
						local tail = v51.TAIL
						n19 = require(replicated.EffectContainer.PresentEvent.Fall).SECONDS + 1.65 + 8.1 + 0.9 + tail
						if typeof(attribute2) ~= "number" then
							state = 2
							continue
						end

						if not (attribute2 <= serverTimeNow + 1) then
							state = 2
							continue
						end

						if not (serverTimeNow - attribute2 <= n19) then
							state = 2
							continue
						end
						t324.Christmas.HourlyAt = attribute2
						state = 4
					elseif state == 2 then
						local kind = typeof(attribute)

						if kind ~= "number" then
							state = 3
							continue
						end

						if not (attribute - serverTimeNow <= 120) then
							state = 3
							continue
						end

						if not (-n19 <= attribute - serverTimeNow) then
							state = 3
							continue
						end
						t324.Christmas.HourlyAt = attribute
						state = 3
					elseif state == 3 then
						state = 4
					elseif state == 4 then
						hourlyAt = t324.Christmas.HourlyAt

						if hourlyAt then
							state = 5
							continue
						end
						hourlyAt = attribute
						state = 5
					elseif state == 5 then
						if typeof(hourlyAt) ~= "number" then
							return false
						end

						if hourlyAt - serverTimeNow > 120 then
							return false
						end

						if serverTimeNow > hourlyAt + n19 and t324.Christmas.HourlyAt ~= hourlyAt then
							return false
						end

						presentPad = workspace:FindFirstChild("PresentPad")

						if presentPad then
							isBasePart = presentPad:IsA("BasePart")
							if not isBasePart then
								state = 6
								continue
							end
							isBasePart = (v48.Position - presentPad.Position).Magnitude <= v51.REACH.Enter
							state = 6
						else
							isBasePart = presentPad
							state = 6
						end
					elseif state == 6 then
						if isBasePart then
							state = 7
							continue
						end

						if not (hourlyAt + n19 < serverTimeNow) then
							state = 7
							continue
						end
						t324.Christmas.HourlyAt = nil
						if _G.AutoChristmasDeliveries then
							return false
						end
						t324.Christmas.EventTravel = false
						return false
					elseif state == 7 then
						if not t324.Christmas.Claim(2) then
							return true
						end

						if t324.Christmas.EnterEvent(isBasePart) then
							return true
						end
						christmas5 = t324.Christmas
						local christmas6 = t324.Christmas

						hourlyAttempts = christmas6.HourlyAttempts
						if hourlyAttempts then
							state = 8
							continue
						end
						hourlyAttempts = setmetatable({}, { __mode = "k" })
						state = 8
					elseif state == 8 then
						christmas5.HourlyAttempts = hourlyAttempts
						local worldOrigin = workspace:FindFirstChild("_WorldOrigin")

						if worldOrigin then
							v55 = ipairs
							children = worldOrigin:GetChildren()
							if children then
								state = 9
								continue
							end
							children = {}
							state = 9
						else
							v55 = ipairs
							children = {}
							state = 9
						end
					elseif state == 9 then
						local v60, v61, v62 = v55(children)
						huge = math.huge
						v56 = nil
						v57 = __geniter(v60, v61, v62)
						state = 10
					elseif state == 10 then
						local t257_308_d1_1 = table.pack(v57())

						if t257_308_d1_1[1] then
							v58 = t257_308_d1_1[3]
							state = 11
						else
							state = 14
						end
					elseif state == 11 then
						box = v58:FindFirstChild("Box")
						if box then
							state = 12
							continue
						end
						box = v58:FindFirstChild("Root")

						if box then
							state = 12
						else
							state = 10
						end
					elseif state == 12 then
						if not box:IsA("BasePart") then
							state = 10
							continue
						end

						if
							t324.Christmas.HourlyAttempts[box]
							and not (serverTimeNow < t324.Christmas.HourlyAttempts[box])
						then
							state = 10
							continue
						end

						local v60 = presentPad.CFrame:PointToObjectSpace(box.Position)
						local proximityPrompt2 = box:FindFirstChildOfClass("ProximityPrompt")
						local n21 = presentPad.Size.X / 2
						if not (math.abs(v60.X) <= n21) then
							state = 10
							continue
						end

						if not (math.abs(v60.Z) <= presentPad.Size.Z / 2) then
							state = 10
							continue
						end

						if box.CanTouch then
							if box:FindFirstChildOfClass("TouchTransmitter") then
								state = 13
								continue
							end

							if not proximityPrompt2 then
								state = 10
								continue
							end

							if proximityPrompt2.Enabled then
								state = 13
							else
								state = 10
							end
						else
							if not proximityPrompt2 then
								state = 10
								continue
							end

							if proximityPrompt2.Enabled then
								state = 13
							else
								state = 10
							end
						end
					elseif state == 13 then
						local magnitude = (v48.Position - box.Position).Magnitude
						if not (magnitude < huge) then
							state = 10
							continue
						end
						huge = magnitude
						v56 = box
						local t409_464_d1_1 = table.pack(v57())

						if t409_464_d1_1[1] then
							v58 = t409_464_d1_1[3]
							state = 11
						else
							state = 14
						end
					elseif state == 14 then
						if v56 then
							t324.Christmas.SetBusy(true, false)
							local status = t324.Christmas.Status
							local parent = v56.Parent

							if not hourlyAttempts then
								error("devirt: corrupt/encrypted register index 24194 (at 170:463)")
							end

							status("HourlyCollect", parent.Name)
							proximityPrompt = v56:FindFirstChildOfClass("ProximityPrompt")

							if proximityPrompt then
								if proximityPrompt.Enabled then
									local maxActivationDistance = proximityPrompt.MaxActivationDistance

									if maxActivationDistance then
										if not (huge <= maxActivationDistance) then
											state = 16
											continue
										end
									elseif not (huge <= 6) then
										state = 16
										continue
									end
								elseif not (huge <= 6) then
									state = 16
									continue
								end
							elseif not (huge <= 6) then
								state = 16
								continue
							end

							if t324.Christmas.HourlyAttempts[v56] then
								if not proximityPrompt then
									state = 17
									continue
								end
								state = 18
							else
								local hourlyAttempts2 = t324.Christmas.HourlyAttempts
								local max = math.max
								local n21

								if proximityPrompt then
									if proximityPrompt.Enabled then
										local holdDuration = proximityPrompt.HoldDuration

										n21 = max(5, holdDuration + 2)
									else
										n21 = 5
									end
								else
									n21 = 5
								end

								hourlyAttempts2[v56] = serverTimeNow + n21

								if proximityPrompt then
									state = 18
								else
									state = 17
								end
							end
						elseif not (hourlyAt + n19 < serverTimeNow) then
							t324.Christmas.SetBusy(true, false)
							t324.Christmas.Status("HourlyWait", math.max(0, math.ceil(hourlyAt - serverTimeNow)))
							local position = presentPad.Position
							local vector_2 = Vector3.new
							local size = v48.Size

							local n21 = position
								+ vector_2(0, size.Y / 2 + plr.Character:FindFirstChildOfClass("Humanoid").HipHeight, 0)
							local flag7 = (v48.Position - n21).Magnitude > 4

							if huge ~= huge then
								vector_2[v56] = serverTimeNow + 5
								_tp(v56.CFrame)
								return true
							end

							if not flag7 then
								state = 15
								continue
							end
							_tp(CFrame.new(n21))
							state = 15
						else
							t324.Christmas.HourlyAt = nil

							return false
						end
					elseif state == 15 then
						return true
					elseif state == 16 then
						if not proximityPrompt then
							state = 17
							continue
						end
						state = 18
					elseif state == 17 then
						_tp(v56.CFrame)
						return true
					elseif state == 18 then
						if proximityPrompt.Enabled then
							if not (huge <= proximityPrompt.MaxActivationDistance) then
								_tp(v56.CFrame)
							else
								fireproximityprompt(proximityPrompt)
							end
						else
							_tp(v56.CFrame)
						end

						return true
					end
				end
			end

			t324.Christmas.RandomWinter = function(arg2)
				local v48 = arg2
				local serverTimeNow = workspace:GetServerTimeNow()

				if not _G.AutoChristmasWinterRandom then
					return false
				end

				if serverTimeNow < t1113.Gacha.NextAt("Winter26Gacha") then
					return false
				end

				local Candy = GetM("Candy")
				local flag7 = Candy >= 250
				local magnitude, roll, fn16, n19, fn17, v49, v50, n20

				if Candy then
					if flag7 then
						local v51 = GetNpcCFrame("Blox Fruit Gacha")

						if v51 then
							if not t324.Christmas.Claim(1.5) then
								return true
							end

							t324.Christmas.SetBusy(true, false)
							magnitude = (v48.Position - v51.Position).Magnitude

							if not (magnitude > 8) then
								t324.Christmas.Status("RandomCheck")
								roll = t1113.Gacha.Roll

								fn16 = function()
									local autoChristmasWinterRandom = _G.AutoChristmasWinterRandom

									return autoChristmasWinterRandom
								end

								fn17 = function()
									t324.Christmas.Status("RandomBuy")
								end

								roll("Winter26Gacha", fn16, fn17)
								v49 = t324

								if magnitude == Candy then
									error("devirt: corrupt/encrypted register index 24419 (at 79:77)")
								end

								v49.Christmas.SetBusy(false, false)
								return true
							end

							t324.Christmas.Status("RandomTravel")
							v50 = _tp
							n20 = v51 * CFrame.new(0, 0, 5)
							v50(n20)
							return true
						end
					end

					t1113.Gacha.Retry.Winter26Gacha = serverTimeNow + 3
					return false
				else
					if not t324.Christmas.Claim(1.5) then
						return true
					end
					t324.Christmas.SetBusy(true, false)
					magnitude = (v48.Position - flag7.Position).Magnitude

					if not (magnitude > 8) then
						t324.Christmas.Status("RandomCheck")
						roll = t1113.Gacha.Roll

						fn16 = function()
							local autoChristmasWinterRandom = _G.AutoChristmasWinterRandom

							return autoChristmasWinterRandom
						end

						fn17 = function()
							t324.Christmas.Status("RandomBuy")
						end

						roll("Winter26Gacha", fn16, fn17)
						v49 = t324

						if magnitude == Candy then
							error("devirt: corrupt/encrypted register index 24419 (at 79:77)")
						end

						v49.Christmas.SetBusy(false, false)
						return true
					end

					t324.Christmas.Status("RandomTravel")
					v50 = _tp
					n20 = flag7 * CFrame.new(0, 0, 5)
				end

				v50(n20)
				return true
			end

			t324.Christmas.EnterKrampus = function(arg2)
				if workspace:GetAttribute(t324.Christmas.Gate.ATTRIBUTES.Fight) ~= t324.Christmas.Gate.FIGHTS.Open then
					t324.Christmas.BossFighting = nil
					return false
				end

				if t324.Christmas.BossFell() then
					return false
				end
				local cooldown

				if t324.Christmas.BossResume() then
					if not t324.Christmas.Claim(0) then
						return true
					end
					t324.Christmas.SetBusy(true, false)
					t324.Christmas.Status("BossEntry")
					local v48 = workspace.Map:FindFirstChild(t324.Christmas.Gate.ISLAND)

					if v48 then
						local v49 = t324.Christmas.Gate.frame(v48)

						if not (t324.Christmas.Gate.RADIUS < (arg2.Position - v49.Position).Magnitude) then
							if not (tick() >= (t324.Christmas.NextGate or 0)) then
								return true
							end

							cooldown = t324.Christmas.Gate.COOLDOWN
							t324.Christmas.NextGate = tick() + cooldown
							replicated.Remotes[t324.Christmas.Gate.REMOTE]:FireServer(
								t324.Christmas.Gate.COMMANDS.Enter
							)
							local christmas5 = t324.Christmas
							local v50 = tick
							christmas5.TransferUntil = v50() + 3
							return true
						end

						_tp(v49)
						return true
					end
				else
					if not _G.AutoChristmasKrampus then
						return false
					end

					if not t324.Christmas.Claim(5) then
						return true
					end
					t324.Christmas.SetBusy(true, false)
					t324.Christmas.Status("BossEntry")
					local v48 = workspace.Map:FindFirstChild(t324.Christmas.Gate.ISLAND)

					if v48 then
						local v49 = t324.Christmas.Gate.frame(v48)

						if not (t324.Christmas.Gate.RADIUS < (arg2.Position - v49.Position).Magnitude) then
							local now = tick()
							local nextGate = t324.Christmas.NextGate

							if nextGate then
								if not (now >= nextGate) then
									return true
								end

								local cooldown2 = t324.Christmas.Gate.COOLDOWN
								t324.Christmas.NextGate = tick() + cooldown2
								replicated.Remotes[t324.Christmas.Gate.REMOTE]:FireServer(
									t324.Christmas.Gate.COMMANDS.Enter
								)
								t324.Christmas.TransferUntil = tick() + 3
								return true
							end

							cooldown = t324.Christmas.Gate.COOLDOWN
							t324.Christmas.NextGate = tick() + cooldown
							replicated.Remotes[t324.Christmas.Gate.REMOTE]:FireServer(
								t324.Christmas.Gate.COMMANDS.Enter
							)
							t324.Christmas.TransferUntil = tick() + 3
							return true
						end

						_tp(v49)
						return true
					end
				end

				if World3 then
					_tp(t324.Christmas.Gate.AT)
					return true
				end
				t324.Christmas.Status("Area", t324.Christmas.Gate.ISLAND)
				return true
			end

			t324.Christmas.SummonKrampus = function(arg2)
				local v48 = arg2

				if not _G.AutoChristmasSummon then
					return false
				end

				local TreeElfConfig = require(t324.Christmas.Script.TreeElfConfig)

				local v52 = replicated.Remotes[TreeElfConfig.REMOTE]

				if tick() >= (t324.Christmas.NextSummon or 0) then
					t324.Christmas.NextSummon = tick() + 5
					t324.Christmas.SummonStatus = v52:InvokeServer(TreeElfConfig.COMMANDS.Status)
				end

				local summonStatus = t324.Christmas.SummonStatus
				if type(summonStatus) ~= "table" then
					return false
				end

				if not summonStatus.Open then
					return false
				end

				if type(summonStatus.Items) ~= "table" then
					return false
				end

				if next(summonStatus.Items) == nil then
					return false
				end

				if TreeElfConfig.RESULTS[summonStatus.Fight or ""] then
					return false
				end
				for _, v57 in pairs(summonStatus.Items) do
					local n20 = tonumber(v57.Have) or 0
					local num = tonumber(v57.Need)

					if num then
						if not (n20 < num) then
							continue
						end
						return false
					end

					if not (n20 < math.huge) then
						continue
					end
					return false
				end

				if not t324.Christmas.Claim(5) then
					return true
				end

				local v57 = t324.t21.Handlers.FindHiddenNpc(TreeElfConfig.NPC)
				local pivot

				if v57 then
					pivot = v57:GetPivot()
				else
					pivot = World3

					if pivot then
						pivot = TreeElfConfig.AT
					end
				end

				local str3

				if getgenv().Flags.InterfaceLanguage ~= "English" then
					str3 = "Đang triệu hồi Krampus"
				else
					str3 = "Summoning Krampus"
				end

				t324.Christmas.SetBusy(true, false)
				t324.Christmas.Status(str3)

				if pivot then
					if not (TreeElfConfig.REACH < (v48.Position - pivot.Position).Magnitude) then
						t324.Christmas.SummonStatus = nil
						t324.Christmas.Status(str3, v52:InvokeServer(TreeElfConfig.COMMANDS.Summon))
						return true
					end

					_tp(pivot * CFrame.new(0, 0, 5))
					return true
				end

				t324.Christmas.EnterEvent(false)
				return true
			end

			local christmas5 = t324.Christmas

			local function tick_()
				local state = 1
				local n18, n19, n20, v49, character, v50, v51, v52, n21, busy, n22, status, str3, n23, flag7, n24
				local trace2, str4, n25, input, action, n26, v53, v54, trace3, kind, flag8, n27, flag9, flag10, flag11, flag12
				local input2, n28, v55, v56, flag13, v57, v58, n29, flag14, flag15, enterEvent, santa, n30, v59, n31, v60
				local mouth, n32, n33, str5, status2, n34, v61, input3, setBusy2, v62, n35, v63, v64, v65, v66, flag16
				local parts, v67, vector_2, n36, v68, v69, v70, n37, vector_3, filterDescendantsInstances, v71, v72, v73, parts2, v74, v75
				local insert, model, raycastParams, n38, n39, hit, n40, vector_4, v76, magnitude, n41, n42, input4, action2, house, status3

				while true do
					if state <= 49 then
						if state <= 24 then
							if state == 1 then
								if not t324.Christmas.Enabled() then
									state = 98
									continue
								end

								if Dungeons then
									state = 98
								elseif getgenv().IsScriptLoading then
									return
								else
									v49 = fn6()
									character = plr.Character
									if not character then
										state = 2
										continue
									end
									character = plr.Character:FindFirstChildOfClass("Humanoid")
									state = 2
								end
							elseif state == 2 then
								if v49 and character and not (character.Health <= 0) then
									if t324.Christmas.Bind() then
										if t324.Christmas.Character ~= plr.Character then
											t324.Christmas.Character = plr.Character
											t324.Christmas.RoomActive = false
											t324.Christmas.Room = nil
											t324.Christmas.Input = nil
											t324.Christmas.Finish = nil

											t324.Christmas.TransferUntil = 0
											table.clear(t324.Christmas.Rings)
											table.clear(t324.Christmas.Models)
										end

										v50 = t324.Christmas.RoomAt(v49)
										v51 = t324.Christmas.Arena.map()
										local v77 = t324.Christmas.Arena.center()

										if v77 then
											v52 = t324.Christmas.Arena.inside(v49.Position, v77)
										else
											v52 = v77
										end

										n21 = 0
										busy = nil
										if not v49.Anchored then
											state = 3
											continue
										end
										busy = t324.Christmas.Busy

										if busy then
											n21 = 30
											state = 3
											continue
										elseif v52 then
											n21 = 30
											busy = v52
											state = 3
											continue
										elseif v50 then
											n21 = 30
											busy = v50
											state = 3
											continue
										else
											busy = t324.Christmas.RoomActive
											if not busy then
												state = 3
												continue
											end
											n21 = 30
											state = 3
											continue
										end
									else
										t324.Christmas.SetBusy(false, false)
										t324.Christmas.Status("Loading")
										n22 = 323
										status = nil
										str3 = nil
										state = 97
										continue
									end
								end

								t324.Christmas.SetBusy(false, false)
								t324.Christmas.Status("Character")
								n22 = 323
								status = nil
								str3 = nil
								state = 97
							elseif state == 3 then
								flag7 = nil
								if n21 ~= 0 then
									state = 7
									continue
								end
								local now = tick()
								local transferUntil = t324.Christmas.TransferUntil

								if transferUntil then
									busy = now < transferUntil
								else
									busy = now < 0
								end

								flag7 = nil
								if busy then
									state = 7
									continue
								end

								if v50 then
									state = 4
									continue
								end

								if t324.Christmas.RoomActive then
									state = 4
								else
									state = 6
								end
							elseif state == 4 then
								local v77 = t324.Christmas.Scene.free()
								local flag17 = not v77
								if v77 then
									state = 5
									continue
								end
								n21 = 30
								busy = flag17
								state = 5
							elseif state == 5 then
								state = 6
							elseif state == 6 then
								flag7 = nil
								if n21 ~= 0 then
									state = 7
									continue
								end
								flag7 = plr:GetAttribute("ChristmasTreeFilm") == true
								n21 = 31
								state = 8
							elseif state == 7 then
								if n21 ~= 0 then
									state = 8
									continue
								end

								if busy then
									state = 10
								else
									state = 9
								end
							elseif state == 8 then
								if n21 ~= 30 then
									busy = flag7

									if busy then
										state = 10
									else
										state = 9
									end
								elseif busy then
									state = 10
								else
									state = 9
								end
							elseif state == 9 then
								if v50 then
									state = 10
									continue
								end

								if v52 then
									state = 10
									continue
								end

								if t324.Christmas.RoomActive then
									state = 10
								else
									state = 11
								end
							elseif state == 10 then
								t324.Christmas.Claim(0)
								state = 11
							elseif state == 11 then
								if t324.Christmas.RoomActive then
									state = 12
									continue
								end

								if v50 then
									state = 12
								else
									state = 14
								end
							elseif state == 12 then
								trace2 = t324.Christmas.Trace
								str4 = tostring(t324.Christmas.House) .. "/Tick"

								input = t324.Christmas.Input
								action = t324.Christmas.Action
								if not input then
									state = 13
									continue
								end
								input = t324.Christmas.Input.Kind
								state = 13
							elseif state == 13 then
								local gameMotion = t324.Christmas.GameMotion
								trace2(
									str4,
									"Action=",
									action,
									"Input=",
									input,
									"Room=",
									v50,
									"Film=",
									busy,
									"Root=",
									v49.Position,
									"Anchored=",
									v49.Anchored,
									"Sit=",
									character.Sit,
									"Seat=",
									character.SeatPart,
									"Camera=",
									workspace.CurrentCamera.CameraType,
									"Finish=",
									t324.Christmas.Finish,
									"Ring=",
									next(t324.Christmas.Rings),
									"GameMotion=",
									gameMotion
								)

								state = 14
							elseif state == 14 then
								n22 = 0

								if t324.Christmas.House ~= "RichMan" then
									state = 27
								else
									local now = tick()

									if t324.Christmas.TraceAt then
										local richManNative = t324.Christmas.TraceAt["RichMan/Native"]

										if richManNative then
											if now >= richManNative then
												state = 15
												continue
											end
											state = 26
										else
											state = 15
										end
									else
										state = 15
									end
								end
							elseif state == 15 then
								local v77 = pcall

								local function fn16()
									local flag17 = type(getupvalues) == "function"

									if flag17 then
										local v79 = table.pack(
											getupvalues(require(t324.Christmas.Script.HouseFx.RichMan).Errand)
										)
										table.unpack(v79, 1, v79.n)

										for _, v80 in pairs(table.unpack(v79, 1, v79.n)) do
											if type(v80) ~= "table" then
												continue
											end

											if type(v80.current) ~= "function" then
												continue
											end
											return v80.current()
										end

										return
									end
								end

								v53, v54 = v77(fn16)
								trace3 = t324.Christmas.Trace
								kind = type(getupvalues)
								flag8 = type(v54) == "table"

								if not flag8 then
									state = 16
									continue
								end
								flag8 = v54.Mode
								state = 16
							elseif state == 16 then
								flag9 = type(v54) == "table"
								if not flag9 then
									state = 17
									continue
								end
								flag9 = v54.Alive
								state = 17
							elseif state == 17 then
								flag10 = type(v54) == "table"
								if not flag10 then
									state = 18
									continue
								end
								flag10 = v54.Job
								if not flag10 then
									state = 18
									continue
								end
								flag10 = v54.Job.Done
								state = 18
							elseif state == 18 then
								flag11 = not v53
								flag12 = type(v54) == "table"
								if not flag12 then
									state = 19
									continue
								end
								flag12 = v54.Job
								if not flag12 then
									state = 19
									continue
								end
								flag12 = v54.Job.Late
								state = 19
							elseif state == 19 then
								input2 = t324.Christmas.Input

								if input2 then
									input2 = t324.Christmas.Input.Kind
									if v53 then
										state = 20
										continue
									end
								elseif v53 then
									state = 20
									continue
								end

								flag11 = v54
								state = 20
							elseif state == 20 then
								trace3(
									"RichMan/Native",
									"ReadOK=",
									v53,
									"GetUpvalues=",
									kind,
									"Mode=",
									flag8,
									"Alive=",
									flag9,
									"JobDone=",
									flag10,
									"JobLate=",
									flag12,
									"Input=",
									input2,
									"Error=",
									flag11
								)
								if not v53 then
									state = 25
									continue
								end

								if type(v54) ~= "table" then
									state = 24
									continue
								end
								local input5 = t324.Christmas.Input

								if not input5 then
									state = 21
									continue
								end

								if t324.Christmas.Input.Kind ~= "RichManAwait" then
									state = 21
									continue
								end
								local confirmed = t324.Christmas.Input.Confirmed

								if not confirmed then
									state = 21
									continue
								end

								if v54.Mode ~= "Errand" then
									state = 21
									continue
								end

								if not v54.Job then
									state = 21
									continue
								end

								if v54.Job.Done then
									state = 21
									continue
								end
								t324.Christmas.Trace("RichMan/Confirmed", "Mode=", v54.Mode, "JobDone=", v54.Job.Done)
								t324.Christmas.Input = nil
								state = 22
							elseif state == 21 then
								if t324.Christmas.Input then
									state = 22
									continue
								end

								if t324.Christmas.Finish then
									state = 22
									continue
								end

								if t324.Christmas.Action == "Release" then
									state = 22
									continue
								end

								if v54.Mode ~= "Guard" then
									state = 22
									continue
								end

								if v54.Job then
									state = 22
									continue
								end
								local errands = v54.Errands
								if not errands then
									state = 22
									continue
								end

								if not (errands > 0) then
									state = 22
									continue
								end

								if v54.Talking then
									state = 22
									continue
								end

								if not v54.Props then
									state = 22
									continue
								end

								if not v54.Props.Ming then
									state = 22
									continue
								end
								t324.Christmas.Input = { Kind = "RichMan", Props = v54.Props }
								state = 22
							elseif state == 22 then
								local v77 = pcall

								local function fn16()
									local position = v49.Position
									local v79 = require(t324.Christmas.Script.HouseFx.RichMan.Stage).here(v54, position)
									local trace4 = t324.Christmas.Trace

									local v81 = require(t324.Christmas.Script.HouseFx.RichMan.Guard).goal(v79)
									local calm = v54.Calm
									local errands = v54.Errands
									local returned = v54.Returned
									local talking = v54.Talking
									local str6, str7, str8, str9, str10, str11

									if calm then
										calm = v54.Calm - os.clock()
										str6 = "RichMan/Goal"
										str7 = "LocalRoot="
										str8 = "GoalReached="
										str9 = "Errands="
										str10 = "Returned="
										str11 = "Talking="
									else
										str6 = "RichMan/Goal"
										str7 = "LocalRoot="
										str8 = "GoalReached="
										str9 = "Errands="
										str10 = "Returned="
										str11 = "Talking="
									end

									trace4(
										str6,
										str7,
										v79,
										str8,
										v81,
										str9,
										errands,
										str10,
										returned,
										str11,
										talking,
										"CalmRemaining=",
										calm
									)
									local trace5 = t324.Christmas.Trace
									local kind2 = v54.Job and v54.Job.Kind
									local job = v54.Job
									local butler, n44, flag17, v82, v83, props, plinth, str12, str13, str14, str15, str16, str17, str18, v84, v85

									if job then
										job = v54.Job.Count
										butler = v54.Butler

										local kind3 = typeof(v54.Butler)
										flag17 = kind3 == "Instance"

										if flag17 then
											flag17 = v54.Butler:IsA("PVInstance")

											if flag17 then
												v82 = v54

												flag17 = v82.Butler:GetPivot().Position
												props = v54.Props

												if props then
													props = v54.Props.Ming
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												else
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												end
											else
												props = v54.Props

												if props then
													props = v54.Props.Ming
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												else
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												end
											end
										else
											props = v54.Props

											if props then
												props = v54.Props.Ming
												plinth = v54.Props and v54.Props.Plinth
												str12 = "RichMan/Job"
												str13 = "Kind="
												str14 = "Count="
												str15 = "Butler="
												str16 = "ButlerPosition="
												str17 = "Ming="
												str18 = "Plinth="
												v84 = trace5
												v85 = flag17
											else
												plinth = v54.Props and v54.Props.Plinth
												str12 = "RichMan/Job"
												str13 = "Kind="
												str14 = "Count="
												str15 = "Butler="
												str16 = "ButlerPosition="
												str17 = "Ming="
												str18 = "Plinth="
												v84 = trace5
												v85 = flag17
											end
										end
									else
										butler = v54.Butler

										flag17 = typeof(v54.Butler) == "Instance"

										if flag17 then
											flag17 = v54.Butler:IsA("PVInstance")

											if flag17 then
												v82 = v54

												flag17 = v82.Butler:GetPivot().Position
												props = v54.Props

												if props then
													props = v54.Props.Ming
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												else
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												end
											else
												props = v54.Props

												if props then
													props = v54.Props.Ming
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												else
													plinth = v54.Props and v54.Props.Plinth
													str12 = "RichMan/Job"
													str13 = "Kind="
													str14 = "Count="
													str15 = "Butler="
													str16 = "ButlerPosition="
													str17 = "Ming="
													str18 = "Plinth="
													v84 = trace5
													v85 = flag17
												end
											end
										else
											props = v54.Props

											if props then
												props = v54.Props.Ming
												plinth = v54.Props and v54.Props.Plinth
												str12 = "RichMan/Job"
												str13 = "Kind="
												str14 = "Count="
												str15 = "Butler="
												str16 = "ButlerPosition="
												str17 = "Ming="
												str18 = "Plinth="
												v84 = trace5
												v85 = flag17
											else
												plinth = v54.Props and v54.Props.Plinth
												str12 = "RichMan/Job"
												str13 = "Kind="
												str14 = "Count="
												str15 = "Butler="
												str16 = "ButlerPosition="
												str17 = "Ming="
												str18 = "Plinth="
												v84 = trace5
												v85 = flag17
											end
										end
									end

									v84(
										str12,
										str13,
										kind2,
										str14,
										job,
										str15,
										butler,
										str16,
										v85,
										str17,
										props,
										str18,
										plinth
									)
								end

								local v79, v80 = v77(fn16)
								if v79 then
									state = 23
									continue
								end
								t324.Christmas.Trace("RichMan/InspectError", "Error=", v80)
								state = 23
							elseif state == 23 then
								state = 24
							elseif state == 24 then
								state = 25
							end
						elseif state == 25 then
							state = 26
						elseif state == 26 then
							state = 27
						elseif state == 27 then
							if not t324.Christmas.Input then
								state = 29
								continue
							end
							local v77 = t324

							flag13 = v77.Christmas.Input.Kind == "Chains"
							if flag13 then
								state = 28
								continue
							end
							flag13 = t324.Christmas.Input.Kind == "SnowballFight"
							state = 28
						elseif state == 28 then
							if not flag13 then
								state = 29
								continue
							end

							if not t324.Christmas.PlayInput() then
								state = 29
								continue
							end
							n22 = 323
							state = 29
						elseif state == 29 then
							status = nil
							str3 = nil
							if n22 ~= 0 then
								state = 96
								continue
							end

							if busy then
								t324.Christmas.SetBusy(true, true)
								if not Window.SkipHiddenDialogue then
									state = 95
									continue
								end

								if not Window.SkipHiddenDialogue(nil, true) then
									state = 95
									continue
								end

								t324.Christmas.Status("Dialogue")

								n22 = 323
								status = nil
								str3 = nil
								state = 96
							else
								if v50 then
									state = 60
									continue
								end

								if t324.Christmas.RoomActive then
									state = 60
									continue
								end

								if v52 then
									t324.Christmas.SetBusy(true, false)
									v57 = Enemies:FindFirstChild(t324.Christmas.Arena.BOSS)
									v58 = t324.Christmas.WantsBoss()
									if not v58 then
										state = 55
										continue
									end
									v58 = t324.Christmas.BossShelter(v51, v49)
									state = 55
								else
									if not t324.Christmas.BossResume() then
										state = 30
										continue
									end

									if not t324.Christmas.EnterKrampus(v49) then
										state = 30
										continue
									end
									n22 = 323
									state = 59
								end
							end
						elseif state == 30 then
							if t324.Christmas.RandomWinter(v49) then
								n22 = 323
								state = 54
							elseif t324.Christmas.ProcessHolidayGifts(v49) then
								n22 = 323
								state = 54
							elseif t324.Christmas.HourlyPresents(v49) then
								n22 = 323
								state = 54
							else
								flag14 = false
								if not _G.AutoChristmasDeliveries then
									state = 48
									continue
								end

								if not t324.Christmas.EventTravel then
									state = 32
									continue
								end

								if not t324.Christmas.Claim(4) then
									return
								end
								flag15 = t324.Christmas.Watch.nearest(v49.Position)
								enterEvent = t324.Christmas.EnterEvent
								if not flag15 then
									state = 31
									continue
								end
								flag15 = (v49.Position - flag15.Position).Magnitude <= 1000
								state = 31
							end
						elseif state == 31 then
							if not enterEvent(flag15) then
								state = 32
								continue
							end
							n22 = 323
							state = 32
						elseif state == 32 then
							flag14 = false
							if n22 ~= 0 then
								state = 48
								continue
							end
							local now = tick()
							local nextSanta = t324.Christmas.NextSanta
							if not nextSanta then
								state = 33
								continue
							end

							if not (nextSanta <= now) then
								state = 34
							else
								state = 33
							end
						elseif state == 33 then
							t324.Christmas.NextSanta = tick() + 10
							local v77 = replicated.Remotes:FindFirstChild(t324.Christmas.SantaConfig.REMOTE)
							if not v77 then
								state = 34
								continue
							end
							t324.Christmas.Santa = v77:InvokeServer(t324.Christmas.SantaConfig.COMMANDS.Status)

							state = 34
						elseif state == 34 then
							if type(t324.Christmas.Santa) ~= "table" then
								santa = nil
								state = 35
							else
								santa = t324.Christmas.Santa
								if santa then
									state = 35
									continue
								end
								santa = nil
								state = 35
							end
						elseif state == 35 then
							local num = tonumber(plr:GetAttribute(t324.Christmas.Travel.SPENT_ATTRIBUTE))

							if num then
								flag14 = num > workspace:GetServerTimeNow()
								if flag14 then
									state = 36
									continue
								end
							else
								flag14 = 0 > workspace:GetServerTimeNow()
								if flag14 then
									state = 36
									continue
								end
							end

							if santa then
								flag14 = santa.Left == 0
								state = 36
							else
								flag14 = santa
								state = 36
							end
						elseif state == 36 then
							n22 = 0
							if not flag14 then
								state = 41
								continue
							end

							if not _G.AutoChristmasRestock then
								state = 41
								continue
							end

							if not santa then
								state = 41
								continue
							end

							local num = tonumber(santa.Owned)

							if num then
								if not (t324.Christmas.SantaConfig.RESTOCK.Amount <= num) then
									state = 40
									continue
								end
							elseif not (t324.Christmas.SantaConfig.RESTOCK.Amount <= 0) then
								state = 40
								continue
							end

							if not santa.Round then
								state = 40
								continue
							end

							if not t324.Christmas.Claim(4) then
								return
							end
							local christmas6 = t324.Christmas

							christmas6.SetBusy(true, false)
							t324.Christmas.Status("Stock")

							local v77 = t324.t21.Handlers.FindHiddenNpc(t324.Christmas.SantaConfig.NPC)

							if v77 then
								local pivot = v77:GetPivot()

								if
									not (t324.Christmas.SantaConfig.REACH < (v49.Position - pivot.Position).Magnitude)
								then
									local now = tick()
									local v78 = t324

									local nextRestock = v78.Christmas.NextRestock

									if nextRestock then
										if nextRestock <= now then
											state = 37
											continue
										end
										n22 = 323
										state = 38
									else
										state = 37
									end
								else
									_tp(pivot * CFrame.new(0, 0, t324.Christmas.SantaConfig.AHEAD))
									n22 = 323
									state = 39
								end
							elseif World3 then
								_tp(CFrame.new(-462, 22.27, -14171))
								n22 = 323
								state = 39
							else
								t324.Christmas.Status("Loading", t324.Christmas.SantaConfig.NPC)
								n22 = 323
								state = 39
							end
						elseif state == 37 then
							t324.Christmas.NextRestock = tick() + 10
							local response = replicated.Remotes[t324.Christmas.SantaConfig.REMOTE]:InvokeServer(
								t324.Christmas.SantaConfig.COMMANDS.Restock
							)
							t324.Christmas.Status("Restock", response)
							t324.Christmas.NextSanta = 0

							n22 = 323
							state = 38
						elseif state == 38 then
							state = 39
						elseif state == 39 then
							state = 40
						elseif state == 40 then
							state = 41
						elseif state == 41 then
							if n22 ~= 0 then
								state = 54
							else
								if flag14 then
									state = 48
									continue
								end

								if not santa then
									state = 42
									continue
								end

								if santa.Round then
									state = 42
								else
									state = 48
								end
							end
						elseif state == 42 then
							mouth = t324.Christmas.Mouth

							if not mouth then
								state = 43
								continue
							end

							if not mouth.Parent then
								state = 43
								continue
							end

							if mouth:GetAttribute(t324.Christmas.Travel.OPEN_ATTRIBUTE) ~= true then
								state = 43
							else
								state = 44
							end
						elseif state == 43 then
							t324.Christmas.Mouth = t324.Christmas.Watch.nearest(v49.Position)
							mouth = t324.Christmas.Mouth

							if mouth then
								state = 44
							else
								state = 47
							end
						elseif state == 44 then
							if not t324.Christmas.Claim(4) then
								return
							end
							t324.Christmas.Status("Chimney")
							local cFrame = mouth.CFrame
							local cframe = CFrame.new

							local n43 = -mouth.Size.Y / 2
							local n44

							if character.RigType ~= Enum.HumanoidRigType.R6 then
								n44 = character.HipHeight + v49.Size.Y / 2
							else
								n44 = 2 + v49.Size.Y / 2
							end

							local n45 = cFrame * cframe(0, n43 + n44, 0)

							if t324.Christmas.ChimneyReady ~= mouth then
								t324.Christmas.SetBusy(true, false)
								local n46 = n45 * CFrame.new(mouth.Size.X / 2 + 3, 0, 0)

								if not ((v49.Position - n46.Position).Magnitude > 1) then
									t324.Christmas.ChimneyReady = mouth
								else
									_tp(n46)
								end

								t324.Christmas.ChimneyWait = nil
								n22 = 323
								state = 46
							elseif not ((v49.Position - n45.Position).Magnitude > 1) then
								if not t324.Christmas.ChimneyWait then
									state = 45
									continue
								end
								local chimneyWait = t324.Christmas.ChimneyWait

								if not (tick() - chimneyWait >= 4) then
									state = 45
									continue
								end
								t324.Christmas.ChimneyReady = nil
								t324.Christmas.ChimneyWait = nil
								n22 = 323
								state = 46
							else
								local christmas6 = t324.Christmas

								christmas6.SetBusy(true, false)
								t324.Christmas.ChimneyWait = nil
								_tp(n45)

								n22 = 323
								state = 46
							end
						elseif state == 45 then
							local christmas6 = t324.Christmas
							local chimneyWait = t324.Christmas.ChimneyWait

							christmas6.ChimneyWait = chimneyWait or tick()
							t324.Christmas.SetBusy(true, true)

							n22 = 323
							state = 46
						elseif state == 46 then
							state = 47
						elseif state == 47 then
							if n22 ~= 0 then
								state = 54
								continue
							end
							state = 49
						elseif state == 48 then
							if n22 ~= 0 then
								state = 54
							else
								state = 49
							end
						elseif state == 49 then
							if t324.Christmas.EnterKrampus(v49) then
								state = 53
								continue
							end

							if t324.Christmas.SummonKrampus(v49) then
								state = 53
								continue
							end

							if not _G.AutoChristmasGiftHunt then
								state = 50
								continue
							end

							if t324.Christmas.FarmGift(v49) then
								state = 53
							else
								state = 50
							end
						end
					elseif state <= 73 then
						if state == 50 then
							t324.Christmas.SetBusy(false, false)

							if flag14 then
								str5 = "Empty"
							elseif _G.AutoChristmasDeliveries then
								str5 = "NoChimney"
							elseif _G.AutoChristmasGiftHunt then
								str5 = "NoGift"
							elseif _G.AutoChristmasWinterRandom then
								str5 = "Random"
							elseif _G.AutoChristmasHourlyPresents then
								str5 = "HourlyIdle"
							elseif t324.Christmas.BossFell() then
								str5 = "BossLost"
							else
								str5 = "BossWait"
							end

							status2 = t324.Christmas.Status
							if not flag14 then
								state = 51
								continue
							end

							if type(t324.Christmas.Santa) ~= "table" then
								state = 51
								continue
							end
							local n43, v77

							if t324.Christmas.Santa.Reset then
								n34 = math.max(0, math.ceil(t324.Christmas.Santa.Reset - workspace:GetServerTimeNow()))
								n43 = 201
								v77 = str5
							else
								n43 = 194
								n34 = nil
								v77 = str5
							end

							str5 = v77

							if n43 ~= 194 then
								state = 52
							else
								state = 51
							end
						elseif state == 51 then
							if _G.AutoChristmasWinterRandom then
								local max = math.max
								local ceil = math.ceil
								local Winter26Gacha = t1113.Gacha.NextAt("Winter26Gacha")
								local v77 = workspace

								n34 = max(0, ceil(Winter26Gacha - v77:GetServerTimeNow()))
								state = 52
							else
								n34 = nil
								state = 52
							end
						elseif state == 52 then
							status2(str5, n34)
							n22 = 323
							state = 54
						elseif state == 53 then
							n22 = 323
							state = 54
						elseif state == 54 then
							state = 59
						elseif state == 55 then
							local christmas6 = t324.Christmas

							local v83 = christmas6.Arena.center()

							if t324.Christmas.BossFell() then
								t324.Christmas.BossFighting = nil
								t324.Christmas.Status("BossLost")
								character.Health = 0
								n22 = 323
								state = 58
							elseif v58 then
								t324.Christmas.Status("BossStorm")
								_tp(CFrame.new(v58 + Vector3.new(0, 4, 0)))
								n22 = 323
								state = 58
							else
								if not t324.Christmas.WantsBoss() then
									state = 56
									continue
								end

								if not v57 then
									state = 56
									continue
								end

								if not index.Alive(v57) then
									state = 56
									continue
								end

								if not v57:FindFirstChild("HumanoidRootPart") then
									state = 56
									continue
								end
								local v84 = t324

								v84.Christmas.BossSeenAt = tick()
								t324.Christmas.BossFighting = tick()
								t324.Christmas.LootStart = nil

								if not t324.Christmas.GuardBoss(v57, v83) then
									t324.Christmas.Status("BossFalling")
									local v86 = _tp
									local cframe = CFrame.new

									v86(cframe(v83 + Vector3.new(0, 30, 0)))
									return
								end

								t324.Christmas.Status("Fight", v57.Name)
								index.Kill(v57, true, t324.Christmas.BossStand(v57.HumanoidRootPart.Position, v83), 15)
								n22 = 323
								state = 58
							end
						elseif state == 56 then
							if v51:GetAttribute(t324.Christmas.Arena.ATTRIBUTES.Portal) == true then
								state = 57
								continue
							end

							if v51:GetAttribute(t324.Christmas.Arena.ATTRIBUTES.State) == "Cleared" then
								state = 57
								continue
							end

							t324.Christmas.Status("BossWait")
							n22 = 323
							state = 58
						elseif state == 57 then
							t324.Christmas.BossFighting = nil
							t324.Christmas.ExitArena(v51, v49)
							n22 = 323
							state = 58
						elseif state == 58 then
							state = 59
						elseif state == 59 then
							status = nil
							str3 = nil
							state = 96
						elseif state == 60 then
							input3 = t324.Christmas.Input
							setBusy2 = t324.Christmas.SetBusy
							if not input3 then
								state = 61
								continue
							end
							local v77 = t324

							input3 = v77.Christmas.Input.Kind == "SnowGlobe"

							state = 61
						elseif state == 61 then
							setBusy2(true, input3)
							if not Window.SkipHiddenDialogue then
								state = 62
								continue
							end

							if not Window.SkipHiddenDialogue(nil, true) then
								state = 62
								continue
							end
							t324.Christmas.Status("Dialogue")
							n22 = 323
							status = nil
							str3 = nil
							state = 96
						elseif state == 62 then
							if not v50 then
								state = 63
								continue
							end
							local v77 = t324.Christmas.Enemy(v50:GetPivot().Position, 110, false)
							if not v77 then
								state = 63
								continue
							end
							t324.Christmas.Status("Fight", v77.Name)
							index.Kill(v77, true, v77.HumanoidRootPart.CFrame, 10)
							n22 = 323
							state = 63
						elseif state == 63 then
							status = nil
							str3 = nil

							if n22 ~= 0 then
								state = 96
							elseif t324.Christmas.PlayInput() then
								n22 = 323
								status = nil
								str3 = nil
								state = 96
							elseif t324.Christmas.Finish then
								t324.Christmas.Status("ExitHouse")

								n35 = t324.Christmas.Finish * CFrame.new(0, character.HipHeight + v49.Size.Y / 2, -8.5)
								if not t324.Christmas.NextClimb then
									state = 93
									continue
								end

								if not (t324.Christmas.NextClimb <= tick()) then
									state = 93
									continue
								end
								t324.Christmas.SetBusy(true, false)
								local n44 = n35 * CFrame.new(0, 0, -4.5)

								if not ((v49.Position - n44.Position).Magnitude > 1) then
									local v77 = t324

									v77.Christmas.NextClimb = nil
									state = 93
								else
									_tp(n44)
									n22 = 323
									state = 93
								end
							else
								local v77, v78, v79 = pairs(t324.Christmas.Rings)
								v64 = __geniter(v77, v78, v79)
								state = 64
							end
						elseif state == 64 then
							local v77 = table.pack(v64())

							if v77[1] then
								v65 = v77[2]
								v66 = v77[3]
								flag16 = typeof(v66.Spot) == "CFrame"
								if not flag16 then
									state = 65
									continue
								end
								flag16 = v66.Spot.Position
								state = 65
							else
								state = 90
							end
						elseif state == 65 then
							parts = v66.Parts

							if flag16 then
								if not parts then
									state = 66
									continue
								end
							else
								flag16 = nil
								if not parts then
									state = 66
									continue
								end
							end

							v67 = ipairs
							state = 67
						elseif state == 66 then
							v67 = ipairs
							parts = {}
							state = 67
						elseif state == 67 then
							local v77, v78, v79 = v67(parts)
							vector_2 = Vector3.zero
							n36 = 0
							v68 = __geniter(v77, v78, v79)
							state = 68
						elseif state == 68 then
							local v77 = table.pack(v68())

							if v77[1] then
								v69 = v77[2]
								v70 = v77[3]
								state = 69
							else
								state = 72
							end
						elseif state == 69 then
							if typeof(v70) ~= "Instance" then
								state = 68
								continue
							end

							if not v70:IsA("BasePart") then
								state = 68
								continue
							end

							if not v70.Parent then
								state = 68
								continue
							end
							n37 = vector_2 + v70.Position
							local vector_5 = Vector3.new
							if not v66.Stands then
								state = 70
								continue
							end
							local v77 = v66.Stands[v69]
							if not v77 then
								state = 70
								continue
							end
							vector_3 = vector_5(0, v77, 0)
							state = 71
						elseif state == 70 then
							vector_3 = Vector3.zero
							state = 71
						elseif state == 71 then
							vector_2 = n37 - vector_3
							n36 += 1
							local v77 = table.pack(v68())

							if v77[1] then
								v69 = v77[2]
								v70 = v77[3]
								state = 69
							else
								state = 72
							end
						elseif state == 72 then
							if not (n36 > 0) then
								if not flag16 then
									state = 64
									continue
								end
							else
								flag16 = vector_2 / n36
							end

							filterDescendantsInstances = {}
							local christmasTalkRings = workspace:FindFirstChild("ChristmasTalkRings")
							if not christmasTalkRings then
								state = 73
								continue
							end
							table.insert(filterDescendantsInstances, christmasTalkRings)
							state = 73
						elseif state == 73 then
							local v77, v78, v79 = ipairs(game:GetService("Players"):GetPlayers())
							v71 = __geniter(v77, v78, v79)
							state = 74
						end
					elseif state == 74 then
						local v77 = table.pack(v71())

						if v77[1] then
							v72 = v77[3]
							state = 75
						else
							state = 76
						end
					elseif state == 75 then
						if not v72.Character then
							state = 74
							continue
						end
						table.insert(filterDescendantsInstances, v72.Character)
						local v77 = table.pack(v71())

						if v77[1] then
							v72 = v77[3]
							state = 75
						else
							state = 76
						end
					elseif state == 76 then
						v73 = ipairs
						parts2 = v66.Parts
						if parts2 then
							state = 77
							continue
						end
						parts2 = {}
						state = 77
					elseif state == 77 then
						local v77, v78, v79 = v73(parts2)
						v74 = __geniter(v77, v78, v79)
						state = 78
					elseif state == 78 then
						local v77 = table.pack(v74())

						if v77[1] then
							v75 = v77[3]
							state = 79
						else
							state = 81
						end
					elseif state == 79 then
						if typeof(v75) ~= "Instance" then
							state = 78
							continue
						end
						insert = table.insert
						model = v75:FindFirstAncestorOfClass("Model")
						if model then
							state = 80
							continue
						end
						model = v75
						state = 80
					elseif state == 80 then
						insert(filterDescendantsInstances, model)
						local v77 = table.pack(v74())

						if v77[1] then
							v75 = v77[3]
							state = 79
						else
							state = 81
						end
					elseif state == 81 then
						raycastParams = RaycastParams.new()

						raycastParams.FilterType = Enum.RaycastFilterType.Exclude
						raycastParams.RespectCanCollide = true
						raycastParams.IgnoreWater = true
						n39 = 0
						state = 82
					elseif state == 82 then
						n39 += 1
						if not (n39 <= 6) then
							state = 85
							continue
						end
						raycastParams.FilterDescendantsInstances = filterDescendantsInstances
						hit = workspace:Raycast(flag16 + Vector3.new(0, 4, 0), Vector3.new(0, -40, 0), raycastParams)

						if hit then
							local model2 = hit.Instance:FindFirstAncestorOfClass("Model")
							if not model2 then
								state = 83
								continue
							end

							if model2:FindFirstChildOfClass("Humanoid") then
								table.insert(filterDescendantsInstances, model2)
								state = 82
							else
								if not model2:FindFirstChildOfClass("AnimationController") then
									state = 83
									continue
								end
								table.insert(filterDescendantsInstances, model2)
								state = 82
							end
						else
							n40 = 280
							vector_4 = nil
							v76 = flag16
							state = 84
						end
					elseif state == 83 then
						vector_4 = Vector3.new(flag16.X, hit.Position.Y, flag16.Z)
						v76 = nil
						n40 = 279
						state = 84
					elseif state == 84 then
						flag16 = vector_4
						if n40 == 279 then
							state = 85
							continue
						end
						flag16 = v76
						state = 85
					elseif state == 85 then
						t324.Christmas.Status("Ring", v65)
						local max = math.max
						local num = tonumber(v66.Radius)
						local n43

						if num then
							n43 = max(0, num - 0.5)
						else
							n43 = 0.5
						end

						local n44 = (v49.Position - flag16) * Vector3.new(1, 0, 1)
						magnitude = n44.Magnitude
						local vector_5

						if not (magnitude > 0) then
							vector_5 = Vector3.zero
						else
							vector_5 = n44.Unit * math.min(magnitude, n43)
						end

						n41 = flag16 + vector_5 + Vector3.new(0, character.HipHeight + v49.Size.Y / 2, 0)
						local trace4 = t324.Christmas.Trace
						local str6 = tostring(t324.Christmas.House) .. "/Ring/" .. tostring(v65)
						local radius = v66.Radius
						local position = v49.Position
						local magnitude2 = (v49.Position - n41).Magnitude
						local nextRing = t324.Christmas.NextRing
						local n45

						if nextRing then
							n45 = nextRing - tick()
						else
							n45 = 0 - tick()
						end

						local v77 = table.pack(t324.Christmas.Scene.free())
						table.unpack(v77, 1, v77.n)
						table.unpack(v77, 1, v77.n)

						trace4(
							str6,
							"Center=",
							flag16,
							"Radius=",
							radius,
							"Root=",
							position,
							"Destination=",
							n41,
							"Remaining=",
							magnitude2,
							"DistanceXZ=",
							magnitude,
							"NextRequestIn=",
							n45,
							"Free=",
							table.unpack(v77, 1, v77.n)
						)
						if (v49.Position - n41).Magnitude > 0.5 then
							state = 86
							continue
						end
						local num2 = tonumber(v66.Radius)

						if num2 then
							if num2 <= magnitude then
								state = 86
								continue
							end
						elseif magnitude >= 1 then
							state = 86
							continue
						end

						local now = tick()
						local nextRing2 = t324.Christmas.NextRing
						if not nextRing2 then
							state = 87
							continue
						end

						if nextRing2 <= now then
							state = 87
							continue
						end

						n22 = 323
						state = 90
					elseif state == 86 then
						_tp(CFrame.new(n41))

						n22 = 323
						state = 90
					elseif state == 87 then
						t324.Christmas.NextRing = tick() + 1
						if t324.Christmas.House ~= "RichMan" then
							state = 89
							continue
						end
						input4 = t324.Christmas.Input
						action2 = t324.Christmas.Action
						if not input4 then
							state = 88
							continue
						end
						input4 = t324.Christmas.Input.Kind
						state = 88
					elseif state == 88 then
						local position = v49.Position
						local radius = v66.Radius
						local v77 = table.pack(t324.Christmas.Scene.free())
						table.unpack(v77, 1, v77.n)
						table.unpack(v77, 1, v77.n)
						print(
							"[RichMan Ring] Send | Id=",
							v65,
							"Action=",
							action2,
							"Input=",
							input4,
							"Root=",
							position,
							"DistanceXZ=",
							magnitude,
							"Radius=",
							radius,
							"Free=",
							table.unpack(v77, 1, v77.n)
						)
						state = 89
					elseif state == 89 then
						t324.Christmas.Remote:FireServer(t324.Christmas.Travel.COMMANDS.Ring, v65)

						n22 = 323
						state = 90
					elseif state == 90 then
						if n22 ~= 0 then
							state = 92
							continue
						end
						house = t324.Christmas.House
						status3 = t324.Christmas.Status

						if house then
							state = 91
							continue
						end

						if v50 then
							house = v50:GetAttribute("House")
							state = 91
						else
							house = v50
							state = 91
						end
					elseif state == 91 then
						status3("House", house)
						n22 = 323
						state = 92
					elseif state == 92 then
						status = nil
						str3 = nil
						state = 96
					elseif state == 93 then
						status = nil
						str3 = nil
						if n22 ~= 0 then
							state = 94
							continue
						end

						if not ((v49.Position - n35.Position).Magnitude > 2) then
							t324.Christmas.SetBusy(true, true)

							if t324.Christmas.NextClimb then
								n22 = 323
								status = nil
								str3 = nil
								state = 94
							else
								t324.Christmas.NextClimb = tick() + 4
								local remote = t324.Christmas.Remote
								local fireServer = remote.FireServer
								local climb = t324.Christmas.Travel.COMMANDS.Climb
								local v77 = table.pack(workspace:GetServerTimeNow())
								table.unpack(v77, 1, v77.n)
								fireServer(remote, climb, table.unpack(v77, 1, v77.n))
								n22 = 323
								status = nil
								str3 = nil
								state = 94
							end
						else
							status = _tp
							str3 = n35
							state = 94
						end
					elseif state == 94 then
						state = 96
					elseif state == 95 then
						if t324.Christmas.PlayInput() then
							n22 = 323
							status = nil
							str3 = nil
							state = 96
						else
							t324.Christmas.Status("Film", t324.Christmas.House)
							n22 = 323
							status = nil
							str3 = nil
							state = 96
						end
					elseif state == 96 then
						state = 97
					elseif state == 97 then
						if n22 ~= 0 then
							return
						else
							status(str3)
							return
						end
					elseif state == 98 then
						t324.Christmas.SetBusy(false, false)
						status = t324.Christmas.Status

						if _G.AutoChristmasWinterRandom then
							str3 = "Random"
						else
							str3 = "Off"
						end

						status(str3)
						return
					end
				end
			end

			christmas5.Tick = tick_

			task.spawn(function()
				while task.wait(Sec) do
					t324.Christmas.Owner = coroutine.running()
					index.Priority.Threads.Christmas = coroutine.running()
					local ok, result = pcall(t324.Christmas.Tick)

					if not ok then
						t324.Christmas.Trace(
							tostring(t324.Christmas.House) .. "/WorkerError",
							"Action=",
							t324.Christmas.Action,
							"Input=",
							t324.Christmas.Input and t324.Christmas.Input.Kind,
							"Error=",
							result
						)
						t324.Christmas.SetBusy(false, false)
						t324.Christmas.Status("Christmas error", result)
					end
				end
			end)
