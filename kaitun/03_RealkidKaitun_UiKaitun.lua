local function __tfor_prep(f, s, v)
    if type(f) ~= "function" then
        local mt = getmetatable(f)
        if type(mt) == "table" then
            if type(mt.__iter) == "function" then
                return mt.__iter(f)
            elseif mt.__call ~= nil then
                return f, s, v
            end
        end

        if type(f) == "table" then
            return next, f, nil
        end
    end

    return f, s, v
end

local function __imul32(a, b)
    a = bit32.band(a, 0xFFFFFFFF)
    b = bit32.band(b, 0xFFFFFFFF)
    local al, ah = bit32.band(a, 0xFFFF), bit32.rshift(a, 16)
    local bl, bh = bit32.band(b, 0xFFFF), bit32.rshift(b, 16)
    return bit32.band(al * bl + bit32.lshift(bit32.band(al * bh + ah * bl, 0xFFFF), 16), 0xFFFFFFFF)
end

local function Crypto_UICorner_46(arg1, arg2, arg3)
    local r40 = arg1:FindFirstChildOfClass("UICorner") or Instance.new("UICorner")
    r40.CornerRadius = UDim.new(0, arg2)
    r40.Parent = arg1
    return bit32.bxor(arg3, 328695864), r40
end

local function Crypto_UIStroke_71(arg1, arg2, arg3, arg4, arg5)
    local r18 = arg1:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke")
    r18.Color = arg2
    r18.Thickness = arg4
    arg5 = arg5 or 0
    r18.Transparency = arg5
    r18.Parent = arg1
    local uIGradient = Instance.new("UIGradient")
    local r20 = {}
    local r21 = NumberSequenceKeypoint.new(0, 0)
    local r22 = NumberSequenceKeypoint.new(0.45, 0.65)
    local r23 = table.pack(NumberSequenceKeypoint.new(1, 0.15))
    r20[1] = r21
    r20[2] = r22
    table.move(r23, 1, r23.n, 3, r20)
    uIGradient.Transparency = NumberSequence.new(r20)
    uIGradient.Parent = r18
    return bit32.bxor(arg3, 272394797), r18
end

local function Crypto_Frame_220(up1, up2, up3, up4)
    return function(arg1, arg2, arg3, arg4)
        local frame = Instance.new("Frame")
        frame.Name = arg1
        frame.Parent = up1
        frame.Position = arg3
        frame.Size = arg4
        frame.BackgroundColor3 = up2.Surface
        frame.BackgroundTransparency = 0.45
        frame.BorderSizePixel = 0
        local r4 = up4(frame, up2.Border, bit32.bxor(up3(frame, 16, bit32.bxor(arg2, 90466700)), 75612459), 1, 0.15)
        return frame, 454330733
    end
end

local function Build__varargs_2(cell1, up2, up3, up4, up5, up6, cell7, up8, up9, up10, up11, cell12)
    return function()
        local r5, r6, r7, r8, r10
        if cell1[1] then
            r6 = up2
            r5 = r6:Create(up3, up4, { Size = up5 })
            r5:Play()
        else
            r7 = up2
            r6 = r7:Create(up3, up4, { Size = up6 })
            r6:Play()
            r5 = bit32.bor(129255511 - 3929735329, 0)
        end

        r5 = not cell1[1]
        cell1[1] = r5
        if cell7[1] then
            up8:Play()
        else
            up9:Play()
        end

        r5 = not cell7[1]
        cell7[1] = r5
        r7 = not up10.Enabled
        up10.Enabled = r7
        r7 = up2
        r5 = r7.Create
        r10 = {}
        r8 = up10.Enabled and 8 or 0
        r10.Size = r8
        r5(r7, up11, up4, r10):Play()
    end
end

local function fn_283(up1, up2)
    return function()
        local r4, r12
        local camera = workspace.CurrentCamera
        if camera then
            r4 = camera.ViewportSize
            r12 = up1
            r12.Scale = math.max(0.1, math.min(1, (r4.X - 24) / 620, (r4.Y - 100) / 420)) * up2
        end
    end
end

local _varargs = table.pack(...)
local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
local _C12 = { nil }
local _C13 = { nil }
local u22
local _C32 = { nil }
local u53
local u54
local u55
local u56
local u57
local r2 = 105946887
local r42 = {}
_varargs = game
local r16 = _varargs:GetService("Lighting")
local blurEffect = Instance.new("BlurEffect")
blurEffect.Name = "CameraBlur"
blurEffect.Size = 8
blurEffect.Parent = r16
local screenGui = Instance.new("ScreenGui")
local frame2 = Instance.new("Frame")
local frame3 = Instance.new("Frame")
_C12[1] = Instance.new("UICorner")
local r14 = Instance.new("UIStroke")
local r25 = Instance.new("Frame")
local r26 = Instance.new("Frame")
local r31 = Instance.new("Frame")
local textLabel = Instance.new("TextLabel")
local textLabel2 = Instance.new("TextLabel")
local textLabel3 = Instance.new("TextLabel")
local textLabel4 = Instance.new("TextLabel")
local textLabel5 = Instance.new("TextLabel")
local textLabel6 = Instance.new("TextLabel")
local r9 = Instance.new("TextLabel")
local r23 = Instance.new("TextLabel")
local r20 = Instance.new("TextLabel")
u22 = Instance.new("TextLabel")
local r21 = Instance.new("TextLabel")
local textLabel7 = Instance.new("TextLabel")
local r19 = Instance.new("TextLabel")
_C32[1] = Instance.new("TextLabel")
local r33 = Instance.new("UIGradient")
_C13[1] = Instance.new("TextLabel")
local uIGradient = Instance.new("UIGradient")
local r24 = Instance.new("TextLabel")
local uIGradient2 = Instance.new("UIGradient")
local r10 = Instance.new("ImageLabel")
screenGui.Name = "CoinCard"
_varargs = game
screenGui.Parent = _varargs:GetService("CoreGui")
screenGui.ResetOnSpawn = false
screenGui.DisplayOrder = 20
frame2.AnchorPoint = Vector2.new(0.5, 0.5)
frame2.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6392157077789307, 0.6392157077789307)
frame2.BackgroundTransparency = 1
frame2.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
frame2.Name = "DropShadowHolder"
frame2.Parent = screenGui
r2 += 105946887 + 32887402
frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
frame2.Size = UDim2.new(0, 600, 0, 400)
frame2.ZIndex = 1
frame2.Selectable = false
frame3.AnchorPoint = Vector2.new(0.5, 0.5)
frame3.BackgroundColor3 = Color3.new(0, 0, 0)
frame3.BackgroundTransparency = 0.5
frame3.Name = "Main"
frame3.Parent = frame2
frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
frame3.Size = UDim2.new(1, -47, 1, -47)
frame3.Selectable = false
_C12[1].CornerRadius = UDim.new(0, 5)
_C12[1].Parent = frame3
r14.Color = Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)
r14.Thickness = 2.5
r14.Parent = frame3
r25.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
r25.Name = "Divider"
r25.Parent = frame3
r25.Position = UDim2.new(0.15000000596046448, 0, 0.15000000596046448, 0)
r25.Size = UDim2.new(0.699999988079071, 0, 0, 2)
r25.Selectable = false
r26.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
r26.Name = "Divider"
r26.Parent = frame3
r26.Position = UDim2.new(0.10000000149011612, 0, 0.75, 0)
r26.Size = UDim2.new(0.800000011920929, 0, 0, 2)
r26.Selectable = false
r31.BackgroundColor3 = Color3.new(0, 0, 0)
r31.BackgroundTransparency = 1
r31.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
r31.Name = "TypeAccountScroll"
r31.Parent = frame3
r31.Position = UDim2.new(0.550000011920929, 0, 0.3499999940395355, 0)
r31.Size = UDim2.new(0.4000000059604645, 0, 0.3499999940395355, 0)
r31.Selectable = false
textLabel.BackgroundTransparency = 1
textLabel.Name = "ItemLabel1"
textLabel.Parent = r31
textLabel.Size = UDim2.new(1, 0, 0, 18)
textLabel.Selectable = false
_varargs = Enum.FontStyle.Normal
textLabel.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel.Text = "Item 1"
textLabel.TextColor3 = Color3.new(1, 1, 1)
textLabel.TextSize = 16
textLabel2.BackgroundTransparency = 1
_C12[1] = (101126184 + 362531447) ~= 463657631
textLabel2.Name = "ItemLabel2"
textLabel2.Parent = r31
r2 += 229801309
textLabel2.Position = UDim2.new(0, 0, 0, 20)
textLabel2.Size = UDim2.new(1, 0, 0, 18)
textLabel2.Selectable = false
_varargs = 8 // 101126184
_varargs = Enum.FontStyle.Normal
textLabel2.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel2.Text = "Item 2"
textLabel2.TextColor3 = Color3.new(1, 1, 1)
textLabel2.TextSize = 16
textLabel3.BackgroundTransparency = 1
textLabel3.Name = "ItemLabel1"
textLabel3.Parent = r31
textLabel3.Position = UDim2.new(0, 0, 0, 40)
textLabel3.Size = UDim2.new(1, 0, 0, 18)
textLabel3.Selectable = false
_varargs = Enum.FontStyle.Normal
textLabel3.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel3.Text = "Item 3"
textLabel3.TextColor3 = Color3.new(1, 1, 1)
textLabel3.TextSize = 16
textLabel4.BackgroundTransparency = 1
textLabel4.Name = "BeliLabel"
textLabel4.Parent = frame3
textLabel4.Position = UDim2.new(0.07000000029802322, 0, 0.550000011920929, 0)
textLabel4.Size = UDim2.new(0, 0, 0, 18)
textLabel4.Selectable = false
_varargs = Enum.FontStyle.Normal
textLabel4.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel4.Text = "Beli: N/A"
textLabel4.TextColor3 = Color3.new(1, 1, 1)
local r8 = 0 * 0
textLabel4.TextSize = 16
textLabel4.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
textLabel4.TextYAlignment = _C12[1]
textLabel5.BackgroundTransparency = 1
textLabel5.Name = "LevelLabel"
textLabel5.Parent = frame3
textLabel5.Position = UDim2.new(0.07000000029802322, 0, 0.3499999940395355, 0)
textLabel5.Size = UDim2.new(0, 0, 0, 18)
textLabel5.Selectable = false
_varargs = Enum.FontStyle.Normal
textLabel5.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel5.Text = "Level: N/A    Third Sea : ❌"
textLabel5.TextColor3 = Color3.new(1, 1, 1)
textLabel5.TextSize = 16
textLabel5.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
textLabel5.TextYAlignment = _C12[1]
textLabel6.BackgroundTransparency = 1
textLabel6.Name = "RaceLabel"
textLabel6.Parent = frame3
textLabel6.Position = UDim2.new(0.07000000029802322, 0, 0.44999998807907104, 0)
textLabel6.Size = UDim2.new(0, 0, 0, 18)
textLabel6.Selectable = false
_varargs = 2610351845
_varargs = Enum.FontStyle.Normal
textLabel6.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel6.Text = "Race: N/A"
textLabel6.TextColor3 = Color3.new(1, 1, 1)
textLabel6.TextSize = 16
textLabel6.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
textLabel6.TextYAlignment = _C12[1]
r9.BackgroundTransparency = 1
r9.Parent = frame3
r9.Position = UDim2.new(0.07000000029802322, 0, 0.800000011920929, 0)
r9.Size = UDim2.new(0, 0, 0, 18)
r9.Selectable = false
_varargs = Enum.FontStyle.Normal
r9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
r9.Text = "🔴 GodHuman"
_C12[1] = 0
r9.TextColor3 = Color3.new(1, 1, 1)
r9.TextSize = 16
r9.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
r9.TextYAlignment = _C12[1]
r23.BackgroundTransparency = 1
r23.Parent = frame3
r23.Position = UDim2.new(0.75, 0, 0.8999999761581421, 0)
r23.Size = UDim2.new(0, 0, 0, 18)
r23.Selectable = false
_varargs = Enum.FontStyle.Normal
r23.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
r23.Text = "🔴 Pull Lever"
r23.TextColor3 = Color3.new(1, 1, 1)
_C12[1] = 0 // 3
r23.TextSize = 16
r23.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
r23.TextYAlignment = _C12[1]
r20.BackgroundTransparency = 1
r20.Parent = frame3
r20.Position = UDim2.new(0.75, 0, 0.800000011920929, 0)
r20.Size = UDim2.new(0, 0, 0, 18)
r2 = bit32.bor(r2 - 232909094 + 2610351845, 0)
r20.Selectable = false
_varargs = Enum.FontStyle.Normal
r20.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
r20.Text = "🔴 Valkyrie Helm"
r20.TextColor3 = Color3.new(1, 1, 1)
r20.TextSize = 16
r20.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
r20.TextYAlignment = _C12[1]
u22.BackgroundTransparency = 1
u22.Parent = frame3
u22.Position = UDim2.new(0.4000000059604645, 0, 0.8999999761581421, 0)
u22.Size = UDim2.new(0, 0, 0, 18)
u22.Selectable = false
_varargs = Enum.FontStyle.Normal
u22.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
u22.Text = "🔴 Mirror Fractal"
u22.TextColor3 = Color3.new(1, 1, 1)
u22.TextSize = 16
u22.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
u22.TextYAlignment = _C12[1]
r21.BackgroundTransparency = 1
r21.Parent = frame3
r21.Position = UDim2.new(0.07000000029802322, 0, 0.8999999761581421, 0)
r21.Size = UDim2.new(0, 0, 0, 18)
r21.Selectable = false
_varargs = Enum.FontStyle.Normal
r21.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
_C12[1] = r2 + 2852025236
r21.Text = "🔴 Skull Guitar"
r21.TextColor3 = Color3.new(1, 1, 1)
r21.TextSize = 16
r2 = bit32.bor(_C12[1], 0)
r21.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
r21.TextYAlignment = _C12[1]
textLabel7.BackgroundTransparency = 1
textLabel7.Parent = frame3
textLabel7.Position = UDim2.new(0.07000000029802322, 0, 0.6499999761581421, 0)
textLabel7.Size = UDim2.new(0, 33, 0, 18)
textLabel7.Selectable = false
_varargs = Enum.FontStyle.Normal
textLabel7.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel7.Text = "Frag: N/A"
textLabel7.TextColor3 = Color3.new(1, 1, 1)
textLabel7.TextSize = 16
textLabel7.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
textLabel7.TextYAlignment = _C12[1]
r19.BackgroundTransparency = 1
r19.Parent = frame3
r19.Position = UDim2.new(0.4000000059604645, 0, 0.800000011920929, 0)
r19.Size = UDim2.new(0, 0, 0, 18)
r19.Selectable = false
_varargs = Enum.FontStyle.Normal
r19.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
r19.Text = "🔴 Curse Dual Katana"
r19.TextColor3 = Color3.new(1, 1, 1)
r19.TextSize = 16
r19.TextXAlignment = Enum.TextXAlignment.Left
_C12[1] = Enum.TextYAlignment.Bottom
r19.TextYAlignment = _C12[1]
_C32[1].BackgroundTransparency = 0.9990000128746033
_C32[1].Name = "Top"
_C32[1].Parent = frame3
_C32[1].Position = UDim2.new(0.5, 0, 0.05000000074505806, 0)
_C32[1].Size = UDim2.new(0, 0, 0, 18)
_C32[1].Selectable = false
r14 = 77 * 82
_varargs = Enum.FontStyle.Normal
_C32[1].FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
_C32[1].Text = "Real Kid Hub Stats Checker"
_C32[1].TextColor3 = Color3.new(1, 1, 1)
_C32[1].TextSize = 16
_C12[1] = Enum.TextYAlignment.Bottom
_C32[1].TextYAlignment = _C12[1]
r14 = {}
local r36 = ColorSequence.new
local r15 = ColorSequenceKeypoint.new(0, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636))
r16 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)))
r14[1] = r15
table.move(r16, 1, r16.n, 2, r14)
r33.Color = r36(r14)
_C12[1] = (6314 + 241306634) == 240312321
r33.Parent = _C32[1]
_C13[1].BackgroundTransparency = 0.9990000128746033
_C13[1].Name = "Under"
_C13[1].Parent = frame3
_C13[1].Position = UDim2.new(0.20000000298023224, 0, 0.25, 0)
_C13[1].Size = UDim2.new(0, 0, 0, 18)
_C13[1].Selectable = false
_varargs = Enum.FontStyle.Normal
_C13[1].FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
_C13[1].Text = "Account Stats"
_C13[1].TextColor3 = Color3.new(1, 1, 1)
_C13[1].TextSize = 16
_C12[1] = Enum.TextYAlignment.Bottom
_C13[1].TextYAlignment = _C12[1]
r14 = {}
r15 = ColorSequenceKeypoint.new(0, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636))
r16 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)))
r14[1] = r15
table.move(r16, 1, r16.n, 2, r14)
uIGradient.Color = ColorSequence.new(r14)
uIGradient.Parent = _C13[1]
r24.BackgroundTransparency = 0.9990000128746033
r24.Name = "Under"
r24.Parent = frame3
r24.Position = UDim2.new(0.75, 0, 0.25, 0)
r24.Size = UDim2.new(0, 0, 0, 18)
r2 = bit32.bor(bit32.bor(r2 + 4294524312, 0) + 4294524312, 0)
r24.Selectable = false
_varargs = Enum.FontStyle.Normal
r24.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
r24.Text = "Account Items"
r24.TextColor3 = Color3.new(1, 1, 1)
r24.TextSize = 16
_C12[1] = Enum.TextYAlignment.Bottom
r24.TextYAlignment = _C12[1]
r14 = {}
r33 = ColorSequence.new
r15 = ColorSequenceKeypoint.new(0, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636))
r16 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)))
r14[1] = r15
table.move(r16, 1, r16.n, 2, r14)
uIGradient2.Color = r33(r14)
uIGradient2.Parent = r24
r10.AnchorPoint = Vector2.new(0.5, 0.5)
r10.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
r10.BackgroundTransparency = 1
r10.BorderColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
r10.Name = "DropShadow"
r10.Parent = frame2
r10.Position = UDim2.new(0.5, 0, 0.5, 0)
r10.Size = UDim2.new(1, 8, 1, 8)
r10.ZIndex = 0
r10.Image = "rbxassetid://6015897843"
r10.ImageTransparency = 0.25
r10.ImageColor3 = Color3.new(0, 0, 0)
uIGradient2 = frame3
frame3 = {}
_varargs = frame3
_varargs[1] = r9
_varargs[2] = r19
_varargs[3] = r20
_varargs[4] = r21
_varargs[5] = u22
_varargs[6] = r23
r9 = Instance.new("ScreenGui")
r9.Name = "Status"
u22 = game
r9.Parent = u22:GetService("CoreGui")
r9.ResetOnSpawn = false
r9.DisplayOrder = 10
local frame4 = Instance.new("Frame")
frame4.Name = "DropShadow2Holder2"
frame4.Parent = r9
frame4.AnchorPoint = Vector2.new(0.5, 0.5)
frame4.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6392157077789307, 0.6392157077789307)
frame4.BackgroundTransparency = 1
frame4.BorderSizePixel = 0
frame4.Position = UDim2.new(0.5, 0, 0.05000000074505806, 0)
frame4.Size = UDim2.new(0, 320, 0, 68)
frame4.ZIndex = 0
local imageLabel = Instance.new("ImageLabel")
imageLabel.Name = "DropShadow2"
imageLabel.Parent = frame4
imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
imageLabel.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
imageLabel.BackgroundTransparency = 1
imageLabel.BorderSizePixel = 0
imageLabel.Position = UDim2.new(0.5, 0, 0.3499999940395355, 0)
imageLabel.Size = UDim2.new(1, 47, 1, 47)
imageLabel.ZIndex = 0
imageLabel.Image = "rbxassetid://6015897843"
imageLabel.ImageColor3 = Color3.new(0, 0, 0)
imageLabel.ImageTransparency = 0.5
_C12[1] = Enum.ScaleType.Slice
imageLabel.ScaleType = _C12[1]
imageLabel.SliceCenter = Rect.new(49, 49, 450, 450)
local frame5 = Instance.new("Frame")
frame5.Name = "Main"
frame5.Parent = imageLabel
frame5.AnchorPoint = Vector2.new(0.5, 0.5)
frame5.BackgroundColor3 = Color3.new(0, 0, 0)
frame5.BackgroundTransparency = 0.5
frame5.BorderColor3 = Color3.new(0, 0, 0)
frame5.BorderSizePixel = 0
frame5.Position = UDim2.new(0.5, 0, 0.5, 0)
frame5.Size = UDim2.new(1, -50, 1, -55)
r8 = Instance.new("UIStroke")
r8.Parent = frame5
r8.Color = Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)
r8.Thickness = 2.5
local textLabel8 = Instance.new("TextLabel")
textLabel8.Name = "Top2"
textLabel8.Parent = frame5
textLabel8.AnchorPoint = Vector2.new(0.5, 0)
textLabel8.BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
textLabel8.BackgroundTransparency = 1
textLabel8.Position = UDim2.new(0.5, 0, 0, 10)
textLabel8.Size = UDim2.new(0, 300, 0, 18)
_varargs = Enum.FontStyle.Normal
textLabel8.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel8.Text = "Real Kid Hub - Kaitun"
textLabel8.TextColor3 = Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)
textLabel8.TextSize = 16
r2 = bit32.bor(bit32.bor(r2 + 3078462540, 0) + 1408190893, 0)
textLabel8.TextWrapped = true
_C12[1] = Instance.new("TextLabel")
_C12[1].Name = "DiscordLink"
_C12[1].Parent = frame5
_C12[1].BackgroundTransparency = 1
_C12[1].Position = UDim2.new(0, 14, 0, 27)
_C12[1].Size = UDim2.new(1, -28, 0, 15)
_varargs = Enum.FontStyle.Normal
_C12[1].FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
_C12[1].Text = "DISCORD.GG/S8R9B5NFSU"
_C12[1].TextColor3 = Color3.new(0.3137255012989044, 0.7843137383460999, 1)
_C12[1].TextSize = 10
_C12[1].TextXAlignment = Enum.TextXAlignment.Left
local textLabel9 = Instance.new("TextLabel")
textLabel9.Name = "Under"
textLabel9.Parent = frame5
textLabel9.AnchorPoint = Vector2.new(0.5, 0)
textLabel9.BackgroundColor3 = Color3.new(1, 1, 1)
textLabel9.BackgroundTransparency = 0.9990000128746033
textLabel9.BorderColor3 = Color3.new(0, 0, 0)
textLabel9.BorderSizePixel = 0
textLabel9.Position = UDim2.new(0.5, 0, 0, 30)
textLabel9.Size = UDim2.new(0, 450, 0, 18)
_varargs = Enum.FontStyle.Normal
textLabel9.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, _varargs)
textLabel9.Text = " Status : Loading"
r2 = bit32.bor(r2 + 2174158801, 0)
textLabel9.TextColor3 = Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)
textLabel9.TextSize = 16
_C12[1] = Instance.new("TextLabel")
_C12[1].Parent = r9
_C12[1].AnchorPoint = Vector2.new(0.5, 0.5)
_C12[1].BackgroundColor3 = Color3.new(0.6392157077789307, 0.6352941393852234, 0.6470588445663452)
_C12[1].BackgroundTransparency = 1
_C12[1].BorderSizePixel = 0
_C12[1].Position = UDim2.new(0.5, 0, -0.02500000037252903, 0)
_C12[1].Size = UDim2.new(0, 210, 0, 50)
r16 = Enum.FontWeight.Bold
_varargs = Enum.FontStyle.Normal
r14 = Font.new("rbxasset://fonts/families/GothamSSm.json", r16, _varargs)
_C12[1].FontFace = r14
_C12[1].Text = ""
_C12[1].TextColor3 = Color3.new(0.529411792755127, 0.8078431487083435, 0.9803921580314636)
_C12[1].TextSize = 16
r8 = Instance.new("UIStroke")
r8.Parent = _C12[1]
r8.Thickness = 1
r9 = Instance.new("UIGradient")
r9.Parent = r8
local r18 = {}
r19 = NumberSequenceKeypoint.new(0, 0)
r20 = NumberSequenceKeypoint.new(0, 0)
r21 = table.pack(NumberSequenceKeypoint.new(1, 0))
r18[1] = r19
r18[2] = r20
table.move(r21, 1, r21.n, 3, r18)
r9.Transparency = NumberSequence.new(r18)
local r51 = {
    Background = Color3.new(0.03921568766236305, 0.05882352963089943, 0.0941176488995552),
    Surface = Color3.new(0.06666667014360428, 0.09803921729326248, 0.14901961386203766),
    SurfaceAlt = Color3.new(0.08627451211214066, 0.13333334028720856, 0.20000000298023224),
    Border = Color3.new(0.16862745583057404, 0.25882354378700256, 0.3607843220233917),
    Primary = Color3.new(0.11764705926179886, 0.5647059082984924, 1),
    PrimarySoft = Color3.new(0.3176470696926117, 0.6941176652908325, 1),
    Text = Color3.new(0.9372549057006836, 0.9686274528503418, 1),
    Muted = Color3.new(0.5568627715110779, 0.6509804129600525, 0.7490196228027344),
}
u53 = bit32.bxor(r2, 3813395534)
uIGradient = Crypto_UICorner_46
u54 = bit32.bxor(r2, 4009315386)
r36 = Crypto_UIStroke_71
u54 = bit32.bxor(u54, bit32.bxor(r2, 4113774548))
u55 = 1282480403 - 1197205752
u53 = bit32.bxor(u53, bit32.bxor(r2, 3958179747))
r9 = Crypto_Frame_220(uIGradient2, r51, uIGradient, r36)
u56 = bit32.bxor(r2, 3870823239)
_varargs = function(arg1, arg2, arg3, arg4)
    arg1.Parent = arg2
    arg1.AnchorPoint = Vector2.new(0, 0)
    arg1.Position = UDim2.new(0, 12, 0, 10)
    arg1.Size = UDim2.new(1, -24, 0, 20)
    arg1.BackgroundTransparency = 1
    arg1.Text = string.upper(arg3)
    arg1.TextColor3 = r51.PrimarySoft
    arg1.TextSize = 12
    arg1.TextXAlignment = Enum.TextXAlignment.Left
    arg1.TextYAlignment = Enum.TextYAlignment.Center
end

u57 = bit32.bor(0 - 3984622312, 0)
r33 = function(arg1, arg2)
    arg1.BackgroundTransparency = 1
    arg1.Size = UDim2.new(1, 0, 0, 19)
    arg1.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    arg1.TextColor3 = r51.Text
    arg1.TextSize = 13
    arg1.TextXAlignment = Enum.TextXAlignment.Left
    arg1.TextYAlignment = Enum.TextYAlignment.Center
end

frame2.Size = UDim2.new(0, 620, 0, 420)
uIGradient2.Size = UDim2.new(1, -24, 1, -24)
_C12[1] = r51.Background
uIGradient2.BackgroundColor3 = _C12[1]
uIGradient2.BackgroundTransparency = 0.24
uIGradient2.BorderSizePixel = 0
local r3 = uIGradient(uIGradient2, 24, 0 + 48325731)
uIGradient(r10, 40, 48325731)
r36(uIGradient2, r51.Primary, bit32.bor(1081151490 + 3582334318, 0), 1.5, 0.05)
r25.Visible = false
r26.Visible = false
r10.ImageTransparency = 0.45
_C32[1].AnchorPoint = Vector2.new(0, 0)
_C12[1] = 0
_C32[1].Position = UDim2.new(0, 16, 0, 12)
_C32[1].Size = UDim2.new(1, -32, 0, 22)
_C32[1].Text = "REAL KID HUB"
_C32[1].TextColor3 = r51.Text
_C32[1].TextSize = 17
_C32[1].TextXAlignment = Enum.TextXAlignment.Left
_C32[1].TextYAlignment = Enum.TextYAlignment.Center
r10 = Instance.new("TextLabel")
r10.Name = "Subtitle"
r10.Parent = uIGradient2
r10.Position = UDim2.new(0, 16, 0, 35)
r10.Size = UDim2.new(1, -32, 0, 16)
r10.BackgroundTransparency = 1
r14 = bit32.bxor(r3, 245370935)
u56 = bit32.bxor(u56, r14)
u55 = bit32.bxor(u55, 1081151490 - 657262473)
r2 = bit32.bor(3723251531 + r2 + (__imul32(2639786003, r14) + __imul32(2639786003, bit32.bnot(r14))), 0)
r21 = Enum.FontStyle.Normal
r18 = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, r21)
r10.FontFace = r18
r10.Text = "KAITUN ACCOUNT DASHBOARD"
r10.TextColor3 = r51.Muted
r10.TextSize = 10
_C12[1] = Enum.TextXAlignment.Left
r10.TextXAlignment = _C12[1]
r19 = Instance.new("Frame")
r19.Name = "HeaderAccent"
r19.Parent = uIGradient2
r19.AnchorPoint = Vector2.new(1, 0)
r19.Position = UDim2.new(1, -16, 0, 17)
r19.Size = UDim2.new(0, 42, 0, 4)
r19.BackgroundColor3 = r51.Primary
r19.BorderSizePixel = 0
uIGradient(r19, 2, bit32.bxor(r3, 328695864))
u22 = UDim2.new(0, 14, 0, 62)
r19, r20 = r9("AccountPanel", bit32.bxor(r3, 385083828), u22, UDim2.new(0.5, -21, 0, 132))
local r4 = r20
r8 = r19
u22 = UDim2.new(0.5, 7, 0, 62)
r19, r20 = r9("ItemsPanel", bit32.bxor(r2, 637706933), u22, UDim2.new(0.5, -21, 0, 132))
local r6 = r20
_C12[1] = r19
u22 = UDim2.new(0, 14, 0, 208)
r23 = UDim2.new(1, -28, 0, 168)
r19, r20 = r9("ProgressPanel", 126160367, u22, r23)
local r1 = r20
r16 = r19
_varargs(_C13[1], r8, "Account stats", 230538139)
_varargs(r24, _C12[1], "Top weapons", bit32.bxor(r4, 380187382))
_C13[1] = Instance.new("Frame")
_C13[1].Name = "Content"
_C13[1].Parent = r8
_C13[1].Position = UDim2.new(0, 12, 0, 39)
_C13[1].Size = UDim2.new(1, -24, 1, -48)
_C13[1].BackgroundTransparency = 1
r8 = Instance.new("UIListLayout")
u57 = bit32.bxor(u57, 45055904)
r8.Parent = _C13[1]
r8.Padding = UDim.new(0, 1)
r14 = bit32.band(1081151490, r4)
r10 = Enum.SortOrder.LayoutOrder
r8.SortOrder = r10
r8 = {}
r9 = ipairs
r25 = r8
r25[1] = textLabel5
r25[2] = textLabel6
r25[3] = textLabel4
r25[4] = textLabel7
r24, r25, r26 = r9(r8)
for k, v in __tfor_prep(r24, r25, r26) do
    r8, r9 = k, v
    r9.Parent = _C13[1]
    r9.LayoutOrder = r8
    r33(r9, bit32.bxor(r6, 446365334))
end

r31.Parent = _C12[1]
r31.Position = UDim2.new(0, 12, 0, 39)
r2 = bit32.bor(r2 + r3, 0)
r31.Size = UDim2.new(1, -24, 1, -48)
r31.BackgroundTransparency = 1
r8 = Instance.new("UIListLayout")
r8.Parent = r31
r8.Padding = UDim.new(0, 5)
r9 = 1643560792 // 6
r10 = Enum.SortOrder.LayoutOrder
r8.SortOrder = r10
r8 = ipairs
_C12[1] = { textLabel, textLabel2, textLabel3 }
_C13[1] = r8
_C13[1], r14, r15 = _C13[1](_C12[1])
for k, v in __tfor_prep(_C13[1], r14, r15) do
    _C13[1], r14 = k, v
    r14.LayoutOrder = _C13[1]
    _C12[1] = string.format
    r8 = _C12[1]("Item slot %02d", _C13[1])
    r14.Text = r8
    r9 = r51.Muted
    r14.TextColor3 = r9
    r33(r14, bit32.bxor(r1, 446365334))
end

r8 = Instance.new
r9 = r8("TextLabel")
r9.Name = "SectionTitle"
r9.Parent = r16
r9.Position = UDim2.new(0, 12, 0, 10)
r9.Size = UDim2.new(1, -24, 0, 20)
r9.BackgroundTransparency = 1
r14 = Enum.FontWeight.Bold
r15 = Enum.FontStyle.Normal
_C13[1] = "rbxasset://fonts/families/GothamSSm.json"
_C12[1] = Font.new(_C13[1], r14, r15)
r9.FontFace = _C12[1]
r9.Text = "ACCOUNT PROGRESS"
r9.TextColor3 = r51.PrimarySoft
r9.TextSize = 12
r10 = Enum.TextXAlignment.Left
r9.TextXAlignment = r10
if r3 ~= 498562719 then
    r9 = Instance.new("Frame")
    r9.Name = "Content"
    r9.Parent = r16
    r9.Position = UDim2.new(0, 12, 0, 39)
    r9.Size = UDim2.new(1, -24, 1, -51)
    r9.BackgroundTransparency = 1
    r8 = Instance.new("UIGridLayout")
    r8.Parent = r9
    r8.CellPadding = UDim2.new(0, 8, 0, 8)
    r8.CellSize = UDim2.new(0.33329999446868896, -6, 0, 48)
    r8.FillDirectionMaxCells = 3
    _C12[1] = Enum.SortOrder.LayoutOrder
    r8.SortOrder = _C12[1]
    r8 = 3529506816
    r16, _varargs, r18 = ipairs(frame3)
    _tfor_fn[3], _tfor_st[3], _tfor_var[3] = __tfor_prep(r16, _varargs, r18)
    local k, v = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
    _tfor_var[3] = k
    if _tfor_var[3] ~= nil then
        r16, _varargs = k, v
        local _pc3 = 8701242
        while _pc3 do
            if _pc3 == 8701242 then
                _varargs.Parent = r9
                _varargs.LayoutOrder = r16
                _varargs.Size = UDim2.new(0, 0, 0, 0)
                r10 = UDim2.new()
                _varargs.Position = r10
                r10 = r51.SurfaceAlt
                _varargs.BackgroundColor3 = r10
                _varargs.BackgroundTransparency = 0
                _varargs.BorderSizePixel = 0
                r8 = Font.new
                r14 = Enum.FontWeight.Medium
                _C12[1] = Enum.FontStyle
                r15 = _C12[1].Normal
                _pc3 = 8701649
            elseif _pc3 == 8700925 then
                r8 = Instance.new
                r10 = r8("UIScale")
                _C32[1] = game
                r31 = _C32[1]:GetService("UserInputService")
                if r31.TouchEnabled then
                    r21 = r31.KeyboardEnabled and 1 or 0.75
                else
                    r21 = 1
                end

                r2 -= 334561753
                r10.Name = "ResponsiveScale"
                r10.Parent = frame2
                _C12[1] = fn_283(r10, r21)
                u22 = bit32.bxor(345992247, 273926798 + 32067016)
                _C12[1]()
                if workspace.CurrentCamera then
                    _C32[1] = workspace.CurrentCamera
                    r31 = _C32[1]:GetPropertyChangedSignal("ViewportSize")
                    r31:Connect(_C12[1])
                end

                frame4.Position = UDim2.new(0.5, 0, 0, 44)
                _C12[1] = r2
                frame4.Size = UDim2.new(1, -24, 0, 84)
                r8 = Instance.new("UISizeConstraint")
                r8.MinSize = Vector2.new(260, 84)
                r8.MaxSize = Vector2.new(390, 84)
                r8.Parent = frame4
                r8 = Instance.new("UIScale")
                r8.Scale = r21
                r8.Parent = frame4
                imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                imageLabel.Size = UDim2.new(1, 32, 1, 32)
                imageLabel.ImageTransparency = 0.62
                frame5.Size = UDim2.new(1, -32, 1, -32)
                frame5.BackgroundColor3 = r51.Background
                frame5.BackgroundTransparency = 0.3
                frame5.BorderSizePixel = 0
                _C12[1] = uIGradient
                _C13[1] = frame5
                _C12[1](_C13[1], 20, 48325731)
                _C12[1] = r36
                _C13[1] = frame5
                _C12[1](_C13[1], r51.Primary, bit32.bxor(r6, 249801757), 1.25, 0.1)
                textLabel8.Position = UDim2.new(0, 14, 0, 9)
                textLabel8.Size = UDim2.new(1, -28, 0, 17)
                textLabel8.AnchorPoint = Vector2.new(0, 0)
                textLabel8.Text = "REAL KID HUB  /  KAITUN"
                _C12[1] = r3
                textLabel8.TextColor3 = r51.PrimarySoft
                textLabel8.TextSize = 11
                textLabel8.TextXAlignment = Enum.TextXAlignment.Left
                textLabel9.Position = UDim2.new(0, 14, 0, 45)
                _C12[1] = r2 + r1
                textLabel9.Size = UDim2.new(1, -28, 0, 20)
                textLabel9.AnchorPoint = Vector2.new(0, 0)
                textLabel9.TextColor3 = r51.Text
                textLabel9.TextSize = 12
                textLabel9.TextXAlignment = Enum.TextXAlignment.Left
                textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
                r9 = Instance.new("ScreenGui")
                _C13[1] = Instance.new("Frame")
                r2 = bit32.bor(_C12[1], 0)
                _C12[1] = Instance.new("UICorner")
                r23 = Instance.new("ImageLabel")
                r24 = Instance.new("TextButton")
                r9.Name = "Real Kid Hub Btn"
                _C32[1] = game
                r9.Parent = _C32[1]:GetService("CoreGui")
                r9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                r9.DisplayOrder = 10
                _C13[1].Name = "dut dit"
                _C13[1].Parent = r9
                _C13[1].AnchorPoint = Vector2.new(0.10000000149011612, 0.10000000149011612)
                _C13[1].BackgroundColor3 = r51.Primary
                _C13[1].Position = UDim2.new(0, 20, 0.10000000149011612, -6)
                _C13[1].Size = UDim2.new(0, 48, 0, 48)
                _C13[1].Active = true
                _C13[1].Draggable = true
                _C12[1].CornerRadius = UDim.new(0, 12)
                _C12[1].Parent = _C13[1]
                r23.Parent = _C13[1]
                r23.AnchorPoint = Vector2.new(0.5, 0.5)
                r23.BackgroundTransparency = 1
                r23.Position = UDim2.new(0.5, 0, 0.5, 0)
                r23.Size = UDim2.new(0, 40, 0, 40)
                r23.Image = "rbxassetid://96220014754961"
                _C12[1] = r36
                _C12[1](_C13[1], r51.PrimarySoft, bit32.bxor(r1, 249801757), 1.5, 0.1)
                r24.Parent = _C13[1]
                r24.BackgroundTransparency = 1
                r24.Size = UDim2.new(1, 0, 1, 0)
                r2 = bit32.bor(r2 + r3, 0)
                r24.Font = Enum.Font.SourceSans
                r24.Text = ""
                r24.TextColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
                _C32[1] = game
                r31 = _C32[1]:GetService("TweenService")
                game:GetService("VirtualInputManager")
                _C12[1] = false
                _varargs = Enum.EasingDirection.Out
                r14 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, _varargs)
                _C32[1] = false
                r15 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0.18 })
                r16 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0 })
                r9 = r24.MouseButton1Down
                r8 = r9.Connect
                _C13[1] = bit32.bor(520983004 + 4067714552, 0)
                r25 = UDim2.new(0, 40, 0, 40)
                r26 = UDim2.new(0, 30, 0, 30)
                _varargs = Build__varargs_2(_C12, r31, r23, r14, r25, r26, _C32, r16, r15, screenGui, blurEffect, _C13)
                _C13[1] = bit32.bxor(_C13[1], 520983004 - 148361817)
                r8(r9, _varargs)
                r42.LevelLabel = textLabel5
                r42.BeliLabel = textLabel4
                r42.FragmentLabel = textLabel7
                r42.RaceLabel = textLabel6
                _varargs = {}
                _varargs[1] = textLabel
                _varargs[2] = textLabel2
                _varargs[3] = textLabel3
                r42.InventoryLabels = _varargs
                r42.ProgressLabels = frame3
                r8 = r2 + 109154259 ~= 185872156
                if r8 then
                    break
                end

                _pc3 = 8701649
            elseif _pc3 == 8701649 then
                _C13[1] = "rbxasset://fonts/families/GothamSSm.json"
                _C12[1] = r8(_C13[1], r14, r15)
                _varargs.FontFace = _C12[1]
                r10 = r51.Muted
                _varargs.TextColor3 = r10
                _varargs.TextSize = 11
                r10 = Enum.TextXAlignment.Center
                _varargs.TextXAlignment = r10
                r10 = Enum.TextYAlignment.Center
                _varargs.TextYAlignment = r10
                _varargs.TextWrapped = true
                _C12[1] = uIGradient
                _C13[1] = _varargs
                _C12[1](_C13[1], 6, bit32.bxor(r2, 807401430))
                u22 = bit32.bxor(r4, 249801757)
                r21 = r51.Border
                r36(_varargs, r21, u22, 1, 0.3)
                local k, v = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                _tfor_var[3] = k
                if _tfor_var[3] ~= nil then
                    r16, _varargs = k, v
                    _pc3 = 8701242
                else
                    _pc3 = 8700925
                end
            else
                break
            end
        end

        r42.StatusLabel = textLabel9
        r42.Theme = r51
        _C12 = { _C12[1] }
        _C32 = { _C32[1] }
        _C13 = { _C13[1] }
        return r42
    end

    local _pc2 = 8700925
    while _pc2 do
        if _pc2 == 8700925 then
            while true do
                r8 = Instance.new
                r10 = r8("UIScale")
                _C32[1] = game
                r31 = _C32[1]:GetService("UserInputService")
                if r31.TouchEnabled then
                    r21 = r31.KeyboardEnabled and 1 or 0.75
                else
                    r21 = 1
                end

                r2 -= 334561753
                r10.Name = "ResponsiveScale"
                r10.Parent = frame2
                _C12[1] = fn_283(r10, r21)
                u22 = bit32.bxor(345992247, 273926798 + 32067016)
                _C12[1]()
                if workspace.CurrentCamera then
                    _C32[1] = workspace.CurrentCamera
                    r31 = _C32[1]:GetPropertyChangedSignal("ViewportSize")
                    r31:Connect(_C12[1])
                end

                frame4.Position = UDim2.new(0.5, 0, 0, 44)
                _C12[1] = r2
                frame4.Size = UDim2.new(1, -24, 0, 84)
                r8 = Instance.new("UISizeConstraint")
                r8.MinSize = Vector2.new(260, 84)
                r8.MaxSize = Vector2.new(390, 84)
                r8.Parent = frame4
                r8 = Instance.new("UIScale")
                r8.Scale = r21
                r8.Parent = frame4
                imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                imageLabel.Size = UDim2.new(1, 32, 1, 32)
                imageLabel.ImageTransparency = 0.62
                frame5.Size = UDim2.new(1, -32, 1, -32)
                frame5.BackgroundColor3 = r51.Background
                frame5.BackgroundTransparency = 0.3
                frame5.BorderSizePixel = 0
                _C12[1] = uIGradient
                _C13[1] = frame5
                _C12[1](_C13[1], 20, 48325731)
                _C12[1] = r36
                _C13[1] = frame5
                _C12[1](_C13[1], r51.Primary, bit32.bxor(r6, 249801757), 1.25, 0.1)
                textLabel8.Position = UDim2.new(0, 14, 0, 9)
                textLabel8.Size = UDim2.new(1, -28, 0, 17)
                textLabel8.AnchorPoint = Vector2.new(0, 0)
                textLabel8.Text = "REAL KID HUB  /  KAITUN"
                _C12[1] = r3
                textLabel8.TextColor3 = r51.PrimarySoft
                textLabel8.TextSize = 11
                textLabel8.TextXAlignment = Enum.TextXAlignment.Left
                textLabel9.Position = UDim2.new(0, 14, 0, 45)
                _C12[1] = r2 + r1
                textLabel9.Size = UDim2.new(1, -28, 0, 20)
                textLabel9.AnchorPoint = Vector2.new(0, 0)
                textLabel9.TextColor3 = r51.Text
                textLabel9.TextSize = 12
                textLabel9.TextXAlignment = Enum.TextXAlignment.Left
                textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
                r9 = Instance.new("ScreenGui")
                _C13[1] = Instance.new("Frame")
                r2 = bit32.bor(_C12[1], 0)
                _C12[1] = Instance.new("UICorner")
                r23 = Instance.new("ImageLabel")
                r24 = Instance.new("TextButton")
                r9.Name = "Real Kid Hub Btn"
                _C32[1] = game
                r9.Parent = _C32[1]:GetService("CoreGui")
                r9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                r9.DisplayOrder = 10
                _C13[1].Name = "dut dit"
                _C13[1].Parent = r9
                _C13[1].AnchorPoint = Vector2.new(0.10000000149011612, 0.10000000149011612)
                _C13[1].BackgroundColor3 = r51.Primary
                _C13[1].Position = UDim2.new(0, 20, 0.10000000149011612, -6)
                _C13[1].Size = UDim2.new(0, 48, 0, 48)
                _C13[1].Active = true
                _C13[1].Draggable = true
                _C12[1].CornerRadius = UDim.new(0, 12)
                _C12[1].Parent = _C13[1]
                r23.Parent = _C13[1]
                r23.AnchorPoint = Vector2.new(0.5, 0.5)
                r23.BackgroundTransparency = 1
                r23.Position = UDim2.new(0.5, 0, 0.5, 0)
                r23.Size = UDim2.new(0, 40, 0, 40)
                r23.Image = "rbxassetid://96220014754961"
                _C12[1] = r36
                _C12[1](_C13[1], r51.PrimarySoft, bit32.bxor(r1, 249801757), 1.5, 0.1)
                r24.Parent = _C13[1]
                r24.BackgroundTransparency = 1
                r24.Size = UDim2.new(1, 0, 1, 0)
                r2 = bit32.bor(r2 + r3, 0)
                r24.Font = Enum.Font.SourceSans
                r24.Text = ""
                r24.TextColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
                _C32[1] = game
                r31 = _C32[1]:GetService("TweenService")
                game:GetService("VirtualInputManager")
                _C12[1] = false
                _varargs = Enum.EasingDirection.Out
                r14 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, _varargs)
                _C32[1] = false
                r15 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0.18 })
                r16 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0 })
                r9 = r24.MouseButton1Down
                r8 = r9.Connect
                _C13[1] = bit32.bor(520983004 + 4067714552, 0)
                r25 = UDim2.new(0, 40, 0, 40)
                r26 = UDim2.new(0, 30, 0, 30)
                _varargs = Build__varargs_2(_C12, r31, r23, r14, r25, r26, _C32, r16, r15, screenGui, blurEffect, _C13)
                _C13[1] = bit32.bxor(_C13[1], 520983004 - 148361817)
                r8(r9, _varargs)
                r42.LevelLabel = textLabel5
                r42.BeliLabel = textLabel4
                r42.FragmentLabel = textLabel7
                r42.RaceLabel = textLabel6
                _varargs = {}
                _varargs[1] = textLabel
                _varargs[2] = textLabel2
                _varargs[3] = textLabel3
                r42.InventoryLabels = _varargs
                r42.ProgressLabels = frame3
                r8 = r2 + 109154259 ~= 185872156
                if r8 then
                    break
                end

                while true do
                    _C13[1] = "rbxasset://fonts/families/GothamSSm.json"
                    _C12[1] = r8(_C13[1], r14, r15)
                    _varargs.FontFace = _C12[1]
                    r10 = r51.Muted
                    _varargs.TextColor3 = r10
                    _varargs.TextSize = 11
                    r10 = Enum.TextXAlignment.Center
                    _varargs.TextXAlignment = r10
                    r10 = Enum.TextYAlignment.Center
                    _varargs.TextYAlignment = r10
                    _varargs.TextWrapped = true
                    _C12[1] = uIGradient
                    _C13[1] = _varargs
                    _C12[1](_C13[1], 6, bit32.bxor(r2, 807401430))
                    u22 = bit32.bxor(r4, 249801757)
                    r21 = r51.Border
                    r36(_varargs, r21, u22, 1, 0.3)
                    local k, v = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
                    _tfor_var[3] = k
                    if _tfor_var[3] == nil then
                        break
                    end

                    r16, _varargs = k, v
                    _varargs.Parent = r9
                    _varargs.LayoutOrder = r16
                    _varargs.Size = UDim2.new(0, 0, 0, 0)
                    r10 = UDim2.new()
                    _varargs.Position = r10
                    r10 = r51.SurfaceAlt
                    _varargs.BackgroundColor3 = r10
                    _varargs.BackgroundTransparency = 0
                    _varargs.BorderSizePixel = 0
                    r8 = Font.new
                    r14 = Enum.FontWeight.Medium
                    _C12[1] = Enum.FontStyle
                    r15 = _C12[1].Normal
                end
            end

            break
        end

        break
    end

    r42.StatusLabel = textLabel9
    r42.Theme = r51
    _C12 = { _C12[1] }
    _C32 = { _C32[1] }
    _C13 = { _C13[1] }
    return r42
end

while true do
    r24.TextColor3 = Color3.new(0.10588235408067703, 0.16470588743686676, 0.2078431397676468)
    _C32[1] = game
    r31 = _C32[1]:GetService("TweenService")
    game:GetService("VirtualInputManager")
    _C12[1] = false
    _varargs = Enum.EasingDirection.Out
    r14 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, _varargs)
    _C32[1] = false
    r15 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0.18 })
    r16 = r31:Create(_C13[1], r14, { BackgroundTransparency = 0 })
    r9 = r24.MouseButton1Down
    r8 = r9.Connect
    _C13[1] = bit32.bor(520983004 + 4067714552, 0)
    r25 = UDim2.new(0, 40, 0, 40)
    r26 = UDim2.new(0, 30, 0, 30)
    _varargs = Build__varargs_2(_C12, r31, r23, r14, r25, r26, _C32, r16, r15, screenGui, blurEffect, _C13)
    _C13[1] = bit32.bxor(_C13[1], 520983004 - 148361817)
    r8(r9, _varargs)
    r42.LevelLabel = textLabel5
    r42.BeliLabel = textLabel4
    r42.FragmentLabel = textLabel7
    r42.RaceLabel = textLabel6
    _varargs = {}
    _varargs[1] = textLabel
    _varargs[2] = textLabel2
    _varargs[3] = textLabel3
    r42.InventoryLabels = _varargs
    r42.ProgressLabels = frame3
    r8 = r2 + 109154259 ~= 185872156
    if r8 then
        break
    end

    while true do
        _C13[1] = "rbxasset://fonts/families/GothamSSm.json"
        _C12[1] = r8(_C13[1], r14, r15)
        _varargs.FontFace = _C12[1]
        r10 = r51.Muted
        _varargs.TextColor3 = r10
        _varargs.TextSize = 11
        r10 = Enum.TextXAlignment.Center
        _varargs.TextXAlignment = r10
        r10 = Enum.TextYAlignment.Center
        _varargs.TextYAlignment = r10
        _varargs.TextWrapped = true
        _C12[1] = uIGradient
        _C13[1] = _varargs
        _C12[1](_C13[1], 6, bit32.bxor(r2, 807401430))
        u22 = bit32.bxor(r4, 249801757)
        r21 = r51.Border
        r36(_varargs, r21, u22, 1, 0.3)
        local k, v = _tfor_fn[3](_tfor_st[3], _tfor_var[3])
        _tfor_var[3] = k
        if _tfor_var[3] == nil then
            break
        end

        r16, _varargs = k, v
        _varargs.Parent = r9
        _varargs.LayoutOrder = r16
        _varargs.Size = UDim2.new(0, 0, 0, 0)
        r10 = UDim2.new()
        _varargs.Position = r10
        r10 = r51.SurfaceAlt
        _varargs.BackgroundColor3 = r10
        _varargs.BackgroundTransparency = 0
        _varargs.BorderSizePixel = 0
        r8 = Font.new
        r14 = Enum.FontWeight.Medium
        _C12[1] = Enum.FontStyle
        r15 = _C12[1].Normal
    end

    r8 = Instance.new
    r10 = r8("UIScale")
    _C32[1] = game
    r31 = _C32[1]:GetService("UserInputService")
    if r31.TouchEnabled then
        r21 = r31.KeyboardEnabled and 1 or 0.75
    else
        r21 = 1
    end

    r2 -= 334561753
    r10.Name = "ResponsiveScale"
    r10.Parent = frame2
    _C12[1] = fn_283(r10, r21)
    u22 = bit32.bxor(345992247, 273926798 + 32067016)
    _C12[1]()
    if workspace.CurrentCamera then
        _C32[1] = workspace.CurrentCamera
        r31 = _C32[1]:GetPropertyChangedSignal("ViewportSize")
        r31:Connect(_C12[1])
    end

    frame4.Position = UDim2.new(0.5, 0, 0, 44)
    _C12[1] = r2
    frame4.Size = UDim2.new(1, -24, 0, 84)
    r8 = Instance.new("UISizeConstraint")
    r8.MinSize = Vector2.new(260, 84)
    r8.MaxSize = Vector2.new(390, 84)
    r8.Parent = frame4
    r8 = Instance.new("UIScale")
    r8.Scale = r21
    r8.Parent = frame4
    imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    imageLabel.Size = UDim2.new(1, 32, 1, 32)
    imageLabel.ImageTransparency = 0.62
    frame5.Size = UDim2.new(1, -32, 1, -32)
    frame5.BackgroundColor3 = r51.Background
    frame5.BackgroundTransparency = 0.3
    frame5.BorderSizePixel = 0
    _C12[1] = uIGradient
    _C13[1] = frame5
    _C12[1](_C13[1], 20, 48325731)
    _C12[1] = r36
    _C13[1] = frame5
    _C12[1](_C13[1], r51.Primary, bit32.bxor(r6, 249801757), 1.25, 0.1)
    textLabel8.Position = UDim2.new(0, 14, 0, 9)
    textLabel8.Size = UDim2.new(1, -28, 0, 17)
    textLabel8.AnchorPoint = Vector2.new(0, 0)
    textLabel8.Text = "REAL KID HUB  /  KAITUN"
    _C12[1] = r3
    textLabel8.TextColor3 = r51.PrimarySoft
    textLabel8.TextSize = 11
    textLabel8.TextXAlignment = Enum.TextXAlignment.Left
    textLabel9.Position = UDim2.new(0, 14, 0, 45)
    _C12[1] = r2 + r1
    textLabel9.Size = UDim2.new(1, -28, 0, 20)
    textLabel9.AnchorPoint = Vector2.new(0, 0)
    textLabel9.TextColor3 = r51.Text
    textLabel9.TextSize = 12
    textLabel9.TextXAlignment = Enum.TextXAlignment.Left
    textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
    r9 = Instance.new("ScreenGui")
    _C13[1] = Instance.new("Frame")
    r2 = bit32.bor(_C12[1], 0)
    _C12[1] = Instance.new("UICorner")
    r23 = Instance.new("ImageLabel")
    r8 = Instance.new
    r24 = r8("TextButton")
    r9.Name = "Real Kid Hub Btn"
    _C32[1] = game
    r31 = _C32[1]:GetService("CoreGui")
    r9.Parent = r31
    r9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    r9.DisplayOrder = 10
    _C13[1].Name = "dut dit"
    _C13[1].Parent = r9
    _C13[1].AnchorPoint = Vector2.new(0.10000000149011612, 0.10000000149011612)
    _C13[1].BackgroundColor3 = r51.Primary
    _C13[1].Position = UDim2.new(0, 20, 0.10000000149011612, -6)
    _C13[1].Size = UDim2.new(0, 48, 0, 48)
    _C13[1].Active = true
    _C13[1].Draggable = true
    _C12[1].CornerRadius = UDim.new(0, 12)
    _C12[1].Parent = _C13[1]
    r23.Parent = _C13[1]
    r23.AnchorPoint = Vector2.new(0.5, 0.5)
    r23.BackgroundTransparency = 1
    r23.Position = UDim2.new(0.5, 0, 0.5, 0)
    r23.Size = UDim2.new(0, 40, 0, 40)
    r23.Image = "rbxassetid://96220014754961"
    _C12[1] = r36
    r14 = r51.PrimarySoft
    _C12[1](_C13[1], r14, bit32.bxor(r1, 249801757), 1.5, 0.1)
    r24.Parent = _C13[1]
    r24.BackgroundTransparency = 1
    r24.Size = UDim2.new(1, 0, 1, 0)
    r2 = bit32.bor(r2 + r3, 0)
    r9 = Enum.Font.SourceSans
    r24.Font = r9
    r24.Text = ""
end

r42.StatusLabel = textLabel9
r42.Theme = r51
return r42
