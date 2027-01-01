-- Keyless Auto Bounty Module
repeat
	task.wait();
until game:IsLoaded() and game.Players.LocalPlayer;
if getgenv().__BF_AUTO_BOUNTY_LOADED then return print("Double UI"); end;
getgenv().__BF_AUTO_BOUNTY_LOADED = true;
local n4 = game.PlaceId == 0x5B0E61F51B91 and 0x5B0E61F51B91 or 0x1BC052F13;
getgenv().CheckPlaceId = n4;
local n5 = game.PlaceId == 0x108C7B1B7 and 0x108C7B1B7 or 0x47EEF8E0B979;
getgenv().CheckPlaceId2 = n5;
local n6 = game.PlaceId == 0xA4256A9D and 0xA4256A9D or 0x4D7FE6D9094B;
getgenv().CheckPlaceId3 = n6;
local uiStroke, textLabel, uiStroke2, textLabel2, screenGui, uiStroke3;
local uiStroke4, textLabel3, uiStroke5, textLabel4, nameHubLabel;
local FindPath, RequireGame, ToolSkillList, Checkcdskill, NameWeapon, equipwp;
local checkskill, LoadToolSkills, getSkill, CreateTweenFloat, PlayMove, toTarget;
local TweenSpeed, TouchPortalPart, HandlePortalBoundary, HandleSubmergedBoundary;
local skillCPortal, PortalTo, EntranceInFlight, poscheckspawn, checkattackplayuer;
local checkraidbounty, checksafezone, ValidPvpTarget, ClosestPlayerFarmBounty;
local SpamRandomSkill, SpamLast, SpamAllSkill, UseMacro, GetPlayerHunt;
local hasCooldownChanged, SafeZone, CDGun, GetGunValidator, ShootGunGeneric;
local ShootM1, clickgunandmeleeorsword, GetAllChildAttack, AttackAOE, FruitM1At;
local M1Debug, MeleeReadyAt, MeleeCombo, AttackMelee, AttackFunction;
local FastDebug, FastClickEnabled, FastAutoClick, DoubleDamageStep;
local ObservationActive, TurnOnObservation, FFCMatch;
local GetServerList, HopToRandomServer, HopServer;
local ModuleCache, ToolSkillCache, GetInventory;
local PlayerAdded, chuoicon, platform, StoreFruit;
FindPath = function(arg, ...)
	for _, v18 in ipairs({ ... }) do
		arg = arg and arg:FindFirstChild(v18);
	end;
	return arg;
end;
if not getgenv().Setting then
	getgenv().Setting = {
		Team = "Pirate",
		["Boost Fps"] = false,
		["Fast Auto Click"] = { Enable = false, ["Only Break Ken"] = false },
		["Double Damage"] = { Enable = false, ["Only Break Ken"] = false },
		["Method Click"] = {
			["Click Gun"] = false,
			["Click Melee"] = true,
			["Click Sword"] = false,
			["Click Fruit"] = false,
			LowHealth = 5000,
			["Delay Click"] = 0.3,
		},
		["Race V4"] = { Enable = true },
		Webhook = { Enabled = false, ["Url Webhook"] = "" },
		Misc = { AutoStoreFruit = true, AutoBuySurprise = true },
		SafeZone = { Enable = true, LowHealth = 4500, MaxHealth = 8000, ["Teleport Y"] = 1500 },
		["Method Use Skill"] = { ["Use Random"] = true, ["Use Number"] = false },
		["Use random skill if player target low health"] = { Enabled = true, ["Low Health"] = 4000 },
		["Use Portal Teleport"] = false,
		["Target Time"] = 20,
		["Aim Prediction"] = 0.5,
		["Hop High Bounty"] = false,
		["Select Region"] = {
			Enabled = false,
			Region = {
				Singapore = true,
				["United States"] = false,
				Netherlands = false,
				Germany = false,
				India = false,
				Australia = false,
			},
		},
		["Ignore Devil Fruit"] = { "Human-Human", "Portal-Portal" },
		["Dodge Skill Player"] = true,
		["Spam Dash"] = false,
		["Use Skill Fast"] = false,
		["Equip Weapon"] = {
			Enabled = false,
			Melee = { Enabled = false, ["Name Weapon"] = "" },
			Sword = { Enabled = false, ["Name Weapon"] = "" },
			Gun = { Enabled = false, ["Name Weapon"] = "" },
		},
		Weapons = {
			Melee = {
				Enable = true,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 2 },
					X = { Enable = true, HoldTime = 0.3, Number = 3 },
					C = { Enable = true, HoldTime = 0.3, Number = 5 },
				},
			},
			["Blox Fruit"] = {
				Enable = false,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 4 },
					X = { Enable = true, HoldTime = 0.3, Number = 6 },
					C = { Enable = true, HoldTime = 0.3, Number = 9 },
					V = { Enable = false, HoldTime = 0.3, Number = 0 },
					F = { Enable = true, HoldTime = 0.3, Number = 8 },
				},
			},
			Gun = {
				Enable = true,
				Skills = {
					Z = { Enable = true, HoldTime = 0.3, Number = 1 },
					X = { Enable = true, HoldTime = 0.3, Number = 7 },
				},
			},
			Sword = {
				Enable = false,
				Skills = {
					Z = { Enable = true, HoldTime = 1.5, Number = 0 },
					X = { Enable = true, HoldTime = 0.5, Number = 0 },
				},
			},
		},
	};
end;
do
	local localPlayer = game.Players.LocalPlayer;
	local str7 = getgenv().Setting.Team == "Pirate" and "Pirates" or "Marines";
	local commF = game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_");
	local n7 = os.clock() + 3;
	local playerGui;
	repeat
		task.wait();
		playerGui = localPlayer:FindFirstChild("PlayerGui");
	until localPlayer.Team or n7 < os.clock() or FindPath(playerGui, "Main (minimal)", "ChooseTeam", "Container", str7, "Frame", "TextButton") or FindPath(playerGui, "Main", "ChooseTeam", "Container", str7, "Frame", "TextButton");
	while not localPlayer.Team do
		pcall(commF.InvokeServer, commF, "SetTeam", str7);
		local playerGui2 = localPlayer:FindFirstChild("PlayerGui");
		local v17 = FindPath(playerGui2 and (playerGui2:FindFirstChild("Main (minimal)") or playerGui2:FindFirstChild("Main")), "ChooseTeam", "Container", str7, "Frame", "TextButton");
		if v17 and typeof(firesignal) == "function" and not localPlayer.Team then
			pcall(firesignal, v17.Activated);
		end;
		task.wait(0.2);
	end;
	repeat
		task.wait();
	until game:FindFirstChild("CoreGui");
	repeat
		task.wait();
	until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen");
	repeat
		task.wait();
	until game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded");
	repeat
		task.wait();
	until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main");
	repeat
		task.wait();
	until game.CoreGui;
	repeat
		task.wait();
	until game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
	screenGui = Instance.new("ScreenGui");
	nameHubLabel = Instance.new("TextLabel");
	uiStroke3 = Instance.new("UIStroke");
	uiStroke4 = Instance.new("UIStroke");
	textLabel3 = Instance.new("TextLabel");
	uiStroke5 = Instance.new("UIStroke");
	textLabel4 = Instance.new("TextLabel");
	uiStroke = Instance.new("UIStroke");
	textLabel = Instance.new("TextLabel");
	uiStroke2 = Instance.new("UIStroke");
	textLabel2 = Instance.new("TextLabel");
	local animation = Instance.new("Animation");
	if game.CoreGui:FindFirstChild("Hub Bounty UI") then
		game.CoreGui["Hub Bounty UI"]:Destroy();
	end;
	getgenv().SendMessage = function(arg)
		animation.AnimationId = "http://www.roblox.com/asset/?id=1bananauser" .. tostring(arg);
		if game.Players.LocalPlayer.Character then
			local humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
			if humanoid then
				pcall(function()
					humanoid:LoadAnimation(animation):Play();
				end);
			end;
		end;
	end;
end;
local tbl4 = {};
local connectedAnimHumans = setmetatable({}, { __mode = "k" });
local function hookPlayerAnim(arg, char)
	if not char then return; end;
	local hum = char:FindFirstChildOfClass("Humanoid");
	if not hum or connectedAnimHumans[hum] then return; end;
	connectedAnimHumans[hum] = true;
	hum.AnimationPlayed:Connect(function(arg2)
		local v17 = arg2.Animation and arg2.Animation.AnimationId;
		if type(v17) == "string" and string.match(v17, "bananauser") then
			local flag6 = false;
			local v18 = v17:gsub(".", function(arg3)
				if flag6 then return arg3; end;
				if arg3 == "=" then
					flag6 = true;
				end;
				return "";
			end):gsub("bananauser", ""):sub(2);
			if not (arg.Name == game.Players.LocalPlayer.Name or v18 ~= "ChuoiCon" or table.find(tbl4, arg.Name)) then
				table.insert(tbl4, arg.Name);
				getgenv().SendMessage("ChuoiCon");
			end;
		end;
	end);
end;
PlayerAdded = function(arg)
	if not arg or arg == game.Players.LocalPlayer then return; end;
	if arg.Character then
		hookPlayerAnim(arg, arg.Character);
	end;
	arg.CharacterAdded:Connect(function(char)
		task.wait(0.5);
		hookPlayerAnim(arg, char);
	end);
end;
for _, child in pairs(game.Players:GetChildren()) do
	if child.Name ~= game.Players.LocalPlayer.Name then
		PlayerAdded(child);
	end;
end;
if getgenv().__BF_BOUNTY_PLAYER_CONN then
	pcall(function() getgenv().__BF_BOUNTY_PLAYER_CONN:Disconnect(); end);
end;
getgenv().__BF_BOUNTY_PLAYER_CONN = game.Players.PlayerAdded:Connect(PlayerAdded);
getgenv().SendMessage("ChuoiCon");
chuoicon = function()
	if #tbl4 <= 1 then return #tbl4 .. " Hub User"; end;
	return #tbl4 .. " Hub Users";
end;
screenGui.Name = "Hub Bounty UI";
screenGui.Parent = game:GetService("CoreGui");
screenGui.Enabled = true;
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
nameHubLabel.Name = "NameHub";
nameHubLabel.Parent = screenGui;
nameHubLabel.AnchorPoint = Vector2.new(0.5, 0.5);
nameHubLabel.Position = UDim2.new(0.5, 0, 0.3, 0);
nameHubLabel.Size = UDim2.new(1, 0, 0, 80);
nameHubLabel.BackgroundTransparency = 0.999;
nameHubLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
nameHubLabel.BorderColor3 = Color3.fromRGB(0, 0, 0);
nameHubLabel.BorderSizePixel = 0;
nameHubLabel.Font = Enum.Font.FredokaOne;
nameHubLabel.Text = "Auto Bounty Hub";
nameHubLabel.TextColor3 = Color3.fromRGB(255, 206, 115);
nameHubLabel.TextSize = 50;
uiStroke3.Parent = nameHubLabel;
uiStroke3.Color = Color3.fromRGB(0, 0, 0);
uiStroke3.Thickness = 1;
local fn16 = function(arg)
	local v17 = tostring(arg or 0);
	local n7 = #v17 % 3;
	if n7 == 0 then
		n7 = 3;
	end;
	local v18 = v17:sub(1, n7);
	for i = n7 + 1, #v17, 3 do
		v18 = v18 .. "," .. v17:sub(i, i + 2);
	end;
	return v18;
end;
local function getBountyValue()
	local bh = FindPath(game:GetService("Players").LocalPlayer, "leaderstats", "Bounty/Honor");
	return bh and bh.Value or 0;
end;
textLabel4.Name = "Bounty";
textLabel4.Parent = screenGui;
textLabel4.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel4.Position = UDim2.new(0.5, 0, 0.5, 0);
textLabel4.Size = UDim2.new(0, 200, 0, 30);
textLabel4.BackgroundTransparency = 0.999;
textLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel4.BorderSizePixel = 0;
textLabel4.Font = Enum.Font.FredokaOne;
textLabel4.Text = "Bounty: " .. fn16(getBountyValue());
textLabel4.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel4.TextSize = 20;
uiStroke5.Parent = textLabel4;
uiStroke5.Color = Color3.fromRGB(0, 0, 0);
uiStroke5.Thickness = 1;
textLabel.Name = "Time";
textLabel.Parent = screenGui;
textLabel.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel.Position = UDim2.new(0.5, 0, 0.4, 0);
textLabel.Size = UDim2.new(0, 200, 0, 30);
textLabel.BackgroundTransparency = 0.999;
textLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel.BorderSizePixel = 0;
textLabel.Font = Enum.Font.FredokaOne;
textLabel.Text = "0:0:0";
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel.TextSize = 20;
uiStroke.Parent = textLabel;
uiStroke.Color = Color3.fromRGB(0, 0, 0);
uiStroke.Thickness = 1;
textLabel2.Name = "Detect";
textLabel2.Parent = screenGui;
textLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel2.Position = UDim2.new(0.5, 0, 0.6, 0);
textLabel2.Size = UDim2.new(0, 200, 0, 30);
textLabel2.BackgroundTransparency = 0.999;
textLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel2.BorderSizePixel = 0;
textLabel2.Font = Enum.Font.FredokaOne;
textLabel2.Text = "Detected: " .. chuoicon();
textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel2.TextSize = 20;
uiStroke2.Parent = textLabel2;
uiStroke2.Color = Color3.fromRGB(0, 0, 0);
uiStroke2.Thickness = 1;
textLabel3.Name = "status";
textLabel3.Parent = screenGui;
textLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
textLabel3.Position = UDim2.new(0.51, 0, 0.7, 0);
textLabel3.Size = UDim2.new(0, 200, 0, 30);
textLabel3.BackgroundTransparency = 0.999;
textLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0);
textLabel3.BorderSizePixel = 0;
textLabel3.Font = Enum.Font.FredokaOne;
textLabel3.Text = "Status: Killing Player (Player Name)";
textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255);
textLabel3.TextSize = 20;
uiStroke4.Parent = textLabel3;
uiStroke4.Color = Color3.fromRGB(0, 0, 0);
uiStroke4.Thickness = 1;
local blurEffect = Instance.new("BlurEffect");
blurEffect.Name = "Blur";
blurEffect.Parent = game.Lighting;
blurEffect.Size = 20;
blurEffect.Enabled = false;
task.spawn(function()
	while task.wait(0.25) do
		local distributedGameTime = game.Workspace.DistributedGameTime;
		local v17 = math.floor(distributedGameTime / 60 % 60);
		textLabel.Text = "Time : " .. math.floor(distributedGameTime / 3600) .. "h" .. v17 .. "m" .. math.floor(distributedGameTime % 60) .. "s";
		textLabel4.Text = "Bounty: " .. fn16(getBountyValue());
		textLabel2.Text = "Detected: " .. chuoicon();
	end;
end);
local fn17 = function(arg)
	if not arg or arg == "" then
		screenGui.Enabled = false;
		blurEffect.Enabled = false;
	else
		screenGui.Enabled = true;
		blurEffect.Enabled = false;
		textLabel3.Text = "Status: Player Target ( " .. arg .. " ) ";
	end;
end;
local textButton = Instance.new("TextButton");
textButton.Name = "SkipPlayer";
local skipGuiParent = FindPath(game:GetService("Players").LocalPlayer, "PlayerGui", "Main")
	or FindPath(game:GetService("Players").LocalPlayer, "PlayerGui", "Main (minimal)")
	or screenGui;
textButton.Parent = skipGuiParent;
textButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
textButton.Position = UDim2.new(0.45, 0, 0, 10);
textButton.Size = UDim2.new(0, 200, 0, 50);
textButton.Font = Enum.Font.SourceSans;
textButton.Text = "Skip Player";
textButton.TextColor3 = Color3.fromRGB(0, 0, 0);
textButton.TextScaled = true;
textButton.TextSize = 14;
textButton.TextWrapped = true;
textButton.MouseButton1Click:Connect(function()
	getgenv().SkipPlayer = true;
	task.wait(0.1);
	getgenv().SkipPlayer = false;
end);
platform = Instance.new("Part");
platform.Name = "WaterWalk";
platform.Size = Vector3.new(2048, 1, 2048);
platform.Transparency = 1;
platform.Anchored = true;
platform.Parent = workspace;
task.spawn(function()
	while task.wait() do
		pcall(function()
			platform.CanCollide = true;
			local char = game:GetService("Players").LocalPlayer.Character;
			local hrp = char and char:FindFirstChild("HumanoidRootPart");
			if hrp then
				platform.Position = Vector3.new(hrp.Position.X, -5, hrp.Position.Z);
			end;
		end);
	end;
end);
local localPlayer = game.Players.LocalPlayer;
pcall(function()
	local BodyMover = require(game:GetService("ReplicatedStorage"):WaitForChild("Util"):WaitForChild("BodyMover"));
	if typeof(getupvalues) == "function" then
		local ups = getupvalues(BodyMover.new);
		if type(ups) == "table" and type(ups[4]) == "table" and type(ups[4].Create) == "function" then
			local v17 = ups[4].Create;
			ups[4].Create = function(arg, arg2, arg3)
				if type(arg3) == "table" then
					arg3.Duration = 0;
				end;
				return v17(arg, arg2, arg3);
			end;
		end;
	end;
end);
StoreFruit = function(arg)
	if not arg then return; end;
	local rem = FindPath(game:GetService("ReplicatedStorage"), "Remotes", "CommF_");
	if not rem then return; end;
	for _, v18 in pairs(arg:GetChildren()) do
		if string.find(v18.Name, "Fruit") and not v18:FindFirstChild("Ignored") then
			local v19 = string.gsub(v18.Name, " Fruit", "");
			local str7 = v18:GetAttribute("OriginalName") or v19 .. "-" .. v19;
			pcall(rem.InvokeServer, rem, "StoreFruit", str7, arg:FindFirstChild(v18.Name));
			Instance.new("IntValue", v18).Name = "Ignored";
		end;
	end;
end;
task.spawn(function()
	local flag6 = false;
	while task.wait(1) do
		pcall(function()
			local devConsoleMaster = game:GetService("CoreGui"):FindFirstChild("DevConsoleMaster");
			if devConsoleMaster then
				local filterCheckboxes = devConsoleMaster:FindFirstChild("FilterCheckboxes", true);
				if filterCheckboxes and devConsoleMaster:FindFirstChild("DevConsoleWindow") and devConsoleMaster.DevConsoleWindow.Visible then
					if not flag6 then
						flag6 = true;
						task.wait(0.5);
						for _, v18 in ipairs({ "Error", "Warning" }) do
							local cb = filterCheckboxes:FindFirstChild(v18);
							local v19 = cb and cb:FindFirstChild("Checkbox");
							if v19 and v19.BackgroundColor3.B > 0.9 then
								local n7 = v19.AbsolutePosition + v19.AbsoluteSize / 2 + game:GetService("GuiService"):GetGuiInset();
								game:GetService("VirtualInputManager"):SendMouseButtonEvent(n7.X, n7.Y, 0, true, game, 0);
								task.wait(0.05);
								game:GetService("VirtualInputManager"):SendMouseButtonEvent(n7.X, n7.Y, 0, false, game, 0);
								task.wait(0.3);
							end;
						end;
					end;
					return;
				end;
			end;
			flag6 = false;
		end);
	end;
end);
task.spawn(function()
	while task.wait(1) do
		pcall(function()
			if getgenv().Setting and getgenv().Setting.Misc and getgenv().Setting.Misc.AutoStoreFruit ~= false then
				StoreFruit(localPlayer:FindFirstChild("Backpack"));
				StoreFruit(localPlayer.Character);
				local v18 = FindPath(localPlayer:FindFirstChild("PlayerGui"), "SpinnerWindow");
				if v18 then
					local v19 = v18:FindFirstChild("CloseButton", true);
					if v19 and typeof(getconnections) == "function" then
						for _, v20 in ipairs(getconnections(v19.MouseButton1Click)) do
							pcall(function() v20:Fire(); end);
						end;
						for _, v20 in ipairs(getconnections(v19.Activated)) do
							pcall(function() v20:Fire(); end);
						end;
					end;
				end;
			end;
		end);
	end;
end);
task.spawn(function()
	while task.wait(0.5) do
		pcall(function()
			if getgenv().Setting and getgenv().Setting.Misc and getgenv().Setting.Misc.AutoBuySurprise then
				local rem = FindPath(game:GetService("ReplicatedStorage"), "Remotes", "CommF_");
				if rem then
					rem:InvokeServer("Bones", "Buy", 1, 1);
				end;
			end;
		end);
	end;
end);
local fn18 = function()
	if typeof(getrawmetatable) ~= "function" or typeof(setreadonly) ~= "function"
		or typeof(newcclosure) ~= "function" or typeof(getnamecallmethod) ~= "function"
	then
		getgenv().AimHookOn = getgenv().AimHookOn or function() end;
		getgenv().AimHookOff = getgenv().AimHookOff or function() end;
		return;
	end;
	local okMeta, v18 = pcall(getrawmetatable, game);
	if not okMeta or type(v18) ~= "table" then
		getgenv().AimHookOn = getgenv().AimHookOn or function() end;
		getgenv().AimHookOff = getgenv().AimHookOff or function() end;
		return;
	end;
	local v19 = v18.__namecall;
	local fn19 = function(arg)
		pcall(function()
			setreadonly(v18, false);
			v18.__namecall = arg;
			setreadonly(v18, true);
		end);
	end;
	local v20;
	getgenv().AimHookOn = function()
		if v20 then fn19(v20); end;
	end;
	getgenv().AimHookOff = function()
		if v19 then fn19(v19); end;
	end;
	if getgenv().__BF_BOUNTY_ONTP_CONN then
		pcall(function() getgenv().__BF_BOUNTY_ONTP_CONN:Disconnect(); end);
	end;
	getgenv().__BF_BOUNTY_ONTP_CONN = game:GetService("Players").LocalPlayer.OnTeleport:Connect(function(arg)
		if arg == Enum.TeleportState.Failed then
			getgenv().AimHookOn();
		else
			getgenv().AimHookOff();
		end;
	end);
	if getgenv().__BF_BOUNTY_TPFAIL_CONN then
		pcall(function() getgenv().__BF_BOUNTY_TPFAIL_CONN:Disconnect(); end);
	end;
	getgenv().__BF_BOUNTY_TPFAIL_CONN = game:GetService("TeleportService").TeleportInitFailed:Connect(getgenv().AimHookOn);
	pcall(function()
		setreadonly(v18, false);
		v20 = newcclosure(function(arg, ...)
			local tbl5 = { ... };
			if getnamecallmethod() == "FireServer" and arg and arg.Name == "RemoteEvent" and getgenv().CFrameAimbot and getgenv().CanuseskillMacro
				and tostring(getgenv().CFrameAimbot.Position.X) ~= "nan"
			then
				if #tbl5 == 1 and typeof(tbl5[1]) == "Vector3" then
					tbl5[1] = getgenv().CFrameAimbot.Position;
				end;
				if #tbl5 == 1 and typeof(tbl5[1]) == "CFrame" then
					tbl5[1] = getgenv().CFrameAimbot;
				end;
			end;
			return v19(arg, unpack(tbl5));
		end);
		v18.__namecall = v20;
		setreadonly(v18, true);
	end);
end;
fn18();
getgenv().CountHit = 0;
local tbl5;
if game.PlaceId == getgenv().CheckPlaceId then
	tbl5 = {
		["Cake Land"] = CFrame.new(-2100.75439453125, 69.975990295410156, -12128.2734375),
		["Chocolate Land"] = CFrame.new(380.7391357421875, 126.5848388671875, -12726.15625),
		["Great Tree"] = CFrame.new(4346.9267578125, 565.80059814453125, -6167.05517578125),
		["Haunted Castle"] = CFrame.new(-9513.466796875, 142.09776306152344, 5528.83740234375),
		["Hydra Arena"] = CFrame.new(5022.86181640625, 161.93438720703125, -2007.593505859375),
		["Hydra Town"] = CFrame.new(5288.5595703125, 1005.3466796875, 393.76104736328125),
		["Ice Cream Land"] = CFrame.new(-916.083251953125, 56.243724822998047, -10858.40234375),
		["Peanut Land"] = CFrame.new(-2039.6019287109375, 9.6715364456176758, -9947.759765625),
		Port = CFrame.new(-340.89285278320312, 20.604091644287109, 5549.79638671875),
		["Sea Castle"] = CFrame.new(-5505.6455078125, 313.76193237304688, -2863.734619140625),
		["Tiki Outpost"] = CFrame.new(-16455.287109375, 527.746826171875, 436.10928344726562),
		["Turtle Center"] = CFrame.new(-12008.818359375, 332.08822631835938, -9180.6552734375),
		["Turtle Entrance"] = CFrame.new(-10163.791015625, 332.12762451171875, -8320.998046875),
		["Turtle Mansion"] = CFrame.new(-12539.9248046875, 332.98382568359375, -7817.61181640625),
		["Turtle Mountain"] = CFrame.new(-12856.5419921875, 844.731689453125, -10720.9912109375),
	};
else
	local tbl6;
	if game.PlaceId == getgenv().CheckPlaceId2 then
		tbl6 = {
			["Haunted Ship"] = CFrame.new(932.23645, 125.0392, 32876.9492, 0.392431974, 8.54620197e-08, 0.919781029, -5.87693485e-08, 1, -6.78411993e-08, -0.919781029, -2.74318754e-08, 0.392431974),
			["Dark Arena"] = CFrame.new(3948, 13.3314304, -3484.26294, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			["Docks 2"] = CFrame.new(-14.2150011, 39.258812, 2702.38281, 0.977398276, -3.17273035e-08, 0.211406365, 8.55505178e-09, 1, 1.10524631e-07, -0.211406365, -1.06217989e-07, 0.977398276),
			Skull = CFrame.new(-2942.54736, 115.82724, -9994.38965, 0.697207928, 2.85805761e-08, -0.716868997, -1.12440874e-08, 1, 2.89329147e-08, 0.716868997, -1.21117196e-08, 0.697207928),
			Doghouse = CFrame.new(-1984, 125.47541, -82, -0.457485288, -7.76276678e-08, 0.889217198, -2.99653458e-08, 1, 7.18822832e-08, -0.889217198, 6.2393859e-09, -0.457485288),
			Lava = CFrame.new(-5286.77002, 7.06414938, -5621.10449, 0.416640848, -5.50371926e-09, 0.909071207, 5.47764181e-08, 1, -1.90506242e-08, -0.909071207, 5.77329331e-08, 0.416640848),
			Raid = CFrame.new(-6503, 249.513733, -4506.96045, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			Snow = CFrame.new(1210.2467, 429.404022, -4667.70752, 0.998627245, -2.70312906e-13, -0.0523794815, 2.76586154e-13, 1, 1.12516977e-13, 0.0523794815, -1.2684996e-13, 0.998627245),
			Colosseum = CFrame.new(-1836, 44.2742538, 1628.93152, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			Graveyard = CFrame.new(-5706.10693, 126.014069, -771.325684, -0.686501205, -6.81323487e-09, -0.727128625, 7.31952667e-08, 1, -7.84756224e-08, 0.727128625, -1.07095985e-07, -0.686501205),
			Lab = CFrame.new(-5525.88525, 321.11731, -5933.68848, 0.51520735, 3.36573471e-08, -0.857065558, 6.23328518e-08, 1, 7.67405623e-08, 0.857065558, -9.29606472e-08, 0.51520735),
			Mansion = CFrame.new(-490.597809, 337.689362, 583.699768, 0.999844968, 1.53724571e-08, -0.0176084712, -1.40418335e-08, 1, 7.56908918e-08, 0.0176084712, -7.54318989e-08, 0.999844968),
			["Docks 4"] = CFrame.new(-5798.11182, 1.29684877, -5009.55566, -0.99995327, -1.18751284e-08, 0.00966795254, -1.16358878e-08, 1, 2.48020147e-08, -0.00966795254, 2.46883616e-08, -0.99995327),
			Remote = CFrame.new(4761.58984, 8.44206429, 2915.11182, -0.681973696, 1.50954182e-08, 0.731376648, 1.50955266e-08, 1, -6.56387655e-09, -0.731376648, 6.56412436e-09, -0.681973696),
			["Docks 1"] = CFrame.new(-923, 9.34216881, 1803.43799, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			["Winter Castle"] = CFrame.new(5535.0376, 48.5796394, -6375.84961, 0.866007268, 0, 0.500031412, 0, 1, 0, -0.500031412, 0, 0.866007268),
			Cafe = CFrame.new(-386.327789, 73.0021667, 344.19931, 0.938858271, 1.26722133e-09, 0.344303817, 2.56867807e-08, 1, -7.37240384e-08, -0.344303817, 7.80604807e-08, 0.938858271),
			["Docks 3"] = CFrame.new(-1944, 7.49129057, -2609.80005, 1, 0, 0, 0, 1, 0, 0, 0, 1),
		};
	else
		tbl6 = {
			Jungle = CFrame.new(-1352.59045, 122.948624, -113.580696, 0.702358246, 7.81479841e-08, 0.711823642, 2.63265312e-11, 1, -1.09811573e-07, -0.711823642, 7.71457991e-08, 0.702358246),
			["Pirate Village"] = CFrame.new(-800.602356, 25.2119846, 4110.64111, 0.775123894, 7.56810081e-08, -0.631809294, -1.84923685e-08, 1, 9.70975478e-08, 0.631809294, -6.35789803e-08, 0.775123894),
			Underwater = CFrame.new(61158.2695, 18.852869, 1369.70386, -0.329906553, 1.23319921e-07, -0.944013596, 5.6667556e-08, 1, 1.10829887e-07, 0.944013596, -1.69314376e-08, -0.329906553),
			["Starter Marine"] = CFrame.new(-3105.05518, 209.193359, 2105.82422, -0.90629667, 0, 0.422642112, 0, 1, 0, -0.422642112, 0, -0.90629667),
			Desert = CFrame.new(1326.20837, 89.4871674, 4508.68311, -0.974366426, 0, 0.224966913, 0, 1, 0, -0.224966913, 0, -0.974366426),
			Fountain = CFrame.new(5424.72217, 429.33963, 4410.63721, -0.955808461, 5.38998901e-10, -0.293990165, -4.93329717e-11, 1, 1.99378025e-09, 0.293990165, 1.92017535e-09, -0.955808461),
			Colosseum = CFrame.new(-2149.76074, 134.975784, -3016.86011, -0.80760783, -6.95007074e-08, 0.589719892, -8.26718534e-08, 1, 4.63656447e-09, -0.589719892, -4.50087114e-08, -0.80760783),
			["Middle Town"] = CFrame.new(-712.195251, 9.13201523, 1572.94275, 0.241209447, -2.90473405e-08, 0.970473051, -4.48215687e-09, 1, 3.10451469e-08, -0.970473051, -1.18381953e-08, 0.241209447),
			["Upper Sky"] = CFrame.new(-7936.91943, 5787.26318, -1984.05786, 0.767829299, -3.02630077e-09, -0.640654504, 5.54100232e-08, 1, 6.16855687e-08, 0.640654504, -8.28626696e-08, 0.767829299),
			Sky = CFrame.new(-4816.1626, 717.642273, -2654.36304, -0.890268147, -3.26300409e-08, 0.455436736, -5.39368266e-08, 1, -3.37877886e-08, -0.455436736, -5.46450032e-08, -0.890268147),
			["Starter Island"] = CFrame.new(1034.49548, 105.151573, 1270.51453, 0.976714075, 3.61518548e-09, 0.214545056, 6.83312695e-09, 1, -4.79582098e-08, -0.214545056, 4.83074736e-08, 0.976714075),
			Volcano = CFrame.new(-5524.93506, 61.8017693, 8586.77734, -0.850973129, -3.50060319e-08, 0.525209248, -6.43334133e-08, 1, -3.75849751e-08, -0.525209248, -6.5772312e-08, -0.850973129),
			Prison = CFrame.new(5277.41699, 161.795837, 852.167297, -0.735795438, -2.21320509e-08, -0.677203894, -6.60348265e-09, 1, -2.55067043e-08, 0.677203894, -1.42958125e-08, -0.735795438),
			["Marine Fortress"] = CFrame.new(-5195.10205, 279.622986, 4385.65527, -0.173624292, 1.37113332e-09, 0.984811962, -4.14401624e-09, 1, -2.12287765e-09, -0.984811962, -4.44965975e-09, -0.173624292),
			Snow = CFrame.new(1408.40247, 37.3303413, -1324.09668, 0.173624352, 0, -0.984811962, 0, 1, 0, 0.984811962, 0, 0.173624352),
		};
	end;
	tbl5 = tbl6;
end;
skillCPortal = function()
	local character = localPlayer.Character;
	if not character then return false; end;
	local portalPortal = character:FindFirstChild("Portal-Portal");
	if not portalPortal then
		portalPortal = localPlayer.Backpack:FindFirstChild("Portal-Portal");
		if not portalPortal then return false; end;
	end;
	if portalPortal.Parent ~= character then
		character:FindFirstChildOfClass("Humanoid"):EquipTool(portalPortal);
	end;
	local n7 = os.clock() + 1.5;
	while not ToolSkillList("Portal-Portal") and os.clock() < n7 do
		task.wait(0.05);
	end;
	return Checkcdskill("Portal-Portal", "C") ~= nil;
end;
PortalTo = function(arg)
	EntranceInFlight = true;
	pcall(function()
		local gateway = FindPath(localPlayer, "PlayerGui", "Main", "Gateway");
		for i = 1, 3 do
			if gateway then
				if gateway.Visible then break; end;
				game:GetService("VirtualInputManager"):SendKeyEvent(true, "C", false, game);
				task.wait(0.06);
				game:GetService("VirtualInputManager"):SendKeyEvent(false, "C", false, game);
				local n7 = os.clock() + 1.2;
				repeat
					task.wait(0.1);
				until gateway.Visible or os.clock() > n7;
			else
				return;
			end;
		end;
		if gateway and gateway.Visible then
			local exit = FindPath(gateway, "MainContent", "ScrollingFrame", tostring(arg));
			local _ipairs = ipairs;
			local v18 = typeof(getconnections) == "function" and getconnections or (typeof(get_signal_cons) == "function" and get_signal_cons or nil);
			if not exit or not exit:IsA("GuiButton") then
				exit = FindPath(gateway, "Header", "Exit");
			end;
			if exit and v18 then
				for _, v19 in _ipairs(v18(exit.MouseButton1Click)) do
					if v19.Function then
						pcall(v19.Function);
					else
						pcall(function() v19:Fire(); end);
					end;
				end;
			end;
			local n7 = os.clock() + 5;
			repeat
				task.wait(0.2);
			until (tbl5[arg] and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and (tbl5[arg].Position - localPlayer.Character.HumanoidRootPart.Position).Magnitude < 500) or os.clock() > n7;
		end;
	end);
	EntranceInFlight = false;
end;
task.spawn(function()
	local map = workspace:WaitForChild("Map", 15);
	if not map then return; end;
	local tbl6 = {};
	if game.PlaceId == getgenv().CheckPlaceId3 then
		tbl6 = {
			FindPath(map, "SkyArea1", "PathwayTemple", "Entrance"),
			FindPath(map, "TeleportSpawn", "Entrance"),
			FindPath(map, "TeleportSpawn", "Exit"),
			FindPath(map, "SkyArea2", "PathwayHouse", "Exit"),
		};
	elseif game.PlaceId == getgenv().CheckPlaceId2 then
		tbl6 = {
			FindPath(map, "Dressrosa", "FlamingoExit"),
			FindPath(map, "Dressrosa", "FlamingoEntrance"),
			FindPath(map, "GhostShip", "Teleport"),
			FindPath(map, "GhostShipInterior", "Teleport"),
		};
	end;
	if typeof(getconnections) ~= "function" then return; end;
	for _, v18 in pairs(tbl6) do
		if v18 and v18.Touched then
			for _, v19 in pairs(getconnections(v18.Touched)) do
				pcall(function() v19:Disable(); end);
			end;
		end;
	end;
end);
getgenv().IsPlayerDead = function()
	local char = localPlayer.Character;
	local hum = char and char:FindFirstChildOfClass("Humanoid");
	if not char or not hum or hum.Health == 0 then
		return true;
	end;
end;
poscheckspawn = function(arg)
	local dist = 15000;
	local spawns = FindPath(workspace, "_WorldOrigin", "PlayerSpawns", "Pirates");
	if not spawns then return nil; end;
	local children, v18 = spawns:GetChildren();
	local v19;
	for _, v20 in next, children, v18 do
		if v20:IsA("Model") and v20:FindFirstChild("Part") then
			local v21 = (v20.Part.Position - arg).Magnitude;
			if v21 < dist then
				dist = v21;
				v19 = v20;
			end;
		end;
	end;
	return v19;
end;
TweenSpeed = function()
	local char = localPlayer.Character;
	local attribute = char and char:GetAttribute("SpeedMultiplier");
	if not (attribute and attribute > 1) then return 190; end;
	return 330;
end;
TouchPortalPart = function(arg, arg2)
	if arg2 then
		pcall(function()
			if typeof(firetouchinterest) == "function" then
				firetouchinterest(arg, arg2, 0);
				firetouchinterest(arg, arg2, 1);
			end;
		end);
		pcall(function()
			if typeof(firesignal) == "function" then
				firesignal(arg2.Touched, arg);
			end;
		end);
		pcall(function()
			if typeof(getconnections) == "function" then
				for _, v18 in ipairs(getconnections(arg2.Touched)) do
					if v18.Function then
						v18.Function(arg);
					else
						v18:Fire(arg);
					end;
				end;
			end;
		end);
	end;
end;
HandlePortalBoundary = function(arg, arg2)
	local v18 = arg.Position;
	local map = workspace:FindFirstChild("Map");
	if not map then return false; end;
	local cframe, entrance, vector;
	if game.PlaceId == getgenv().CheckPlaceId3 then
		local flag6 = arg2.X > 50000 and arg2.X < 70000;
		local flag7 = v18.X > 50000;
		if flag7 then
			if flag6 == (v18.X < 70000) then return false; end;
		elseif flag6 == flag7 then
			return false;
		end;
		local teleportSpawn = map:FindFirstChild("TeleportSpawn");
		if flag6 then
			cframe = CFrame.new(4050.31, 5, -1814.12);
			entrance = teleportSpawn and teleportSpawn:FindFirstChild("Entrance");
			vector = Vector3.new(61163.8515625, 11.75, 1819.780029296875);
		elseif v18.Y > 300 and v18.X > 61500 then
			cframe = CFrame.new(61726.28, 528, -1559.27);
			entrance = FindPath(map, "Fishmen", "FishmanCavern", "Entrance");
			vector = nil;
		else
			cframe = CFrame.new(61170.05, 5, 1952.83);
			entrance = teleportSpawn and teleportSpawn:FindFirstChild("Exit");
			vector = Vector3.new(3864.679931640625, 6.7399997711181641, -1926.2099609375);
		end;
	else
		if game.PlaceId ~= getgenv().CheckPlaceId2 then return false; end;
		local flag6 = arg2.Z > 25000 and arg2.X > -2000 and arg2.X < 3000;
		local flag7 = v18.Z > 25000 and v18.X > -2000;
		if flag7 then
			if flag6 == (v18.X < 3000) then return false; end;
		elseif flag6 == flag7 then
			return false;
		end;
		if flag6 then
			cframe = CFrame.new(-6496.89, 89.03, -116.51);
			entrance = FindPath(map, "GhostShip", "Teleport");
			vector = Vector3.new(923.21002197265625, 126.97000122070312, 32852.828125);
		else
			cframe = CFrame.new(920.48, 154.9, 32838.96);
			entrance = FindPath(map, "GhostShipInterior", "Teleport");
			vector = Vector3.new(-6508.5498046875, 89.029998779296875, -132.83999633789062);
		end;
	end;
	if (v18 - cframe.Position).Magnitude > 25 then
		toTarget(v18, cframe.Position, cframe);
		return true;
	end;
	EntranceInFlight = true;
	if getgenv().Tween then
		getgenv().Tween:Pause();
		getgenv().Tween:Cancel();
	end;
	TouchPortalPart(arg, entrance);
	if vector then
		pcall(function()
			game.ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", vector);
		end);
	end;
	task.wait(1.5);
	EntranceInFlight = false;
	return true;
end;
HandleSubmergedBoundary = function(arg, arg2)
	local flag6 = game.PlaceId == getgenv().CheckPlaceId and FindPath(workspace, "_WorldOrigin", "Locations", "Submerged Island");
	if not flag6 then return false; end;
	local v18 = flag6:FindFirstChild("Mesh");
	if not (flag6:IsA("BasePart") and v18 and v18:IsA("DataModelMesh")) then return false; end;
	local n7 = v18.Scale.X / 2 + 8;
	local flag7 = (arg2 - flag6.Position).Magnitude <= n7;
	if flag7 == ((arg.Position - flag6.Position).Magnitude <= n7) then return false; end;
	local cframe = flag7 and CFrame.new(-16269.4082, 23.9799957, 1371.66235, -0.999388933, 0, -0.0349550731, 0, 1, 0, 0.0349550731, 0, -0.999388933) or CFrame.new(11427.9189, -2156.36401, 9726.24023, -0.929097056, -7.17796156e-34, 0.369835705, -7.17796156e-34, 1, 1.37611875e-34, -0.369835705, -1.37611875e-34, -0.929097056);
	if (cframe.Position - arg.Position).Magnitude >= 8 then
		toTarget(arg.Position, cframe.Position, cframe);
	else
		EntranceInFlight = true;
		if getgenv().Tween then
			getgenv().Tween:Pause();
			getgenv().Tween:Cancel();
		end;
		pcall(function()
			local net = game.ReplicatedStorage.Modules.Net;
			if flag7 then
				net:FindFirstChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland");
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetLastSpawnPoint", "SubmergedIsland");
			else
				local str7 = "RF/SubmarineTransportation";
				net:FindFirstChild(str7):InvokeServer("GetAvailableLocations");
				net:FindFirstChild(str7):InvokeServer("InitiateTeleport", "Tiki Outpost");
			end;
		end);
		EntranceInFlight = false;
	end;
	return true;
end;
PlayMove = function(arg)
	local humanoidRootPart = localPlayer.Character.HumanoidRootPart;
	local v18 = getgenv().Tween;
	local tbl6;
	if v18 then
		if v18.Alive then
			if v18.Root ~= humanoidRootPart then
				v18.Alive = false;
			else
				if os.clock() - v18.LastStep < 0.5 then
					v18.Target = arg;
					return v18;
				end;
				v18.Alive = false;
				tbl6 = {
					Target = arg,
					Root = humanoidRootPart,
					Alive = true,
					LastStep = os.clock(),
					Pause = function(arg2)
						arg2.Alive = false;
					end,
				};
				tbl6.Cancel = tbl6.Pause;
				getgenv().Tween = tbl6;
				task.spawn(function()
					pcall(function()
						local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
						while tbl6.Alive do
							local result5 = game:GetService("RunService").Heartbeat:Wait();
							tbl6.LastStep = os.clock();
							if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
								break;
							end;
							local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
							local n7 = TweenSpeed() * result5;
							if v19 <= n7 then
								humanoidRootPart.CFrame = tbl6.Target;
								break;
							end;
							humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
						end;
					end);
					tbl6.Alive = false;
					if getgenv().Tween == tbl6 then
						getgenv().Tween = nil;
					end;
				end);
				return tbl6;
			end;
		else
			v18.Alive = false;
			tbl6 = {
				Target = arg,
				Root = humanoidRootPart,
				Alive = true,
				LastStep = os.clock(),
				Pause = function(arg2)
					arg2.Alive = false;
				end,
			};
			tbl6.Cancel = tbl6.Pause;
			getgenv().Tween = tbl6;
			task.spawn(function()
				pcall(function()
					local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
					while tbl6.Alive do
						local result5 = game:GetService("RunService").Heartbeat:Wait();
						tbl6.LastStep = os.clock();
						if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
							break;
						end;
						local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
						local n7 = TweenSpeed() * result5;
						if v19 <= n7 then
							humanoidRootPart.CFrame = tbl6.Target;
							break;
						end;
						humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
					end;
				end);
				tbl6.Alive = false;
				if getgenv().Tween == tbl6 then
					getgenv().Tween = nil;
				end;
			end);
			return tbl6;
		end;
	end;
	tbl6 = {
		Target = arg,
		Root = humanoidRootPart,
		Alive = true,
		LastStep = os.clock(),
		Pause = function(arg2)
			arg2.Alive = false;
		end,
	};
	tbl6.Cancel = tbl6.Pause;
	getgenv().Tween = tbl6;
	task.spawn(function()
		pcall(function()
			local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
			while tbl6.Alive do
				local result5 = game:GetService("RunService").Heartbeat:Wait();
				tbl6.LastStep = os.clock();
				if humanoidRootPart.Parent ~= localPlayer.Character or not humanoid or humanoid.Health <= 0 or humanoidRootPart.Anchored then
					break;
				end;
				local v19 = (tbl6.Target.Position - humanoidRootPart.Position).Magnitude;
				local n7 = TweenSpeed() * result5;
				if v19 <= n7 then
					humanoidRootPart.CFrame = tbl6.Target;
					break;
				end;
				humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(tbl6.Target, n7 / v19);
			end;
		end);
		tbl6.Alive = false;
		if getgenv().Tween == tbl6 then
			getgenv().Tween = nil;
		end;
	end);
	return tbl6;
end;
toTarget = function(arg, arg2, arg3)
	if EntranceInFlight or getgenv().IsPlayerDead() or not localPlayer.Character:FindFirstChild("HumanoidRootPart") then
		return;
	end;
	local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid");
	if humanoid and humanoid.Sit then
		if getgenv().Tween then
			getgenv().Tween:Pause();
			getgenv().Tween:Cancel();
		end;
		task.wait(0.1);
		getgenv().noclip = false;
		game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game);
		task.wait();
		game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game);
		task.wait(0.1);
		if localPlayer.Character.HumanoidRootPart:FindFirstChild("EffectsSY") then
			localPlayer.Character.HumanoidRootPart.EffectsSY:Destroy();
		end;
		humanoid.Jump = true;
		task.wait(0.1);
		localPlayer.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0);
		return;
	end;
	TweenInfo.new((arg2 - arg).Magnitude / 150, Enum.EasingStyle.Quad);
	if game.PlaceId == getgenv().CheckPlaceId
		and (arg2 - Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859)).Magnitude > 3000
		and (Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859) - localPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3000
	then
		getgenv().noclip = true;
		PlayMove(CFrame.new(28609.392578125, 14896.533203125, 106.42165374755859));
		if (Vector3.new(28609.392578125, 14896.533203125, 106.42165374755859) - localPlayer.Character.HumanoidRootPart.Position).Magnitude >= 8 then
			game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "Check");
			game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("RaceV4Progress", "TeleportBack");
			if getgenv().Tween then
				getgenv().Tween:Pause();
				getgenv().Tween:Cancel();
			end;
		end;
	elseif not HandleSubmergedBoundary(localPlayer.Character.HumanoidRootPart, arg2) then
		if tbl5 and getgenv().Setting["Use Portal Teleport"] and game.Players.LocalPlayer.Data.DevilFruit.Value == "Portal-Portal" then
			local portalPortal = game.Players.LocalPlayer.Character:FindFirstChild("Portal-Portal") or game.Players.LocalPlayer.Backpack:FindFirstChild("Portal-Portal");
			local v18;
			for k, v19 in pairs(tbl5) do
				if (arg2 - v19.Position).Magnitude <= 3000 and (arg2 - localPlayer.Character.HumanoidRootPart.Position).Magnitude >= 3000
				then
					v18 = k;
					break;
				end;
			end;
			if v18 and portalPortal and portalPortal.Level.Value >= 200 and skillCPortal() then
				getgenv().noclip = true;
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				PortalTo(v18);
				return;
			end;
		end;
		if not HandlePortalBoundary(localPlayer.Character.HumanoidRootPart, arg2) then
			if game.PlaceId == getgenv().CheckPlaceId and FindPath(workspace, "Map", "CakeLoaf", "BigMirror", "Main")
				and (Vector3.new(-1990.672607421875, 4532.9755859375, -14973.6748046875) - arg2).Magnitude <= 1000
				and (Vector3.new(-1990.672607421875, 4532.9755859375, -14973.6748046875) - localPlayer.Character.HumanoidRootPart.Position).Magnitude > 1000
			then
				getgenv().noclip = true;
				PlayMove(workspace.Map.CakeLoaf.BigMirror.Main.CFrame);
			elseif game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") and localPlayer.Character.Humanoid.Health > 0 then
				if (Vector3.new(0, localPlayer.Character:FindFirstChild("HumanoidRootPart").Position.Y, 0) - Vector3.new(0, -60, 0)).Magnitude <= 60 then
					localPlayer.Character.HumanoidRootPart.CFrame = localPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 20, 0);
				end;
				PlayMove(arg3);
				getgenv().noclip = true;
			end;
		end;
	end;
end;
CreateTweenFloat = function()
	local char = localPlayer.Character;
	local hrp = char and char:FindFirstChild("HumanoidRootPart");
	if hrp and not hrp:FindFirstChild("EffectsSY") then
		local bodyVelocity = Instance.new("BodyVelocity");
		bodyVelocity.Parent = hrp;
		bodyVelocity.Name = "EffectsSY";
		bodyVelocity.MaxForce = Vector3.new(0, 100000, 0);
		bodyVelocity.Velocity = Vector3.new(0, 0, 0);
	end;
end;
local localPlayer2 = game:GetService("Players").LocalPlayer;
if getgenv().__BF_BOUNTY_NOCLIP_CONN then
	pcall(function() getgenv().__BF_BOUNTY_NOCLIP_CONN:Disconnect(); end);
end;
getgenv().__BF_BOUNTY_NOCLIP_CONN = game:GetService("RunService").RenderStepped:Connect(function()
	local char = localPlayer2.Character;
	if getgenv().noclip and char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChildOfClass("Humanoid") then
		local descendants, v18 = char:GetDescendants();
		for _, v19 in next, descendants, v18 do
			if (v19:IsA("Part") or v19:IsA("MeshPart")) and v19.CanCollide then
				v19.CanCollide = false;
			end;
		end;
	end;
end);
if getgenv().__BF_BOUNTY_FLOAT_CONN then
	pcall(function() getgenv().__BF_BOUNTY_FLOAT_CONN:Disconnect(); end);
end;
getgenv().__BF_BOUNTY_FLOAT_CONN = game:GetService("RunService").RenderStepped:Connect(function()
	local char = localPlayer.Character;
	local hum = char and char:FindFirstChildOfClass("Humanoid");
	if getgenv().noclip and hum and hum.Health ~= 0 then
		CreateTweenFloat();
	end;
end);
checkattackplayuer = function(arg)
	local notifications = FindPath(game:GetService("Players").LocalPlayer, "PlayerGui", "Notifications");
	if not notifications then return false; end;
	for _, descendant in pairs(notifications:GetDescendants()) do
		if descendant:IsA("TextLabel") and string.find(descendant.Text, "attack") then
			if not descendant:FindFirstChild(arg.Name) then
				local textBox = Instance.new("TextBox");
				textBox.Parent = descendant.Parent;
				textBox.Name = arg.Name;
				descendant:Destroy();
				return true;
			end;
		end;
	end;
end;
getgenv().numberMacro = 1;
ToolSkillCache = { Lists = {} };
ToolSkillList = function(arg)
	local character = localPlayer.Character;
	if ToolSkillCache.Character ~= character then
		ToolSkillCache = { Character = character, Lists = {} };
	end;
	local v18 = FindPath(game:GetService("ReplicatedStorage"), "Controllers", "ToolSkills");
	if v18 then
		local v19 = RequireGame(v18);
		if v19 then
			local v20 = v19._build;
			if v20 and v20.Binding and v20.Tool and v20.Tool.Parent == character then
				ToolSkillCache.Lists[v20.Tool.Name] = v20.Binding.Skills;
			end;
		end;
	end;
	return arg and ToolSkillCache.Lists[arg];
end;
Checkcdskill = function(arg, arg2)
	for _, v18 in ipairs(ToolSkillList(arg) or {}) do
		if v18.Key == arg2 then
			return not v18.IsLocked and (not v18.ReadCooldown or v18.ReadCooldown() <= 0) and arg2 or nil;
		end;
	end;
end;
NameWeapon = function(arg)
	local v19;
	local bp = game.Players.LocalPlayer:FindFirstChild("Backpack");
	if bp then
		local children, v18 = bp:GetChildren();
		for _, v20 in next, children, v18 do
			if v20:IsA("Tool") and v20.ToolTip == arg then
				v19 = v20.Name;
			end;
		end;
	end;
	local char = game.Players.LocalPlayer.Character;
	if char then
		local children2, v20 = char:GetChildren();
		for _, v21 in next, children2, v20 do
			if v21:IsA("Tool") and v21.ToolTip == arg then
				v19 = v21.Name;
			end;
		end;
	end;
	return v19;
end;
equipwp = function(arg)
	local wName = arg and NameWeapon(arg);
	if wName then
		local character = game.Players.LocalPlayer.Character;
		local hum = character and character:FindFirstChildOfClass("Humanoid");
		local bp = game.Players.LocalPlayer:FindFirstChild("Backpack");
		local tool = bp and bp:FindFirstChild(wName);
		if character and hum and tool and not (character:FindFirstChild(wName) or hum.Sit) then
			hum:EquipTool(tool);
		end;
	end;
end;
checkskill = function(arg, arg2)
	return Checkcdskill(NameWeapon(arg2), arg);
end;
LoadToolSkills = function(arg, arg2)
	equipwp(arg);
	local v18 = os.clock();
	while not ToolSkillList(arg2) and os.clock() - v18 < 1 do
		task.wait();
	end;
end;
getSkill = function()
	local v18 = math.huge;
	local v19, v20, v21;
	local weapons = (getgenv().Setting and getgenv().Setting.Weapons) or {};
	for k, v22 in next, weapons, nil do
		local v23 = v22.Enable and NameWeapon(k);
		for k2, v24 in next, v23 and v22.Skills or {}, nil do
			if v24.Enable and v24.Number == getgenv().numberMacro then
				if ToolSkillList(v23) then
					if Checkcdskill(v23, k2) then
						v18 = v24.Number;
						v20 = v24.HoldTime;
						v19 = k;
						v21 = k2;
					end;
				else
					LoadToolSkills(k, v23);
				end;
			end;
		end;
	end;
	return v18, v19, v20, v21;
end;
getgenv().getHighestNumber = function()
	local n7 = 0;
	local weapons = (getgenv().Setting and getgenv().Setting.Weapons) or {};
	for _, v18 in next, weapons, nil do
		if v18.Enable then
			for _, v19 in next, v18.Skills, nil do
				if v19.Enable and n7 < v19.Number then
					n7 = v19.Number;
				end;
			end;
		end;
	end;
	return n7;
end;
ModuleCache = {};
RequireGame = function(arg)
	if ModuleCache[arg] then return ModuleCache[arg]; end;
	local flag6 = typeof(getthreadidentity) == "function" and typeof(setthreadidentity) == "function";
	local flag7;
	if flag6 then
		flag7 = getthreadidentity();
		pcall(setthreadidentity, 2);
	else
		flag7 = false;
	end;
	local ok3, result5 = pcall(require, arg);
	if flag6 then
		pcall(setthreadidentity, flag7);
	end;
	ModuleCache[arg] = ok3 and result5 or nil;
	return ModuleCache[arg];
end;
GetInventory = function()
	local tbl6 = {};
	local v18 = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("ItemReplicationService"));
	local v19 = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("ItemConfig"));
	if not v18 or not v19 then return tbl6; end;
	local items, iterState, iterInit = v18:GetItems(v18.KEYS.QUANTITY);
	local function processItem(v20)
		local ok3, result5 = pcall(function()
			return v19.match(v20.ItemId):unwrap();
		end);
		if v20.Value and v20.Value > 0 and ok3 and result5 and result5.Display then
			local n7 = #tbl6 + 1;
			local tbl7 = {};
			if not result5.Index then
				tbl7.Name = result5.Display.Name;
				tbl7.Type = result5.Display.Category;
				tbl6[n7] = tbl7;
			else
				tbl7.Name = result5.Index.StorageKey or result5.Display.Name;
				tbl7.Type = result5.Display.Category;
				tbl6[n7] = tbl7;
			end;
		end;
	end;
	if type(items) == "table" then
		for _, v20 in pairs(items) do
			processItem(v20);
		end;
	elseif type(items) == "function" then
		for _, v20 in items, iterState, iterInit do
			processItem(v20);
		end;
	end;
	return tbl6;
end;
task.spawn(function()
	local tbl6 = {};
	local tbl7 = { Melee = "Click Melee", Sword = "Click Sword", Gun = "Click Gun" };
	local tbl8 = { Melee = "Fighting Style", Sword = "Sword", Gun = "Gun" };
	while task.wait(1) do
		pcall(function()
			if getgenv().IsPlayerDead() then return; end;
			local tbl9 = getgenv().Setting["Equip Weapon"] or {};
			for k, v18 in pairs(tbl7) do
				local v19 = (getgenv().Setting.Weapons[k] or {}).Enable or getgenv().Setting["Method Click"][v18];
				local flag6 = tbl9.Enabled and tbl9[k] and tbl9[k].Enabled and tbl9[k]["Name Weapon"] ~= "" and tbl9[k]["Name Weapon"];
				local v20 = NameWeapon(k);
				if v19 and os.clock() >= (tbl6[k] or 0) then
					local needLoad = false;
					if flag6 then
						needLoad = (v20 ~= flag6);
					else
						needLoad = (not v20);
					end;
					if needLoad then
						tbl6[k] = os.clock() + 5;
						for _, v21 in ipairs(not flag6 and GetInventory() or {}) do
							if v21.Type == tbl8[k] then
								flag6 = v21.Name;
								break;
							end;
						end;
						if flag6 then
							local rem = FindPath(game:GetService("ReplicatedStorage"), "Remotes", "CommF_");
							if rem then
								rem:InvokeServer("LoadItem", flag6);
							end;
						end;
					end;
				end;
			end;
		end);
	end;
end);
local tbl6 = getgenv().Setting["Ignore Devil Fruit"] or {};
checkraidbounty = function(arg)
	local locs = FindPath(workspace, "_WorldOrigin", "Locations");
	if not locs or not arg or not arg:FindFirstChild("HumanoidRootPart") then return false; end;
	for _, child in pairs(locs:GetChildren()) do
		if string.find(child.Name, "Island") and locs:FindFirstChild(child.Name)
			and (child.Position - arg.HumanoidRootPart.Position).Magnitude <= 1000
		then
			return true;
		end;
	end;
	return false;
end;
checksafezone = function(arg)
	local safeZones = FindPath(workspace, "_WorldOrigin", "SafeZones");
	if not safeZones or not arg or not arg:FindFirstChild("HumanoidRootPart") or not arg:FindFirstChildOfClass("Humanoid") then return false; end;
	local hum = arg:FindFirstChildOfClass("Humanoid");
	for _, child in pairs(safeZones:GetChildren()) do
		if child:IsA("Part")
			and (child.Position - arg.HumanoidRootPart.Position).Magnitude <= (child:FindFirstChildOfClass("SpecialMesh") and child:FindFirstChildOfClass("SpecialMesh").Scale.X or child.Size.X) / 2
			and hum.Health / hum.MaxHealth >= 0.9
		then
			return true;
		end;
	end;
	return false;
end;
getgenv().tableblacklistplayer = {};
ValidPvpTarget = function(arg)
	local playerFromCharacter = game.Players:GetPlayerFromCharacter(arg);
	local myLevel = FindPath(localPlayer, "Data", "Level");
	local theirLevel = playerFromCharacter and FindPath(playerFromCharacter, "Data", "Level");
	if not playerFromCharacter or playerFromCharacter == localPlayer or playerFromCharacter:GetAttribute("PvpDisabled")
		or (localPlayer.Team == game.Teams.Marines and playerFromCharacter.Team == localPlayer.Team)
		or math.abs((theirLevel and theirLevel.Value or 0) - (myLevel and myLevel.Value or 0)) >= 525
	then
		return false;
	end;
	for _, v18 in ipairs(game:GetService("CollectionService"):GetTagged("PvpSessionComponent")) do
		local v19 = v18:FindFirstChild("pvpArenaPointer");
		if v19 and v19.Value and (v18:IsDescendantOf(playerFromCharacter) or v18:IsDescendantOf(arg)) then
			return false;
		end;
	end;
	local flag6 = arg:FindFirstChild("HumanoidRootPart");
	if flag6 then
		flag6 = flag6.Position.Y > -1000;
		if flag6 then
			local v18 = arg:FindFirstChildWhichIsA("ForceField");
			flag6 = not v18;
			if not v18 then return not arg:FindFirstChild("TempSafeZone"); end;
		end;
	end;
	return flag6;
end;
ClosestPlayerFarmBounty = function()
	if localPlayer.Character then
		local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
		local chars = workspace:FindFirstChild("Characters");
		if humanoidRootPart and chars then
			local n7 = 25000;
			local v18;
			for _, child in pairs(chars:GetChildren()) do
				if child:IsA("Model") and child.Name ~= localPlayer.Name then
					local v19 = child.Name;
					if not table.find(getgenv().tableblacklistplayer, v19) and game.Players:FindFirstChild(child.Name)
						and child:FindFirstChild("HumanoidRootPart") and ValidPvpTarget(child)
						and not table.find(tbl6, (FindPath(game.Players, child.Name, "Data", "DevilFruit") or {}).Value)
					then
						local v20 = (child.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude;
						if v20 < n7 then
							n7 = v20;
							v18 = child;
						end;
					end;
				end;
			end;
			return v18;
		end;
	end;
	return nil;
end;
getgenv().Checkcdallskill = function(arg)
	local n7 = 0;
	local weapons = (getgenv().Setting and getgenv().Setting.Weapons) or {};
	for k, v18 in next, weapons, nil do
		local v19 = v18.Enable and NameWeapon(k);
		for k2, v20 in next, v19 and v18.Skills or {}, nil do
			if v20.Enable then
				if ToolSkillList(v19) then
					if Checkcdskill(v19, k2) then
						if getgenv().Setting["Method Use Skill"]["Use Number"] then
							if getgenv().Setting["Use random skill if player target low health"].Enabled then
								local hum = arg and arg:FindFirstChildOfClass("Humanoid");
								local v21 = hum and hum.Health or math.huge;
								if getgenv().Setting["Use random skill if player target low health"]["Low Health"] > v21 then
									return k, k2;
								end;
							end;
							n7 = n7 + 1;
						else
							return k, k2;
						end;
					end;
				else
					LoadToolSkills(k, v19);
					return n7;
				end;
			end;
		end;
	end;
	return n7;
end;
SpamRandomSkill = function(arg)
	local v18, v19 = getgenv().Checkcdallskill(arg);
	if v18 and v19 then
		getgenv().CanuseskillMacro = true;
		if arg and arg:FindFirstChild("HumanoidRootPart") and localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
			equipwp(v18);
			local v20 = checkskill(v19, v18);
			if v20 then
				task.wait(0.1);
				game:GetService("VirtualInputManager"):SendKeyEvent(true, v20, false, game);
				local now = tick();
				repeat
					task.wait();
				until getgenv().Setting.Weapons[v18].Skills[v20].HoldTime + 0.11 <= tick() - now;
				game:GetService("VirtualInputManager"):SendKeyEvent(false, v20, false, game);
			end;
		end;
	else
		getgenv().CanuseskillMacro = false;
	end;
end;
SpamLast = 0;
SpamAllSkill = function(arg)
	local flag6 = false;
	for k, v18 in next, getgenv().Setting.Weapons, nil do
		local v19 = v18.Enable and NameWeapon(k);
		for k2, v20 in next, v19 and v18.Skills or {}, nil do
			if v20.Enable and not ToolSkillList(v19) then
				LoadToolSkills(k, v19);
				flag6 = true;
			elseif v20.Enable and Checkcdskill(v19, k2) then
				flag6 = true;
				if arg and arg:FindFirstChild("HumanoidRootPart") and localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
					if localPlayer.Character and not localPlayer.Character:FindFirstChild(v19) then
						task.wait(math.max(0, 0.15 - (os.clock() - SpamLast)));
						equipwp(k);
						local v21 = os.clock();
						repeat
							task.wait();
						until (localPlayer.Character and localPlayer.Character:FindFirstChild(v19)) or os.clock() - v21 > 1;
						task.wait(0.1);
					end;
					game:GetService("VirtualInputManager"):SendKeyEvent(true, k2, false, game);
					game:GetService("VirtualInputManager"):SendKeyEvent(false, k2, false, game);
					SpamLast = os.clock();
				end;
			end;
		end;
	end;
	getgenv().CanuseskillMacro = flag6;
end;
getgenv().CanuseskillMacro = true;
UseMacro = function(arg)
	local char = localPlayer.Character;
	local hum = char and char:FindFirstChildOfClass("Humanoid");
	if hum and hum.Health <= 0 then
		getgenv().numberMacro = 1;
	end;
	local v18, v19, v20, v21 = getSkill();
	if v18 and v19 and v20 and v21 then
		getgenv().CanuseskillMacro = true;
		if arg and arg:FindFirstChild("HumanoidRootPart") and localPlayer:DistanceFromCharacter(arg.HumanoidRootPart.Position) <= 100 then
			equipwp(v19);
			local wName = NameWeapon(v19);
			if char and wName and char:FindFirstChild(wName) then
				task.wait(0.1);
				game:GetService("VirtualInputManager"):SendKeyEvent(true, v21, false, game);
				local now = tick();
				repeat
					task.wait();
				until v20 <= tick() - now or (hum and hum.Health <= 0);
				game:GetService("VirtualInputManager"):SendKeyEvent(false, v21, false, game);
				local now2 = tick();
				repeat
					task.wait();
				until not checkskill(v21, v19) or tick() - now2 > 1 or (hum and hum.Health <= 0);
				if not checkskill(v21, v19) then
					getgenv().numberMacro = (getgenv().numberMacro or 1) + 1;
				end;
			end;
		end;
	elseif (getgenv().numberMacro or 1) < getgenv().getHighestNumber() then
		getgenv().CanuseskillMacro = false;
	else
		getgenv().numberMacro = 1;
		getgenv().CanuseskillMacro = true;
	end;
end;
local Mouse = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("Mouse"));
GetPlayerHunt = function()
	if not getgenv().Hopserver then
		local v18 = ClosestPlayerFarmBounty();
		if v18 then
			local now = tick();
			local n7 = tonumber(getgenv().Setting["Aim Prediction"]) or 0.5;
			if n7 == 0 then n7 = 0.5; end;
			getgenv().TartgetPlayer = v18;
			fn17(v18.Name);
			local v19;
			pcall(function()
				repeat
					task.wait();
					if localPlayer.Character then
						local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart");
						if humanoidRootPart and v18:FindFirstChild("HumanoidRootPart")
							and (v18.HumanoidRootPart.Position - humanoidRootPart.Position).Magnitude > 1000
						then
							now = tick();
						end;
					end;
					local tHrp = v18:FindFirstChild("HumanoidRootPart");
					local tHum = v18:FindFirstChildOfClass("Humanoid");
					if not tHrp or not tHum then break; end;
					local vel = tHrp.AssemblyLinearVelocity or tHrp.Velocity;
					getgenv().CFrameAimbot = CFrame.new(tHrp.CFrame.Position, tHrp.Position + vel / n7);
					if Mouse then
						Mouse.Hit = tHrp.CFrame;
						Mouse.Target = v18;
					end;
					v19 = math.floor(tHum.Health);
					fn17(v18.Name .. " " .. v19 .. " Health " .. "Distance " .. math.floor(localPlayer:DistanceFromCharacter(tHrp.Position)));
				until not v18 or not v18.Parent or not v18:FindFirstChildOfClass("Humanoid") or v18.Humanoid.Health <= 0 or checksafezone(v18) or checkraidbounty(v18) or tick() - now >= 120 or (tick() - now >= 20 and v18.Humanoid.Health / v18.Humanoid.MaxHealth >= 0.9) or checkattackplayuer(v18) or getgenv().SkipPlayer or not ValidPvpTarget(v18);
			end);
			getgenv().SkipPlayer = false;
			getgenv().TartgetPlayer = nil;
			table.insert(getgenv().tableblacklistplayer, v18.Name);
		end;
	end;
end;
task.spawn(function()
	while task.wait() do
		local ok3, result5 = pcall(function()
			local v18 = getgenv().TartgetPlayer;
			if v18 and not getgenv().Setting["Use Skill Fast"] then
				local tHum = v18:FindFirstChildOfClass("Humanoid");
				if not tHum then return; end;
				if not getgenv().Setting["Method Use Skill"]["Use Number"]
					or (not getgenv().Setting["Use random skill if player target low health"].Enabled or tHum.Health < getgenv().Setting["Use random skill if player target low health"]["Low Health"]) and getgenv().Setting["Use random skill if player target low health"].Enabled
				then
					getgenv().numberMacro = 1;
					SpamRandomSkill(v18);
				else
					UseMacro(v18);
				end;
			end;
		end);
		if not ok3 and result5 then
			print(result5);
		end;
	end;
end);
task.spawn(function()
	while task.wait() do
		if getgenv().Setting["Use Skill Fast"] and getgenv().TartgetPlayer then
			pcall(SpamAllSkill, getgenv().TartgetPlayer);
		end;
	end;
end);
task.spawn(function()
	while task.wait() do
		pcall(function()
			local ok3, result5 = pcall(function()
				GetPlayerHunt();
			end);
			if not ok3 and result5 then
				print(result5);
			end;
		end);
	end;
end);
local v18;
hasCooldownChanged = function(arg)
	local v19 = arg:GetAttributes();
	if not v18 then
		v18 = arg:GetAttributes();
	end;
	for k, v20 in next, v19, nil do
		if string.find(k, "GunCooldown") or string.find(k, "MeleeCooldown") or string.find(k, "SwordCooldown")
			or string.find(k, "BloxFruitCooldown")
		then
			if v20 > 0 and v18[k] ~= v20 then
				v18 = v19;
				return true;
			end;
		end;
	end;
	return false;
end;
local Starthop1 = false;
task.spawn(function()
	while task.wait() do
		pcall(function()
			if Starthop1 then return; end;
			local v19 = getgenv().TartgetPlayer;
			local char = localPlayer.Character;
			local hrp = char and char:FindFirstChild("HumanoidRootPart");
			local hum = char and char:FindFirstChildOfClass("Humanoid");
			if not hrp or not hum then return; end;
			local worldOrigin = workspace:FindFirstChild("_WorldOrigin");
			local vArena = worldOrigin and worldOrigin:FindFirstChild("VArenaDimension");
			if vArena and vArena:FindFirstChild("PortalEye") then
				SafeZone = true;
				local portalEye = vArena.PortalEye;
				repeat
					task.wait();
					local c = localPlayer.Character;
					local h = c and c:FindFirstChild("HumanoidRootPart");
					local hm = c and c:FindFirstChildOfClass("Humanoid");
					if not h or not hm or hm.Health == 0 then break; end;
					toTarget(h.Position, portalEye.Position, portalEye.CFrame);
				until not (worldOrigin:FindFirstChild("VArenaDimension") and v19 and v19.Parent);
				SafeZone = false;
			end;
			if getgenv().Setting.SafeZone.Enable then
				local health = hum.Health;
				if getgenv().Setting.SafeZone.LowHealth < health or SafeZone then
					local health2 = hum.Health;
					if getgenv().Setting.SafeZone.MaxHealth <= health2 and SafeZone then
						SafeZone = false;
					end;
				else
					SafeZone = true;
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					hrp.CFrame = hrp.CFrame + Vector3.new(0, 140, 0);
				end;
				if SafeZone and v19 and v19:FindFirstChild("HumanoidRootPart") then
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(hrp.Position, v20, v21 * CFrame.new(0, getgenv().Setting.SafeZone["Teleport Y"], 0));
					return;
				end;
			end;
			if getgenv().Setting["Dodge Skill Player"] and v19 and v19:FindFirstChild("HumanoidRootPart") and hasCooldownChanged(v19) then
				SafeZone = true;
				local now = tick();
				while true do
					task.wait();
					local c = localPlayer.Character;
					local h = c and c:FindFirstChild("HumanoidRootPart");
					if not h or not v19.Parent or not v19:FindFirstChild("HumanoidRootPart") then
						SafeZone = false;
						return;
					end;
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(h.Position, v20, v21 * CFrame.new(0, 0, 200));
					if tick() - now >= 0.5 then
						SafeZone = false;
						return;
					end;
				end;
			end;
		end);
	end;
end);
task.spawn(function()
	while task.wait() do
		local ok3, result5 = pcall(function()
			if getgenv().IsPlayerDead() or SafeZone then return; end;
			local v19 = getgenv().TartgetPlayer;
			local char = localPlayer.Character;
			local hum = char and char:FindFirstChildOfClass("Humanoid");
			local hrp = char and char:FindFirstChild("HumanoidRootPart");
			if not (v19 and v19:FindFirstChild("HumanoidRootPart") and getgenv().CanuseskillMacro and hum and hum.Health > 0 and hrp) then
				return;
			end;
			local stun = char:FindFirstChild("Stun");
			if stun and stun.Value ~= 0 then
				if stun.Value >= 0.4 then
					local now = tick();
					repeat
						task.wait();
						if not localPlayer.Character or not localPlayer.Character:FindFirstChild("HumanoidRootPart") or not v19:FindFirstChild("HumanoidRootPart") then break; end;
						local v20 = v19.HumanoidRootPart.Position;
						local v21 = v19.HumanoidRootPart.CFrame;
						toTarget(localPlayer.Character.HumanoidRootPart.Position, v20, v21 * CFrame.new(0, 150, 50));
					until tick() - now >= 2;
				end;
			elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				getgenv().noclip = true;
				local gunName = NameWeapon("Gun");
				if gunName and char:FindFirstChild(gunName) then
					hrp.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 25, 5);
				else
					hrp.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
				end;
			else
				local v20 = v19.HumanoidRootPart.Position;
				local v21 = v19.HumanoidRootPart.CFrame;
				toTarget(hrp.Position, v20, v21 * CFrame.new(0, 0, 7));
			end;
		end);
		if not ok3 and result5 then
			print(result5);
		end;
	end;
end);
CDGun = function()
	local gunName = NameWeapon("Gun");
	if not gunName then return 0; end;
	local gun = (localPlayer.Character and localPlayer.Character:FindFirstChild(gunName))
		or (localPlayer:FindFirstChild("Backpack") and localPlayer.Backpack:FindFirstChild(gunName));
	local cd = gun and gun:FindFirstChild("Cooldown");
	return cd and cd.Value or 0;
end;
GetGunValidator = function(arg)
	if typeof(getupvalues) ~= "function" or not debug or typeof(debug.setupvalue) ~= "function" then
		error("Dragonstorm: getupvalues/setupvalue unavailable");
	end;
	local v19 = getupvalues(arg);
	local n7;
	for k, v20 in pairs(v19) do
		if v20 == 0x10000000000 then
			n7 = k - 2;
			break;
		end;
	end;
	if not n7 then
		error("Dragonstorm: shot code not found");
	end;
	local v20 = v19[n7 - 3];
	local v21 = v19[n7 - 2];
	local v22 = v19[n7 + 1];
	local v23 = v19[n7 + 2];
	local n8 = v19[n7 + 3] + 1;
	local n9 = ((v19[n7 - 1] * v21 + v20 * v19[n7]) % v22 * v22 + v20 * v21) % v23;
	local v24 = math.floor(n9 / v22);
	debug.setupvalue(arg, n7 - 1, v24);
	debug.setupvalue(arg, n7 - 3, n9 - v24 * v22);
	debug.setupvalue(arg, n7 + 3, n8);
	return math.floor(n9 / v23 * 0xFFFFFF), n8;
end;
ShootGunGeneric = function(arg, arg2, arg3)
	if typeof(getthreadidentity) == "function" and typeof(setthreadidentity) == "function" then
		local ok3, result5 = pcall(getthreadidentity);
		if ok3 and result5 then
			pcall(function()
				setthreadidentity(2);
				arg(arg2, arg3);
			end);
			pcall(setthreadidentity, result5);
			return;
		end;
	end;
	pcall(arg, arg2, arg3);
end;
ShootM1 = function(arg)
	task.spawn(function()
		pcall(function()
			local character = localPlayer.Character;
			local v19 = NameWeapon("Gun");
			local child, v20;
			if character then
				if v19 then
					child = character:FindFirstChild(v19);
					if not arg then
						v20 = arg;
					end;
				else
					child = v19;
				end;
			else
				child = character;
			end;
			if (not character or not v19) and not arg then return; end;
			if arg then
				v20 = arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart;
			end;
			local combatUtil = RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil);
			if not child or not v20 or not combatUtil or combatUtil:IsGunReloading(child) then
				return;
			end;
			local combatCtrl = RequireGame(game:GetService("ReplicatedStorage").Controllers.CombatController);
			if not combatCtrl or typeof(getupvalues) ~= "function" then return; end;
			local v21 = getupvalues(combatCtrl.Attack)[9];
			if type(v21) ~= "function" then return; end;
			if v19 == "Dragonstorm" then
				local v22, v23 = GetGunValidator(v21);
				game.ReplicatedStorage.Remotes.Validator2:FireServer(v22, v23);
				game.ReplicatedStorage.Modules.Net:FindFirstChild("RE/ShootGunEvent"):FireServer(v20.Position, { v20 });
				return;
			end;
			local v22;
			for _, v23 in ipairs(getupvalues(v21)) do
				if type(v23) == "table" and type(rawget(v23, "getTargetInfo")) == "function" then
					v22 = v23;
					break;
				end;
				v22 = nil;
			end;
			if not v22 then return; end;
			local v23 = v22.getTargetInfo;
			local UserInputService = game:GetService("UserInputService");
			v22.getTargetInfo = function()
				return { Part = v20 };
			end;
			local touch;
			if UserInputService.TouchEnabled then
				touch = not UserInputService.MouseEnabled and Enum.UserInputType.Touch;
			end;
			if not touch then
				touch = Enum.UserInputType.MouseButton1;
			end;
			local tbl7 = { UserInputType = touch, Position = Vector3.new(0, 0, 0) };
			if v19 ~= "Skull Guitar" and v19 ~= "Cannon" then
				ShootGunGeneric(v21, child, tbl7);
			elseif typeof(getthreadidentity) == "function" and typeof(setthreadidentity) == "function" then
				local v24 = getthreadidentity();
				pcall(function()
					setthreadidentity(2);
					v21(child, tbl7);
				end);
				pcall(setthreadidentity, v24);
			else
				pcall(v21, child, tbl7);
			end;
			v22.getTargetInfo = v23;
		end);
		task.wait(NameWeapon("Gun") and CDGun() or 0.1);
		if (getgenv().CountHit or 0) <= 2 then
			getgenv().CountHit = (getgenv().CountHit or 0) + 1;
		end;
	end);
end;
clickgunandmeleeorsword = function()
	if getgenv().Setting["Method Click"]["Click Gun"]
		and (getgenv().Setting["Method Click"]["Click Sword"] or getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Fruit"])
	then
		return true;
	end;
end;
local str7 = "Gun";
task.spawn(function()
	while task.wait() do
		local ok3, result5 = pcall(function()
			if getgenv().IsPlayerDead() or SafeZone then return; end;
			local v19 = getgenv().TartgetPlayer;
			if not v19 or getgenv().CanuseskillMacro or not v19:FindFirstChild("HumanoidRootPart") or not v19:FindFirstChildOfClass("Humanoid") then return; end;
			local char = localPlayer.Character;
			local hrp = char and char:FindFirstChild("HumanoidRootPart");
			if not hrp then return; end;
			if getgenv().Setting["Method Click"]["Click Gun"]
				and not (v19.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth)
				and (clickgunandmeleeorsword() and str7 == "Gun" or not clickgunandmeleeorsword())
			then
				if localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					hrp.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 25, 4);
				else
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(hrp.Position, v20, v21 * CFrame.new(0, 0, 2));
				end;
			elseif getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Sword"] then
				if v19.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth
					or (not clickgunandmeleeorsword() or str7 ~= "Melee") and clickgunandmeleeorsword()
				then
					toTarget(hrp.Position, v19.HumanoidRootPart.Position, v19.HumanoidRootPart.CFrame * CFrame.new(0, 260, 0));
				elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					task.spawn(function()
						if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and v19.Parent and v19:FindFirstChild("HumanoidRootPart") then
							localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
						end;
					end);
				else
					local v20 = v19.HumanoidRootPart.Position;
					local v21 = v19.HumanoidRootPart.CFrame;
					toTarget(hrp.Position, v20, v21 * CFrame.new(0, 0, 2));
				end;
			elseif getgenv().Setting["Method Click"]["Click Fruit"] then
				local v20 = v19.Humanoid.Health;
				if getgenv().Setting["Method Click"].LowHealth >= v20
					or (not clickgunandmeleeorsword() or str7 ~= "Melee") and clickgunandmeleeorsword()
				then
					local v21 = v19.HumanoidRootPart.Position;
					local v22 = v19.HumanoidRootPart.CFrame;
					toTarget(hrp.Position, v21, v22 * CFrame.new(0, 260, 0));
				elseif localPlayer:DistanceFromCharacter(v19.HumanoidRootPart.Position) < 250 then
					if getgenv().Tween then
						getgenv().Tween:Pause();
						getgenv().Tween:Cancel();
					end;
					getgenv().noclip = true;
					task.spawn(function()
						if localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") and v19.Parent and v19:FindFirstChild("HumanoidRootPart") then
							localPlayer.Character.HumanoidRootPart.CFrame = v19.HumanoidRootPart.CFrame * CFrame.new(0, 0, 7);
						end;
					end);
				else
					local v21 = v19.HumanoidRootPart.Position;
					local v22 = v19.HumanoidRootPart.CFrame;
					toTarget(hrp.Position, v21, v22 * CFrame.new(0, 0, 2));
				end;
			else
				local v20 = v19.HumanoidRootPart.Position;
				local v21 = v19.HumanoidRootPart.CFrame;
				toTarget(hrp.Position, v20, v21 * CFrame.new(0, 260, 0));
			end;
		end);
		if not ok3 and result5 then
			print(result5);
		end;
	end;
end);
task.spawn(function()
	while task.wait() do
		if (getgenv().CountHit or 0) >= 3 then
			getgenv().CountHit = 0;
		end;
		if (getgenv().CountHit or 0) == 0 then
			str7 = "Gun";
		elseif getgenv().CountHit >= 1 then
			str7 = "Melee";
		end;
	end;
end);
local fn19 = function(arg, arg2, arg3)
	local tbl7 = {};
	for _, v19 in pairs(arg:GetChildren()) do
		if v19:IsA("BasePart") and (v19.Position - arg2).magnitude <= arg3 then
			tbl7[#tbl7 + 1] = v19;
		end;
	end;
	return tbl7;
end;
GetAllChildAttack = function()
	local children = workspace:WaitForChild("Enemies"):GetChildren();
	local children2 = workspace:WaitForChild("Characters"):GetChildren();
	local tbl7 = {};
	for _, child in pairs(children) do
		table.insert(tbl7, child);
	end;
	for _, child in pairs(children2) do
		table.insert(tbl7, child);
	end;
	return tbl7;
end;
getgenv().getBladeHits = function(arg, arg2, arg3)
	local tbl7 = {};
	for _, v19 in pairs(GetAllChildAttack()) do
		local flag6 = v19:IsDescendantOf(game.Workspace) and v19 ~= arg and v19:FindFirstChild("HumanoidRootPart");
		if flag6 then
			local n7 = game.Players:GetPlayerFromCharacter(v19) and arg3 / 1.5 or arg3;
			local tbl8 = { flag6.Position };
			if flag6.Size.Y > 5 then
				tbl8[2] = (flag6.CFrame * CFrame.new(0, -flag6.Size.Y * 1.5 + 3, 0)).Position;
			end;
			for _, v20 in pairs(tbl8) do
				if (v20 - arg2[1].Position).Magnitude < 10 + n7 + flag6.Size.X / 2 then
					for _, v21 in pairs(fn19(v19, arg2[1].Position, n7 + flag6.Size.X / 2)) do
						tbl7[#tbl7 + 1] = v21;
					end;
					break;
				end;
			end;
		end;
	end;
	return tbl7;
end;
local modules = game:GetService("ReplicatedStorage"):WaitForChild("Modules", 60);
local netFolder = modules and modules:WaitForChild("Net", 60);
local reRegisterAttack = netFolder and netFolder:WaitForChild("RE/RegisterAttack", 60);
local netReq = netFolder and RequireGame(netFolder);
local v19 = netReq and netReq:RemoteEvent("RegisterHit", true);
local tbl7 = {};
for _, v20 in pairs({
	"RightUpperArm", "RightLowerArm", "RightHand", "RightUpperLeg", "RightLowerLeg", "RightFoot", "LeftUpperArm",
	"LeftLowerArm", "LeftHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "UpperTorso", "LowerTorso", "Head",
}) do
	tbl7[v20] = true;
end;
AttackAOE = function(arg)
	local character = localPlayer.Character;
	if not character or not character:FindFirstChild("HumanoidRootPart") then return nil; end;
	local tbl8 = {};
	local tbl9 = {};
	local v20 = RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil);
	if not v20 then return nil; end;
	local playerFromCharacter = game.Players:GetPlayerFromCharacter(character);
	local summoner = character:FindFirstChild("Summoner");
	for _, v21 in pairs(getgenv().getBladeHits(character, { character.HumanoidRootPart }, arg or 80)) do
		local v22 = v20:GetRigOfHitPart(v21);
		if v22 and not tbl9[v22] and tbl7[v21.Name] and v20:IsVulnerable(v22) then
			local v23 = v22:FindFirstChild("Summoner");
			if v22 ~= character and not (summoner and summoner.Value and v22 == summoner.Value.Character) and (not playerFromCharacter or not v23 or v23.Value ~= playerFromCharacter)
			then
				tbl8[#tbl8 + 1] = { v22, v21 };
				tbl9[v22] = true;
			end;
		end;
	end;
	if #tbl8 > 0 then return tbl8; end;
	return nil;
end;
local Mouse2 = RequireGame(game:GetService("ReplicatedStorage"):WaitForChild("Mouse", 60));
local fn20 = function(arg, arg2)
	local character = localPlayer.Character;
	local primaryPart;
	local flag6 = false;
	local flag7 = false;
	local v20;
	if character then
		primaryPart = character.PrimaryPart;
		if primaryPart then
			flag6 = true;
		else
			primaryPart = character:FindFirstChild("HumanoidRootPart");
			if arg then
				v20 = arg.PrimaryPart;
				if not v20 then
					flag7 = true;
				end;
			else
				v20 = arg;
			end;
		end;
	else
		primaryPart = character;
		flag6 = true;
	end;
	local v21, child;
	if flag6 then
		if arg then
			v20 = arg.PrimaryPart;
			flag7 = true;
		else
			v20 = arg;
			v21 = NameWeapon("Blox Fruit");
			if not (character and v21) then return false; end;
			child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
		end;
	end;
	if flag7 then
		if v20 then
			v21 = NameWeapon("Blox Fruit");
			if not (character and v21) then return false; end;
			child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
		else
			v20 = arg:FindFirstChild("HumanoidRootPart");
		end;
	end;
	if not v21 then
		v21 = NameWeapon("Blox Fruit");
		if character then
			if v21 then
				if not (character and v21) then return false; end;
				child = character:FindFirstChild(v21) or not character:FindFirstChildOfClass("Tool") and localPlayer.Backpack:FindFirstChild(v21);
			else
				child = v21;
			end;
		else
			child = character;
		end;
	end;
	if not primaryPart or not v20 or not child or os.clock() - (FruitM1At or 0) < 0.12 then
		return false;
	end;
	FruitM1At = os.clock();
	local v22 = v20.Position;
	local leftClickRemote = child:FindFirstChild("LeftClickRemote");
	local remoteFunction = child:FindFirstChild("RemoteFunction");
	local remoteEvent = child:FindFirstChild("RemoteEvent");
	if leftClickRemote then
		if v21 == "Mammoth-Mammoth" then
			leftClickRemote:FireServer(v22);
		elseif string.find(v21, "Leopard") or string.find(v21, "Dough") then
			reRegisterAttack:FireServer(0.4);
			v19:FireServer(v20, { { arg, v20 } });
		else
			leftClickRemote:FireServer((v22 - primaryPart.Position).Unit, 1);
			if arg2 then
				leftClickRemote:FireServer(((Mouse2.Hit.Position - primaryPart.Position) * Vector3.new(1, 0, 1)).Unit, 1);
			end;
		end;
		return true;
	elseif not remoteFunction then
		return false;
	end;
	if remoteEvent then
		remoteEvent:FireServer(v22);
	end;
	remoteFunction:InvokeServer("TAP");
	return true;
end;
M1Debug = { Reason = "idle", Swings = 0 };
AttackMelee = function(arg)
	local character = localPlayer.Character;
	local tool = character and character:FindFirstChildOfClass("Tool");
	local humanoid = character and character:FindFirstChildOfClass("Humanoid");
	if not tool or not humanoid then
		M1Debug.Reason = "no tool held";
		return;
	end;
	local v20 = os.clock();
	local v21 = MeleeReadyAt;
	if v21 and v20 < v21 then
		M1Debug.Reason = "swing cooldown";
		return;
	end;
	local v22 = RequireGame(game:GetService("ReplicatedStorage").Modules.CombatUtil);
	if not v22 then return; end;
	local v23 = v22:GetMovesetAnimCache(humanoid);
	local v24 = v22:GetWeaponName(tool);
	local v25 = v22:GetWeaponData(v24);
	if not v23 or not v25 then
		M1Debug.Reason = "no anim cache / weapon data for " .. tostring(v24);
		return;
	end;
	if not v22:CanAttack(character, v25.WeaponType) then
		M1Debug.Reason = "CanAttack false (stun/busy/sit/tap cooldown)";
		return;
	end;
	local v26 = AttackAOE(arg);
	if not v26 then
		M1Debug.Reason = "no vulnerable target in reach";
		return;
	end;
	local n7 = (MeleeCombo or 0) % #v25.Moveset.Basic + 1;
	local v27 = v23[v22:GetPureWeaponName(v24) .. "-basic" .. n7];
	if not v27 then
		M1Debug.Reason = "no animation basic" .. n7;
		return;
	end;
	M1Debug.Reason = "swung";
	M1Debug.Swings = M1Debug.Swings + 1;
	MeleeCombo = n7;
	local n8 = v27:GetAttribute("SpeedMult") or 1;
	local n9 = v27.Length / n8;
	reRegisterAttack:FireServer(n9, n7);
	v19:FireServer(table.remove(v26, 1)[2], v26);
	v27:Play(0.100000001, 1, n8);
	getgenv().tickClick = tick();
	local v28 = os.clock();
	local v29 = getgenv().Setting["Method Click"]["Delay Click"];
	local n10 = n9 * v22:GetAttackCancelMultiplier();
	local attribute = character:GetAttribute("AttackSpeedMultiplier");
	MeleeReadyAt = v28 + math.max(v29, n10 / (attribute or 1));
end;
AttackFunction = function(arg)
	local char = localPlayer.Character;
	local stun = char and char:FindFirstChild("Stun");
	if stun and stun.Value ~= 0 then
		M1Debug.Reason = "stunned";
	elseif getgenv().tickClick and tick() - getgenv().tickClick < 3 + getgenv().Setting["Method Click"]["Delay Click"] then
		M1Debug.Reason = "throttle 3 + Delay Click";
	elseif getgenv().Setting["Method Click"]["Click Fruit"] then
		return fn20(arg);
	else
		AttackMelee(80);
	end;
end;
FastDebug = "idle";
FastClickEnabled = function()
	local v20 = getgenv().Setting and getgenv().Setting["Fast Auto Click"];
	return type(v20) == "table" and v20.Enable;
end;
FastAutoClick = function()
	if getgenv().Setting["Fast Auto Click"]["Only Break Ken"] then
		local v20 = getgenv().TartgetPlayer;
		if not v20 then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
		local playerFromCharacter = game.Players:GetPlayerFromCharacter(v20);
		if not playerFromCharacter or not playerFromCharacter:GetAttribute("KenActive") then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
		local attribute = playerFromCharacter:GetAttribute("KenDodgesLeft");
		if not attribute or attribute <= 0 then
			FastDebug = "break ken: enemy ken not active";
			return;
		end;
	end;
	local char = localPlayer.Character;
	if not char then return; end;
	local v20 = NameWeapon("Blox Fruit");
	if v20 and char:FindFirstChild(v20) then
		local v21 = AttackAOE(80);
		if not v21 then
			FastDebug = "fruit: no target in reach";
		else
			FastDebug = "fruit " .. v20;
			return fn20(v21[1][1]);
		end;
	elseif (not char:FindFirstChild("Stun") or char.Stun.Value == 0) then
		local v21 = AttackAOE(80);
		if v21 then
			FastDebug = "click";
			reRegisterAttack:FireServer(0);
			v19:FireServer(table.remove(v21, 1)[2], v21);
		else
			FastDebug = "no target in reach";
		end;
	else
		FastDebug = "stunned";
	end;
end;
task.spawn(function()
	while task.wait() do
		if FastClickEnabled() then
			pcall(FastAutoClick);
		end;
	end;
end);
DoubleDamageStep = function()
	local character = localPlayer.Character;
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart");
	local v20 = NameWeapon("Blox Fruit");
	if not v20 or not character then return; end;
	local child = localPlayer.Backpack:FindFirstChild(v20) or character:FindFirstChild(v20);
	if not child then return; end;
	local leftClickRemote = child:FindFirstChild("LeftClickRemote");
	if not leftClickRemote or not humanoidRootPart then return; end;
	local v21 = AttackAOE(80);
	if v21 then
		local v22 = v21[1][1];
		if getgenv().Setting["Double Damage"]["Only Break Ken"] then
			local playerFromCharacter = game.Players:GetPlayerFromCharacter(v22);
			if not playerFromCharacter or not playerFromCharacter:GetAttribute("KenActive") then return; end;
			local attribute = playerFromCharacter:GetAttribute("KenDodgesLeft");
			if not attribute or attribute <= 0 then return; end;
		end;
		local tHrp = v22 and v22:FindFirstChild("HumanoidRootPart");
		if not tHrp then return; end;
		local n7 = tHrp.Position - humanoidRootPart.Position;
		if n7.Magnitude > 0 and n7.Magnitude < 70 then
			leftClickRemote:FireServer(n7.Unit, 1);
		end;
	end;
end;
task.spawn(function()
	while task.wait(0.12) do
		local v20 = getgenv().Setting and getgenv().Setting["Double Damage"];
		if type(v20) == "table" and v20.Enable then
			pcall(DoubleDamageStep);
		end;
	end;
end);
task.spawn(function()
	while task.wait(5) do
		pcall(function()
			local v20 = getgenv().TartgetPlayer;
			local character = localPlayer.Character;
			local humanoid = character and character:FindFirstChildOfClass("Humanoid");
			print("[FAST]", "enabled", tostring(FastClickEnabled()), "|", FastDebug);
			print("[MOVE]", "target", v20 and v20.Name or "none", "| hop", tostring(getgenv().Hopserver), "| entrance", tostring(EntranceInFlight), "| tween", tostring(getgenv().Tween and getgenv().Tween.Alive), "| sit", tostring(humanoid and humanoid.Sit), "| dead", tostring(getgenv().IsPlayerDead()), "| macro", tostring(getgenv().CanuseskillMacro));
			if v20 and character and v20:FindFirstChild("HumanoidRootPart") and v20:FindFirstChildOfClass("Humanoid") then
				local tool = character:FindFirstChildOfClass("Tool");
				print("[M1]", M1Debug.Reason, "| swings", M1Debug.Swings, "| macro", tostring(getgenv().CanuseskillMacro), "| dist", math.floor(localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position)), "| targetHP", math.floor(v20.Humanoid.Health), "| held", tool and tool.Name);
				local tbl8 = {};
				local weapons = (getgenv().Setting and getgenv().Setting.Weapons) or {};
				for k, v21 in next, weapons, nil do
					local v22 = v21.Enable and NameWeapon(k);
					for _, v23 in ipairs(ToolSkillList(v22) or {}) do
						local n7 = #tbl8 + 1;
						local v24 = v23.Key;
						local str8 = v23.ReadCooldown and string.format("%.2f", v23.ReadCooldown()) or "?";
						local str9 = Checkcdskill(v22, v23.Key) and "(ready)" or "";
						tbl8[n7] = k .. "." .. v24 .. "=" .. str8 .. str9;
					end;
				end;
				print("[M1] skills", table.concat(tbl8, " "));
			end;
		end);
	end;
end);
task.spawn(function()
	while task.wait() do
		local ok3, result5 = pcall(function()
			local v20 = getgenv().TartgetPlayer;
			if not v20 or getgenv().CanuseskillMacro or FastClickEnabled() then return; end;
			if (getgenv().CountHit or 0) >= 10 then
				getgenv().CountHit = 0;
			end;
			if not v20:FindFirstChild("HumanoidRootPart") or not v20:FindFirstChildOfClass("Humanoid") then return; end;
			if getgenv().Setting["Method Click"]["Click Gun"]
				and not (v20.Humanoid.Health <= getgenv().Setting["Method Click"].LowHealth)
				and (clickgunandmeleeorsword() and str7 == "Gun" or not clickgunandmeleeorsword())
			then
				if localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) >= 250 then
					equipwp("Gun");
					ShootM1(v20);
				end;
				return;
			end;
			local goTo;
			if getgenv().Setting["Method Click"]["Click Melee"] or getgenv().Setting["Method Click"]["Click Sword"] then
				local v21 = v20.Humanoid.Health;
				if not (getgenv().Setting["Method Click"].LowHealth < v21) then
					return;
				elseif clickgunandmeleeorsword() and str7 == "Melee" then
					if not (localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) < 70) then
						return;
					end;
				else
					goTo = 1;
				end;
			elseif not getgenv().Setting["Method Click"]["Click Fruit"] then
				return;
			else
				local v21 = v20.Humanoid.Health;
				if not (getgenv().Setting["Method Click"].LowHealth < v21) then
					return;
				elseif clickgunandmeleeorsword() and str7 == "Melee" then
					goTo = 2;
				else
					goTo = 1;
				end;
			end;
			if goTo == 1 then
				if clickgunandmeleeorsword() then return; end;
				goTo = 2;
			end;
			if goTo ~= 2 or localPlayer:DistanceFromCharacter(v20.HumanoidRootPart.Position) < 70 then
				if getgenv().Tween then
					getgenv().Tween:Pause();
					getgenv().Tween:Cancel();
				end;
				getgenv().noclip = true;
				if getgenv().Setting["Method Click"]["Click Melee"] then
					equipwp("Melee");
				elseif getgenv().Setting["Method Click"]["Click Fruit"] then
					equipwp("Blox Fruit");
				else
					equipwp("Sword");
				end;
				AttackFunction(v20);
			end;
		end);
		if not ok3 and result5 then
			print(result5);
		end;
	end;
end);
task.spawn(function()
	while task.wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() and getgenv().Setting["Race V4"] and getgenv().Setting["Race V4"].Enable then
				local char = game.Players.LocalPlayer.Character;
				if char and char:FindFirstChild("RaceEnergy")
					and char.RaceEnergy.Value >= 1
					and char:FindFirstChild("RaceTransformed")
					and not char.RaceTransformed.Value
				then
					local awk = game:GetService("Players").LocalPlayer.Backpack:FindFirstChild("Awakening") or char:FindFirstChild("Awakening");
					if awk and awk:FindFirstChild("RemoteFunction") then
						awk.RemoteFunction:InvokeServer(true);
					end;
				end;
				if char and char:FindFirstChild("RaceTransformed")
					and char.RaceTransformed.Value
					and (game:GetService("Players").LocalPlayer.Data.Race.Value == "Mink" or game:GetService("Players").LocalPlayer.Data.Race.Value == "Ghoul")
					and getgenv().Setting["Spam Dash"]
				then
					game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Dodge", nil, 0, true, 0);
				end;
			end;
		end);
	end;
end);
ObservationActive = function()
	local ok3, result5 = pcall(function()
		return game:GetService("ReplicatedStorage").Events.IsObservationActive:Invoke();
	end);
	if ok3 then return result5 == true; end;
	return game:GetService("Lighting").Blur.Enabled;
end;
TurnOnObservation = function()
	local character = localPlayer.Character;
	if character and not (character:FindFirstChild("KenDisabled") or ObservationActive()) then
		local ok3, result5 = pcall(function()
			return RequireGame(game:GetService("ReplicatedStorage").Global).OM;
		end);
		if ok3 and result5 then
			result5:setActive(true);
			game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("Ken", true);
		end;
	end;
end;
FFCMatch = function(arg, arg2)
	if not arg then return nil; end;
	for _, v20 in pairs(arg:GetChildren()) do
		if string.match(v20.Name, arg2) then return v20; end;
	end;
	return nil;
end;
pcall(function()
	require(game:GetService("ReplicatedStorage").Util.CameraShaker):Stop();
end);
task.spawn(function()
	while task.wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() then
				local pvpDis = FindPath(game:GetService("Players").LocalPlayer, "PlayerGui", "Main", "BottomHUDList", "PvpDisabled");
				if pvpDis and pvpDis.Visible then
					game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("EnablePvp");
				end;
				if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("CharacterReady") then
					game.Players.LocalPlayer.Character.CharacterReady:Destroy();
				end;
				task.spawn(function()
					local tp = getgenv().TartgetPlayer;
					if tp and tp:FindFirstChild("HumanoidRootPart") and localPlayer:DistanceFromCharacter(tp.HumanoidRootPart.Position) <= 100 then
						game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility");
					end;
				end);
				if not ObservationActive() then
					if game.Players.LocalPlayer:FindFirstChild("VisionRadius") then
						game.Players.LocalPlayer.VisionRadius.Value = math.huge;
					end;
					TurnOnObservation();
					task.wait(2);
				end;
			end;
		end);
	end;
end);
task.spawn(function()
	while task.wait() do
		pcall(function()
			if localPlayer.Character and not (FFCMatch(localPlayer.Character, "_BusoLayer1") or localPlayer.Character:FindFirstChild("HasBuso")) then
				game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Buso");
				task.wait(2);
			end;
		end);
	end;
end);
GetServerList = function()
	local v20 = getgenv().ServerListCache;
	if v20 and os.clock() - v20.At < 30 then return v20.List; end;
	local serverBrowser = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser");
	if not serverBrowser then return (v20 and v20.List) or {}; end;
	for i = 1, 3 do
		local flag6 = false;
		local v21;
		task.spawn(function()
			local ok3, result5 = pcall(serverBrowser.InvokeServer, serverBrowser, "list");
			if ok3 and type(result5) == "table" and next(result5) then
				v21 = result5;
			else
				v21 = nil;
			end;
			flag6 = true;
		end);
		local v22 = os.clock();
		repeat
			task.wait();
		until flag6 or os.clock() - v22 > 10;
		if v21 then
			getgenv().ServerListCache = { At = os.clock(), List = v21 };
			return v21;
		end;
		if i < 3 then
			task.wait(3.2);
		end;
	end;
	if v20 then
		local v21 = v20.List;
		if v21 then return v21; end;
	end;
	return {};
end;
HopToRandomServer = function()
	local tbl8 = getgenv().HopTried or {};
	local tbl9 = {};
	local v20 = getgenv().Setting["Select Region"];
	local v21 = GetServerList();
	getgenv().HopTried = tbl8;
	for k, v22 in pairs(v21) do
		if type(v22) == "table" and type(v22.Count) == "number" then
			local flag6 = k ~= game.JobId and not tbl8[k] and v22.Count >= 10 and v22.Count < game.Players.MaxPlayers;
			local addIt = false;
			if v20 and v20.Enabled then
				local v23 = (v20.Region or {})[tostring(v22.Region):split(",")[1]];
				addIt = (flag6 and v23) and true or false;
			else
				addIt = flag6;
			end;
			if addIt then
				tbl9[#tbl9 + 1] = k;
			end;
		end;
	end;
	local serverBrowser = game:GetService("ReplicatedStorage"):FindFirstChild("__ServerBrowser");
	if not serverBrowser then return false; end;
	if getgenv().Setting["Hop High Bounty"] then
		table.sort(tbl9, function(arg, arg2)
			return (tonumber(v21[arg].Bounty) or 0) > (tonumber(v21[arg2].Bounty) or 0);
		end);
	end;
	while #tbl9 > 0 do
		local v22 = table.remove(tbl9, math.random(getgenv().Setting["Hop High Bounty"] and math.min(#tbl9, 10) or #tbl9));
		tbl8[v22] = true;
		if getgenv().AimHookOff then getgenv().AimHookOff(); end;
		if getgenv().AimHookOn then task.delay(15, getgenv().AimHookOn); end;
		if pcall(serverBrowser.InvokeServer, serverBrowser, "teleport", v22) then return true; end;
		if getgenv().AimHookOn then getgenv().AimHookOn(); end;
	end;
	return false;
end;
HopServer = function()
	while task.wait(5) do
		HopToRandomServer();
	end;
end;
task.spawn(function()
	while task.wait(1) do
		pcall(function()
			local v20 = FindPath(game:GetService("CoreGui"), "RobloxPromptGui", "promptOverlay", "ErrorPrompt");
			if v20 and v20.Visible then
				local v21 = FindPath(v20, "MessageArea", "ErrorFrame", "ErrorMessage");
				if v21 then
					local v22 = v21.Text;
					if not (not v22 or v22 == "" or string.find(v22, "Teleport")
						or tick() - (getgenv().LastRejoin or 0) <= 15)
					then
						getgenv().LastRejoin = tick();
						local doRejoin = FindPath(game:GetService("ReplicatedStorage"), "Remotes", "DoRejoin");
						if doRejoin then
							doRejoin:FireServer();
						else
							local okReconn = pcall(function()
								game:GetService("TeleportService"):TeleportReconnect();
							end);
							if not okReconn and not HopToRandomServer() then
								pcall(function()
									game:GetService("TeleportService"):Teleport(game.PlaceId, localPlayer);
								end);
							end;
						end;
					end;
				end;
			end;
		end);
	end;
end);
task.spawn(function()
	while task.wait() do
		pcall(function()
			if not getgenv().IsPlayerDead() and not ((getgenv().TartgetPlayer or ClosestPlayerFarmBounty()) and not getgenv().Hopserver)
			then
				getgenv().Hopserver = true;
				local hrp = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart");
				if hrp then
					toTarget(hrp.Position, Vector3.new(-12463.8740234375, 374.91445922851562, -7523.77392578125), CFrame.new(-12463.8740234375, 374.91445922851562, -7523.77392578125) * CFrame.new(0, 2500, 0));
				end;
				local inCombat = FindPath(localPlayer, "PlayerGui", "Main", "BottomHUDList", "InCombat");
				local inCombatBot = FindPath(localPlayer, "PlayerGui", "Main", "BottomHUDList", "InCombatBottom");
				if (inCombat and inCombat.Visible and not (inCombatBot and inCombatBot.Visible))
					or not (inCombat and inCombat.Visible)
				then
					HopServer();
				end;
			end;
		end);
	end;
end);
if getgenv().Setting and getgenv().Setting["Boost Fps"] == true then
	task.spawn(function()
		local _game = game;
		local lighting = _game:GetService("Lighting");
		local terrain = workspace.Terrain;
		pcall(function()
			terrain.WaterWaveSize = 0;
			terrain.WaterWaveSpeed = 0;
			terrain.WaterReflectance = 0;
			terrain.WaterTransparency = 0;
		end);
		pcall(function()
			lighting.GlobalShadows = false;
			lighting.FogEnd = 0x218711A00;
			lighting.Brightness = 0;
		end);
		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01;
		end);
		for _, descendant in pairs(workspace:GetDescendants()) do
			pcall(function()
				if descendant:IsA("Part") or descendant:IsA("UnionOperation") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
					descendant.Material = Enum.Material.Plastic;
					descendant.Reflectance = 0;
				elseif descendant:IsA("Decal") or descendant:IsA("Texture") then
					descendant.Transparency = 1;
				elseif (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) and (not descendant.Parent or descendant.Parent.Name ~= "RelicFire") then
					descendant.Lifetime = descendant:IsA("Trail") and 0 or NumberRange.new(0);
				elseif descendant:IsA("Explosion") then
					descendant.BlastPressure = 1;
					descendant.BlastRadius = 1;
				elseif descendant:IsA("Fire") or descendant:IsA("SpotLight") or descendant:IsA("Smoke") or descendant:IsA("Sparkles") then
					descendant.Enabled = false;
				elseif descendant:IsA("MeshPart") then
					descendant.Material = Enum.Material.Plastic;
					descendant.Reflectance = 0;
					descendant.TextureID = "";
				end;
			end);
		end;
		for _, child in pairs(lighting:GetChildren()) do
			pcall(function()
				if child:IsA("BlurEffect") or child:IsA("SunRaysEffect") or child:IsA("ColorCorrectionEffect") or child:IsA("BloomEffect")
					or child:IsA("DepthOfFieldEffect")
				then
					child.Enabled = false;
				elseif child:IsA("Atmosphere") then
					child.Density = 0;
					child.Glare = 0;
					child.Haze = 0;
				end;
			end);
		end;
		task.wait(1);
		local map = workspace:WaitForChild("Map", 10);
		local unloaded = game:GetService("ReplicatedStorage"):WaitForChild("Unloaded", 10);
		local smoothPlastic = Enum.Material.SmoothPlastic;
		if map then
			map:GetDescendants();
		end;
		task.wait(0.5);
		local descendants = unloaded and unloaded:GetDescendants() or {};
		task.wait(0.5);
		local os_clock = os.clock;
		local _wait = task.wait;
		local isA = game.IsA;
		local v20 = os_clock();
		local now = tick();
		local n7 = 0;
		local v21 = v20;
		for _, v22 in next, descendants, nil do
			if isA(v22, "BasePart") then
				v22.Material = smoothPlastic;
				n7 = n7 + 1;
				if os_clock() - v21 > 0.0083333333333333332 then
					_wait();
					_wait();
					v21 = os_clock();
				end;
			elseif v22:IsA("Texture") and not v22:GetAttribute("Offset") then
				v22:Destroy();
			end;
		end;
		local ps = localPlayer:FindFirstChild("PlayerScripts");
		local actor = ps and ps:FindFirstChild("OptimizerClientActor");
		if actor then
			pcall(actor.SendMessage, actor, "Optimize", true);
		end;
		print("Time taken to Fast Mode: ", tick() - now, os_clock() - v20);
	end);
	task.spawn(function()
		local worldOrigin = workspace:WaitForChild("_WorldOrigin", 15);
		if not worldOrigin then return; end;
		local decalsyeeted = true;
		worldOrigin.DescendantAdded:Connect(function(descendant)
			pcall(function()
				if descendant:IsA("Part") or descendant:IsA("UnionOperation") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
					descendant.Transparency = 1;
					descendant.Material = Enum.Material.Plastic;
					descendant.Reflectance = 0;
				end;
				if (descendant:IsA("Decal") or descendant:IsA("Texture")) and decalsyeeted then
					descendant.Transparency = 1;
				end;
				if (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) and (not descendant.Parent or descendant.Parent.Name ~= "RelicFire") then
					descendant.Enabled = false;
					descendant.Lifetime = descendant:IsA("Trail") and 0 or NumberRange.new(0);
				end;
				if descendant:IsA("Explosion") then
					descendant.Enabled = false;
					descendant.BlastPressure = 1;
					descendant.BlastRadius = 1;
				end;
				if descendant:IsA("Fire") or descendant:IsA("SpotLight") or descendant:IsA("Smoke") or descendant:IsA("Sparkles") then
					descendant.Enabled = false;
				end;
				if descendant:IsA("MeshPart") then
					descendant.Transparency = 1;
					descendant.Material = Enum.Material.Plastic;
					descendant.Reflectance = 0;
					descendant.TextureID = "";
				end;
			end);
		end);
	end);
end;
return true;
