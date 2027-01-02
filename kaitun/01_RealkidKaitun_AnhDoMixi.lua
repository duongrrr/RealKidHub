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

local function Crypto_Island_13(v11, v10, v31, cell4, v37)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local u2
        local v1, v3, v4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17
        local r19, r21
        r5 = nil
        local _pc = 22701148
        while _pc do
            if _pc == 22701148 then
                r6 = pcall
                r7 = function()
                    local r3
                    local r2 = require(v11[1].Modules.Net)
                    r2, r3 = r2.RemoteFunction, r2
                    r2 = r2(r3, "RequestNextRaidHint")
                    r2, r3 = r2.InvokeServer, r2
                    return r2(r3)
                end

                u2 = bit32.bxor(408646090, 447884719)
                r10, r11 = r6(r7)
                _pc = r10 and 22701105 or 22701125
            elseif _pc == 22700017 then
                r6 = type(v4)
                _pc = r6 == "table" and 22700025 or 22700300
            elseif _pc == 22700025 then
                r7 = v4.Island
                r6 = type(r7)
                _pc = r6 == "string" and 22700180 or 22700300
            elseif _pc == 22700055 then
                r7 = v4.Seconds
                r6 = tonumber(r7)
                _pc = r6 ~= nil and 22700853 or 22700300
            elseif _pc == 22700064 then
                _pc = v4.State == "Triggered" and 22700853 or 22700055
            elseif _pc == 22700089 then
                r6 = v4.Boss
                r6, r7 = r6.find, r6
                r6 = r6(r7, "%S")
                _pc = r6 and 22700170 or 22700300
            elseif _pc == 22700121 then
                r6 = v4.State
                r6, r7 = r6.find, r6
                r6 = r6(r7, "%S")
                _pc = r6 and 22700064 or 22700300
            elseif _pc == 22700142 then
                r7 = v4.Boss
                r6 = type(r7)
                _pc = r6 == "string" and 22700089 or 22700300
            elseif _pc == 22700170 then
                r7 = v4.State
                r6 = type(r7)
                _pc = r6 == "string" and 22700121 or 22700300
            elseif _pc == 22700180 then
                r6 = v4.Island
                r6, r7 = r6.find, r6
                r6 = r6(r7, "%S")
                _pc = r6 and 22700142 or 22700300
            elseif _pc == 22700236 then
                r7 = r6
                _pc = 22700604
            elseif _pc == 22700300 then
                warn("[Secret Hint] Invalid raid hint payload")
                _pc = 22700888
            elseif _pc == 22700377 then
                r8 = "Secret Hint: " .. r7.Island
                if r8 then
                    r5, r6, r7 = r7, r5, r6
                else
                    r8 = nil
                    r5, r6, r7 = r7, r5, r6
                end

                _pc = 22700612
            elseif _pc == 22700416 then
                r6 = not r5
                if r5 then
                    r6 = v3 < r5.SpawnAt
                end

                _pc = r6 and 22700949 or 22700423
            elseif _pc == 22700423 then
                _pc = v3 >= r5.SpawnAt + 300 and 22700949 or 22700877
            elseif _pc == 22700454 then
                r6 = v4
                if r6 then
                    if v4.State == "Triggered" then
                        r6 = nil
                    else
                        r7 = v4.Seconds
                        r6 = tonumber(r7)
                        if r6 then
                            if r6 <= 0 then
                                r6 = nil
                            else
                                r6 = v4
                            end
                        else
                            r6 = v4
                        end
                    end
                end

                if r5 and v3 >= r5.SpawnAt + 300 then
                    r5 = nil
                end

                _pc = 22701055
            elseif _pc == 22700459 then
                _pc = v3 < r5.SpawnAt + 300 and 22700734 or 22700454
            elseif _pc == 22700604 then
                r8 = nil
                r5, r6, r7 = r7, r5, r6
                _pc = 22700612
            elseif _pc == 22700612 then
                r9, r10, r11 = pairs(v31)
                _tfor_fn[9], _tfor_st[9], _tfor_var[9] = __tfor_prep(r9, r10, r11)
                while true do
                    _tfor_var[9] = _tfor_fn[9](_tfor_st[9], _tfor_var[9])
                    if _tfor_var[9] == nil then
                        break
                    end

                    v1 = _tfor_var[9]
                    r14 = v1
                    r14, r15 = r14.sub, r14
                    r14 = r14(r15, 1, 13)
                    if r14 == "Secret Hint: " and v1 ~= r8 then
                        r14 = cell4[1]
                        r14(v1)
                    end
                end

                if r8 then
                    r17 = r5.State
                    r12 = { ["State"] = r17 }
                    r19 = r5.Boss
                    r12.Boss = r19
                    r21 = r5.Island
                    r12.Island = r21
                    r12.Seconds = r7
                    v37("SecretHint", r8, nil, r12)
                    r5 = r6
                else
                    r5 = r6
                end

                _pc = 22700888
            elseif _pc == 22700624 then
                r8 = r6.Seconds
                r7 = tonumber(r8)
                _pc = r6.State == "Triggered" and 22701057 or 22700722
            elseif _pc == 22700690 then
                r8 = r7 <= 180
                r6, r7 = r7, r6
                _pc = r8 and 22700377 or 22700604
            elseif _pc == 22700711 then
                r6, r7 = r7, r6
                _pc = 22700604
            elseif _pc == 22700722 then
                r8 = r7
                r6, r7 = r7, r6
                if r8 then
                    r8 = r6
                    r5, r6, r7 = r7, r5, r6
                    r8 = r8 >= 0
                    r5, r6 = r6, r5
                else
                    r6, r7, r8 = r7, r8, r6
                end

                _pc = r8 and 22700690 or 22700711
            elseif _pc == 22700734 then
                r6 = r5.SpawnAt - v3
                r12 = r5.Island
                r7 = { ["Island"] = r12 }
                r14 = r5.Boss
                r7.Boss = r14
                r8 = r6 <= 0 and "Triggered" or "Dormant"
                r7.State = r8
                r10 = math.max(0, r6)
                r7.Seconds = r10
                r6 = r7
                if v3 >= r5.SpawnAt + 300 then
                    r5 = nil
                end

                _pc = 22701055
            elseif _pc == 22700853 then
                r6 = v10
                r6, r7 = r6.GetServerTimeNow, r6
                r6 = r6(r7)
                v3 = r6
                _pc = v4 and 22700416 or 22700877
            elseif _pc == 22700877 then
                _pc = r5 and 22700459 or 22700454
            elseif _pc == 22700888 then
                r6 = task.wait
                if r5 then
                    r5, r6 = r6, r5
                    r9 = v10
                    r9, r10 = r9.GetServerTimeNow, r9
                    r7 = math.clamp
                    r8 = r6.SpawnAt + 300
                    r9 = r9(r10)
                    r8 -= r9
                    r7 = r7(r8, 1, 15)
                    r5, r6 = r6, r5
                    r7 = r7 or 15
                else
                    r7 = 15
                end

                r6(r7)
                _pc = 22701148
            elseif _pc == 22700916 then
                r7 = v4.Seconds
                r6 = tonumber(r7)
                _pc = r6 <= 0 and 22700987 or 22701011
            elseif _pc == 22700949 then
                r10 = v4.Island
                r5 = { ["Island"] = r10 }
                r12 = v4.Boss
                r5.Boss = r12
                _pc = v4.State == "Triggered" and 22700987 or 22700916
            elseif _pc == 22700969 then
                r5.SpawnAt = r6
                _pc = 22700459
            elseif _pc == 22700987 then
                r6 = math.floor(v3 / 3600) * 3600
                _pc = r6 and 22700969 or 22701011
            elseif _pc == 22701011 then
                r6 = math.floor
                r8 = v4.Seconds
                r7 = tonumber(r8)
                r9 = r6((v3 + r7) / 3600 + 0.5)
                r6 = r9 * 3600
                _pc = 22700969
            elseif _pc == 22701055 then
                _pc = r6 and 22700624 or 22700236
            elseif _pc == 22701057 then
                r6, r7 = r7, r6
                _pc = 22700377
            elseif _pc == 22701105 then
                v4 = r11
                _pc = r11 == nil and 22700853 or 22700017
            elseif _pc == 22701125 then
                warn("[Secret Hint] Raid hint RPC failed")
                v4 = nil
                _pc = 22700853
            else
                break
            end
        end
    end
end

local function Helper_FindFirstChild_86(cell1, v12, cell3, cell4, cell5)
    return function()
        local v1, v2, r3, r4, r5, r6, r9, r10
        r3 = cell1[1]
        r3, r4 = r3.FindFirstChild, r3
        r3 = r3(r4, "Remotes")
        if r3 then
            r3, r4 = r3.FindFirstChild, r3
            r3 = r3(r4, "CommF_")
            if r3 then
                r3, r4 = r3.InvokeServer, r3
                r3 = r3(r4, "LegendarySwordDealer", "1")
                if table.find(v12, r3) ~= nil then
                    cell3[1]("Sword", r3)
                    cell4[1] = 45
                end

                r4, r5, r6 = ipairs(v12)
                for k, v in __tfor_prep(r4, r5, r6) do
                    v1, v2 = k, v
                    if v2 ~= r3 then
                        r9 = cell5[1]
                        r9(v2)
                    end
                end
            end
        end
    end
end

local function Loader_PlaceId_18(v19, v11, v37, cell4)
    return function()
        local _C2 = { nil }
        local v1, r3, r4, r5, r6
        if game.PlaceId ~= 4442272183 and game.PlaceId ~= 79091703265657 then
            return
        end

        r3 = {}
        v1 = r3
        r3[1] = "Shizu"
        r3[2] = "Oroshi"
        r3[3] = "Saishi"
        while true do
            if not v19() then
                break
            end

            _C2[1] = 25
            r4 = Helper_FindFirstChild_86(v11, v1, v37, _C2, cell4)
            pcall(r4)
            task.wait(_C2[1])
            _C2 = { _C2[1] }
        end
    end
end

local function fn_63()
end

local function Http_type_36(v14)
    return function(arg1, arg2)
        local _C1 = { arg1 }
        local _C2 = { arg2 }
        local u3
        local r5
        u3 = nil
        local r4 = _C1[1].type == "SecretHint"
        if r4 then
            u3 = r4
        else
            r4 = tostring(_C1[1].name)
            r4, r5 = r4.sub, r4
            r4 = r4(r5, 1, 13)
            u3 = r4 == "Secret Hint: "
        end

        if v14 then
            task.spawn(function()
                local _C1 = { nil }
                local r2
                _C1[1] = false
                local r3 = pcall(fn_63)
                if r3 then
                    r2 = r3
                else
                    r2 = r3
                    if u3 then
                        warn("[Secret Hint] HTTP request failed")
                    end
                end

                if _C2[1] then
                    r3 = _C2[1]
                    if r2 then
                        r2 = _C1[1]
                    end

                    r3(r2)
                end
            end)

            return
        end

        if u3 then
            warn("[Secret Hint] HTTP request unavailable")
        end

        if _C2[1] then
            _C2[1](false)
        end
    end
end

local function fn_52(arg1)
    local r3 = arg1 or ""
    local r2 = tostring(r3)
    return tostring(#r2) .. ":" .. r2
end

local function Helper_char_53(arg1)
    local _strChar = string.char
    local r3 = bit32.rshift(arg1, 24)
    local r4 = bit32.band(bit32.rshift(arg1, 16), 255)
    local r5 = bit32.band(bit32.rshift(arg1, 8), 255)
    local r6 = table.pack(bit32.band(arg1, 255))
    return _strChar(r3, r4, r5, table.unpack(r6, 1, r6.n))
end

local function Helper_FindFirstChild_32(cell1, v32, cell3, cell4, cell5, cell6, v25, cell8, v15, cell10, cell11, cell12)
    return function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v16, v17
        local v18, v19, v20, v21, v22, v23, v24, r25, r26, r27, r28, r29, r30, r31, r32, r33
        local r34, r35, r36, r37
        r25 = cell1[1]
        r25, r26 = r25.FindFirstChild, r25
        r25 = r25(r26, "_WorldOrigin")
        if r25 then
            r25, r26 = r25.FindFirstChild, r25
            r25 = r25(r26, "Locations")
        end

        r26 = cell1[1]
        r26, r27 = r26.FindFirstChild, r26
        r26 = r26(r27, "Map")
        r27, r28, r29 = ipairs(v32)
        r25, r26 = r26, r25
        _tfor_fn[27], _tfor_st[27], _tfor_var[27] = __tfor_prep(r27, r28, r29)
        local _pc = 1002316
        while _pc do
            if _pc == 1002316 then
                local k, v = _tfor_fn[27](_tfor_st[27], _tfor_var[27])
                _tfor_var[27] = k
                if _tfor_var[27] ~= nil then
                    v1, v2 = k, v
                    _pc = 1000035
                else
                    break
                end
            elseif _pc == 1000035 then
                r32 = r26
                r25, r26 = r26, r25
                _pc = r32 and 1000076 or 1000022
            elseif _pc == 1000022 then
                r32 = cell4[1]
                r32(v2)
                r25, r26 = r26, r25
                _pc = 1002316
            elseif _pc == 1000076 then
                r32 = r25
                r32, r33 = r32.FindFirstChild, r32
                r32 = r32(r33, v2)
                _pc = r32 and 1000091 or 1000061
            elseif _pc == 1000061 then
                r25, r26 = r26, r25
                r32 = cell4[1]
                r32(v2)
                _pc = 1002316
            elseif _pc == 1000091 then
                r25, r26 = r26, r25
                cell3[1]("Island", v2)
                _pc = 1002316
            else
                break
            end
        end

        if r25 then
            r25, r26 = r25.FindFirstChild, r25
            if r25(r26, "KitsuneIsland") then
                cell3[1]("Island", "Kitsune Island")
            else
                r25 = cell4[1]
                r25("Kitsune Island")
            end
        else
            r25 = cell4[1]
            r25("Kitsune Island")
        end

        if cell5[1] then
            r25 = {}
            v18 = r25
            r25.Demonic = false
            v18.Burning = false
            v18.Crystal = false
            v18.Skyward = false
            r27 = game
            r27, r28 = r27.GetService, r27
            r27 = r27(r28, "CollectionService")
            v17 = r27
            r27, r28, r29 = ipairs({ "DarkMirror", "DungeonRift", "DemonicReveal" })
            r25 = r27
            _tfor_fn[25], _tfor_st[25], _tfor_var[25] = __tfor_prep(r25, r28, r29)
            local _pc2 = 1001004
            while _pc2 do
                if _pc2 == 1001004 then
                    local k, v = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
                    _tfor_var[25] = k
                    if _tfor_var[25] ~= nil then
                        v5, v6 = k, v
                        _pc2 = 1001034
                    else
                        break
                    end
                elseif _pc2 == 1001034 then
                    r31 = v17
                    r31, r32 = r31.GetTagged, r31
                    r30, r31, r32 = ipairs(r31(r32, v6))
                    _tfor_fn[30], _tfor_st[30], _tfor_var[30] = __tfor_prep(r30, r31, r32)
                    _pc2 = 1001424
                elseif _pc2 == 1001424 then
                    local k, v = _tfor_fn[30](_tfor_st[30], _tfor_var[30])
                    _tfor_var[30] = k
                    if _tfor_var[30] ~= nil then
                        v3, v4 = k, v
                        _pc2 = 1001108
                    else
                        _pc2 = 1001004
                    end
                elseif _pc2 == 1001108 then
                    r35 = v4
                    r35, r36 = r35.IsDescendantOf, r35
                    r35 = r35(r36, cell1[1])
                    _pc2 = r35 and 1001307 or 1001424
                elseif _pc2 == 1001307 then
                    r25 = v4
                    _pc2 = v4 and 1001261 or 1001424
                elseif _pc2 == 1001261 then
                    v22 = r25
                    _pc2 = 1001078
                elseif _pc2 == 1001078 then
                    _pc2 = v22 and 1001338 or 1001496
                elseif _pc2 == 1001496 then
                    r25 = v22
                    _pc2 = 1001134
                elseif _pc2 == 1001338 then
                    r25 = v22 ~= cell1[1]
                    _pc2 = 1001134
                elseif _pc2 == 1001134 then
                    _pc2 = r25 and 1001491 or 1001424
                elseif _pc2 == 1001491 then
                    r35 = v22
                    r35, r36 = r35.GetAttribute, r35
                    r35 = r35(r36, "Theme")
                    v19 = r35
                    r36 = r35
                    r35 = v18[r36]
                    _pc2 = r35 == nil and 1001383 or 1001165
                elseif _pc2 == 1001165 then
                    r35 = v22
                    r35, r36 = r35.GetAttribute, r35
                    r35 = r35(r36, "DemonicStage")
                    v20 = r35
                    r35 = v22
                    r35, r36 = r35.GetAttribute, r35
                    r35 = r35(r36, "RiftDeadline") == nil
                    _pc2 = r35 and 1001389 or 1001053
                elseif _pc2 == 1001053 then
                    r25 = r35
                    _pc2 = 1001178
                elseif _pc2 == 1001389 then
                    r36 = v22
                    r36, r37 = r36.GetAttribute, r36
                    r36 = table.pack(r36(r37, "RiftEntered"))
                    r35 = tonumber(table.unpack(r36, 1, r36.n))
                    _pc2 = r35 and 1001400 or 1001319
                elseif _pc2 == 1001400 then
                    r36 = r35 == 0
                    r25 = r36
                    _pc2 = r36 and 1001319 or 1001355
                elseif _pc2 == 1001319 then
                    r36 = v22
                    r36, r37 = r36.GetAttribute, r36
                    r36 = table.pack(r36(r37, "RiftCrossing"))
                    r35 = tonumber(table.unpack(r36, 1, r36.n))
                    _pc2 = r35 and 1001366 or 1001105
                elseif _pc2 == 1001366 then
                    r25 = r35 == 0
                    _pc2 = 1001355
                elseif _pc2 == 1001355 then
                    _pc2 = r25 and 1001105 or 1001215
                elseif _pc2 == 1001105 then
                    r25 = v20 ~= "Opening"
                    _pc2 = 1001215
                elseif _pc2 == 1001215 then
                    _pc2 = r25 and 1001083 or 1001202
                elseif _pc2 == 1001083 then
                    r25 = v20 ~= "Open"
                    _pc2 = 1001202
                elseif _pc2 == 1001202 then
                    _pc2 = r25 and 1001208 or 1001178
                elseif _pc2 == 1001208 then
                    r25 = v20 ~= "Closing"
                    _pc2 = 1001178
                elseif _pc2 == 1001178 then
                    r36 = v18[v19]
                    _pc2 = r36 and 1001473 or 1001417
                elseif _pc2 == 1001473 then
                    r25 = r36
                    _pc2 = 1001417
                elseif _pc2 == 1001417 then
                    v18[v19] = r25
                    _pc2 = 1001424
                elseif _pc2 == 1001383 then
                    v22 = v22.Parent
                    _pc2 = 1001078
                else
                    break
                end
            end

            r25, r26, r27 = pairs(v18)
            _tfor_fn[25], _tfor_st[25], _tfor_var[25] = __tfor_prep(r25, r26, r27)
            local _pc2 = 1001563
            while _pc2 do
                if _pc2 == 1001563 then
                    local k, v = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
                    _tfor_var[25] = k
                    if _tfor_var[25] ~= nil then
                        v7, v8 = k, v
                        _pc2 = 1001540
                    else
                        break
                    end
                elseif _pc2 == 1001540 then
                    _pc2 = v8 and 1001589 or 1001551
                elseif _pc2 == 1001551 then
                    r30 = cell4[1]
                    r30(v7 .. " Lair")
                    _pc2 = 1001563
                elseif _pc2 == 1001589 then
                    cell3[1]("Island", v7 .. " Lair")
                    _pc2 = 1001563
                else
                    break
                end
            end
        end

        v16 = {}
        r25 = false
        r26 = false
        r27 = cell1[1]
        r27, r28 = r27.FindFirstChild, r27
        r27 = r27(r28, "Enemies")
        if r27 then
            r27, r28 = r27.GetChildren, r27
            r26, r27, r28 = ipairs(r27(r28))
            v21 = false
            v24 = false
            r25 = r26
            r26 = r27
            _tfor_fn[25], _tfor_st[25], _tfor_var[25] = __tfor_prep(r25, r26, r28)
            local _pc2 = 22702241
            while _pc2 do
                if _pc2 == 22702241 then
                    local k, v = _tfor_fn[25](_tfor_st[25], _tfor_var[25])
                    _tfor_var[25] = k
                    if _tfor_var[25] ~= nil then
                        v9, v10 = k, v
                        _pc2 = 22702128
                    else
                        break
                    end
                elseif _pc2 == 22701648 then
                    _pc2 = v10.Name == "PirateBrigade" and 22701764 or 22701677
                elseif _pc2 == 22701677 then
                    r25 = v10.Name == "PirateGrandBrigade"
                    _pc2 = 22701737
                elseif _pc2 == 22701715 then
                    r25 = v24
                    _pc2 = 22702216
                elseif _pc2 == 22701737 then
                    _pc2 = r25 and 22701764 or 22701715
                elseif _pc2 == 22701764 then
                    r30 = v10
                    r30, r31 = r30.FindFirstChild, r30
                    r30 = r30(r31, "Health")
                    if r30 then
                        if v10.Health.Value > 0 then
                            r30 = v10
                            r30, r31 = r30.FindFirstChild, r30
                            r30 = r30(r31, "Engine")
                            r25 = r30 and true or v24
                        else
                            r25 = v24
                        end
                    else
                        r25 = v24
                    end

                    _pc2 = 22702216
                elseif _pc2 == 22702128 then
                    _pc2 = cell6[1] and 22702203 or 22701715
                elseif _pc2 == 22702203 then
                    r30 = not v24
                    r25 = r30
                    if r30 then
                        r30 = v10
                        r30, r31 = r30.IsA, r30
                        r30 = r30(r31, "Model")
                        r25 = r30
                    end

                    _pc2 = r25 and 22701648 or 22701737
                elseif _pc2 == 22702216 then
                    r31 = v10
                    r31, r32 = r31.FindFirstChildOfClass, r31
                    r31 = r31(r32, "Humanoid")
                    if r31 then
                        r32 = r31.Health > 0
                        r26 = r32
                        if r32 then
                            r31 = v10
                            r31, r32 = r31.FindFirstChild, r31
                            r31 = r31(r32, "HumanoidRootPart")
                            r26 = r31
                        end

                        if r26 then
                            r34 = v10.Name
                            v16[r34] = true
                            if cell5[1] then
                                if v21 then
                                    v24 = r25
                                else
                                    r32 = v10
                                    r32, r33 = r32.IsA, r32
                                    r32 = r32(r33, "Model")
                                    if r32 then
                                        if v10.Name == "Oni2" or v10.Name == "rip_indra True Form" then
                                            v24 = r25
                                        else
                                            r32 = v10.Name
                                            r32, r33 = r32.find, r32
                                            r32 = r32(r33, "Boss")
                                            if r32 then
                                                v24 = r25
                                            else
                                                r32 = v10.Name
                                                r32, r33 = r32.find, r32
                                                r32 = r32(r33, "Friend")
                                                if r32 then
                                                    v24 = r25
                                                else
                                                    r32 = v10.Name
                                                    r32, r33 = r32.find, r32
                                                    r32 = r32(r33, "Wraith")
                                                    if r32 then
                                                        v24 = r25
                                                    elseif (r26.Position - v25).Magnitude < 1000 then
                                                        v21 = true
                                                        v24 = r25
                                                    else
                                                        v24 = r25
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        v24 = r25
                                    end
                                end
                            else
                                v24 = r25
                            end
                        else
                            v24 = r25
                        end
                    else
                        v24 = r25
                    end

                    _pc2 = 22702241
                else
                    break
                end
            end

            v23 = v21
            r25 = v24
        else
            v23 = r26
        end

        r27 = cell8[1]
        r27, r28 = r27.GetChildren, r27
        r26, r27, r28 = ipairs(r27(r28))
        _tfor_fn[26], _tfor_st[26], _tfor_var[26] = __tfor_prep(r26, r27, r28)
        while true do
            local k, v = _tfor_fn[26](_tfor_st[26], _tfor_var[26])
            _tfor_var[26] = k
            if _tfor_var[26] == nil then
                break
            end

            v11, v12 = k, v
            if cell6[1] and not r25 then
                r31 = v12
                r31, r32 = r31.IsA, r31
                if r31(r32, "Model") and (v12.Name == "PirateBrigade" or v12.Name == "PirateGrandBrigade") then
                    r25 = true
                end
            end

            r31 = v12
            r31, r32 = r31.FindFirstChildOfClass, r31
            r31 = r31(r32, "Humanoid")
            if r31 and r31.Health > 0 then
                r31 = v12
                r31, r32 = r31.FindFirstChild, r31
                r31 = r31(r32, "HumanoidRootPart")
                if r31 then
                    r33 = v12.Name
                    v16[r33] = true
                end
            end
        end

        r26, r27, r28 = ipairs(v15)
        _tfor_fn[26], _tfor_st[26], _tfor_var[26] = __tfor_prep(r26, r27, r28)
        local _pc = 22700286
        while _pc do
            if _pc == 22700286 then
                local k, v = _tfor_fn[26](_tfor_st[26], _tfor_var[26])
                _tfor_var[26] = k
                if _tfor_var[26] ~= nil then
                    v13, v14 = k, v
                    _pc = 22700496
                else
                    break
                end
            elseif _pc == 22700253 then
                _pc = v14 ~= "rip_indra" and 22700652 or 22700286
            elseif _pc == 22700496 then
                _pc = cell5[1] and 22700590 or 22700253
            elseif _pc == 22700590 then
                if v16[v14] then
                    cell3[1]("Boss", v14)
                else
                    r31 = cell4[1]
                    r31(v14)
                end

                _pc = 22700286
            elseif _pc == 22700652 then
                _pc = v14 ~= "rip_indra True Form" and 22700590 or 22700286
            else
                break
            end
        end

        if cell6[1] then
            if r25 then
                cell3[1]("Event", "Battle Plans")
            else
                r25 = cell4[1]
                r25("Battle Plans")
            end
        end

        if cell5[1] then
            if v23 then
                cell10[1] = true
                r25 = os.time()
                cell11[1] = r25
            elseif cell10[1] then
                r25 = os.time()
                if r25 - cell11[1] > 500 then
                    cell10[1] = false
                end
            end

            if cell10[1] then
                cell3[1]("Event", "Pirate Raid")
            else
                r25 = cell4[1]
                r25("Pirate Raid")
            end

            r25 = cell12[1].ClockTime
            r26 = cell12[1]
            r26, r27 = r26.FindFirstChildOfClass, r26
            r26 = r26(r27, "Sky")
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    _pc2 = r26 and 800239 or 8000405
                elseif _pc2 == 800234 then
                    r27 = 30 - r25
                    _pc2 = r27 and 8000638 or 800742
                elseif _pc2 == 800239 then
                    r26 = r26.MoonTextureId
                    _pc2 = r26 and 800571 or 8000405
                elseif _pc2 == 800485 then
                    r27 = 18 - r25
                    _pc2 = r27 and 8000638 or 800234
                elseif _pc2 == 800490 then
                    _pc2 = r25 <= 12 and 800485 or 800234
                elseif _pc2 == 800571 then
                    _pc2 = r26 == "http://www.roblox.com/asset/?id=9709149052" and 800490 or 800742
                elseif _pc2 == 800742 then
                    r27 = r26 == "http://www.roblox.com/asset/?id=9709149431"
                    if r27 then
                        r27 = r25 > 12
                        if r27 then
                            r27 = r25 <= 18
                            if r27 then
                                r28 = r25
                                r25, r26 = r26, r25
                                r27 = 18 - r28
                                r25, r26 = r26, r25
                                if r27 then
                                    r27 = r27 <= 6
                                end
                            end
                        end
                    end

                    _pc2 = 8000385
                elseif _pc2 == 8000358 then
                    cell3[1]("Event", "Near Full Moon")
                    r29 = cell4[1]
                    r29("Full Moon 5/5")
                    break
                elseif _pc2 == 8000385 then
                    r28 = r26 == "http://www.roblox.com/asset/?id=9709149431"
                    if r28 then
                        r26 = r27
                        r27 = r25 <= 5
                        if r27 then
                            r25 = r26
                            r26 = r27
                        else
                            r25, r26 = r26, r25
                            r26 = r26 > 18
                        end
                    else
                        r25 = r27
                        r26 = r28
                    end

                    _pc2 = r25 and 8000358 or 8000529
                elseif _pc2 == 8000405 then
                    cell4[1]("Near Full Moon")
                    r25 = cell4[1]
                    r25("Full Moon 5/5")
                    break
                elseif _pc2 == 8000529 then
                    _pc2 = r26 and 8000602 or 8000405
                elseif _pc2 == 8000602 then
                    cell3[1]("Event", "Full Moon 5/5")
                    r25 = cell4[1]
                    r25("Near Full Moon")
                    break
                elseif _pc2 == 8000638 then
                    r27 = r27 <= 6
                    _pc2 = 8000385
                else
                    break
                end
            end
        end
    end
end

local function Loader_Awakened_Ice_Admiral_55(v19, v10, v37, cell4, v22, v21, v11, cell8, cell9, v12)
    return function()
        local v1, v2, v3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16
        r4 = {}
        v1 = r4
        r4[1] = "Awakened Ice Admiral"
        r4[2] = "Tide Keeper"
        r4[3] = "Tyrant of the Skies"
        r4[4] = "rip_indra"
        r4[5] = "Dough King"
        r4[6] = "Diablo"
        r4[7] = "Deandre"
        r4[8] = "Urban"
        r4[9] = "rip_indra True Form"
        r4[10] = "Cake Prince"
        r4[11] = "Darkbeard"
        r4[12] = "Cursed Captain"
        r4[13] = "Soul Reaper"
        r4[14] = "Core"
        r4[15] = "Cake Queen"
        v2 = Vector3.new(-5543, 313, -2964)
        r4 = {}
        v3 = r4
        r4[1] = "Mirage Island"
        r4[2] = "Prehistoric Island"
        while true do
            if not v19() then
                break
            end

            r5 = Helper_FindFirstChild_32(v10, v3, v37, cell4, v22, v21, v2, v11, v1, cell8, cell9, v12)
            pcall(r5)
            task.wait(7)
        end
    end
end

local function Helper_WaitForChild_61(v15, v19, cell3, cell4)
    return function()
        local u4
        local v1, v2, v3, r5, r6, r7, r8, r11, r12
        r5 = v15
        r5, r6 = r5.WaitForChild, r5
        r5 = r5(r6, "PlayerGui", 10)
        if r5 then
            r5, r6 = r5.WaitForChild, r5
            r5 = r5(r6, "Notifications", 10)
            if not r5 then
                return
            end

            if not v19[1]() then
                return
            end

            r6 = function(arg1)
                local r3
                local r2 = arg1
                r2, r3 = r2.IsA, r2
                r2 = r2(r3, "TextLabel")
                if r2 and arg1.Text then
                    r2 = string.lower(arg1.Text)
                    r3 = string.find(r2, "pirates have been spotted")
                    local _pc3 = -1
                    while _pc3 do
                        if _pc3 == -1 then
                            _pc3 = r3 and 22700053 or 1000037
                        elseif _pc3 == 800115 then
                            r3 = string.find(r2, "good job")
                            if r3 then
                                _pc3 = 8000087
                            else
                                break
                            end
                        elseif _pc3 == 800126 then
                            cell3[1] = false
                            break
                        elseif _pc3 == 1000037 then
                            r3 = string.find(r2, "pirates are raiding")
                            _pc3 = r3 and 22700053 or 22700139
                        elseif _pc3 == 8000087 then
                            cell3[1] = false
                            break
                        elseif _pc3 == 22700053 then
                            cell3[1] = true
                            r2 = os.time()
                            cell4[1] = r2
                            break
                        elseif _pc3 == 22700139 then
                            r3 = string.find(r2, "stopped raiding")
                            _pc3 = r3 and 800126 or 800115
                        else
                            break
                        end
                    end
                end
            end

            v3 = r6
            r7 = r5
            r7, r8 = r7.GetChildren, r7
            r6, r7, r8 = ipairs(r7(r8))
            for k, v in __tfor_prep(r6, r7, r8) do
                v1, v2 = k, v
                v3(v2)
            end

            u4 = nil
            r5 = r5.ChildAdded
            r5, r6 = r5.Connect, r5
            u4 = r5(r6, function(arg1)
                local r3
                local r2
                if v19[1]() then
                    v3(arg1)
                    return
                end

                r2 = u4
                r2, r3 = r2.Disconnect, r2
                r2(r3)
            end)
        end
    end
end

local function Helper_JobId_120(v16, v18, v17)
    return function()
        local r3
        local r2 = game.JobId == v16
        if r2 then
            r3 = not v18
            r2 = (v18 and v18.__RealKidWebhookToken == v17) or r3
        end

        return r2
    end
end

local function Helper_FindFirstChild_506(cell1, v12, cell3, cell4, cell5)
    return function()
        local v1, v2, r3, r4, r5, r6, r9, r10
        r3 = cell1[1]
        r3, r4 = r3.FindFirstChild, r3
        if r3(r4, "Remotes") then
            r3 = cell1[1].Remotes
            r3, r4 = r3.FindFirstChild, r3
            r3 = r3(r4, "CommF_")
            if r3 then
                r3, r4 = r3.InvokeServer, r3
                r3 = r3(r4, "ColorsDealer", "1")
                if table.find(v12, r3) then
                    cell3[1]("Color", r3)
                    cell4[1] = 45
                end

                r4, r5, r6 = ipairs(v12)
                for k, v in __tfor_prep(r4, r5, r6) do
                    v1, v2 = k, v
                    if v2 ~= r3 then
                        r9 = cell5[1]
                        r9(v2)
                    end
                end
            end
        end
    end
end

local function Loader_Snow_White_238(v19, v11, v37, cell4)
    return function()
        local _C2 = { nil }
        local v1, r3, r4, r5, r6
        r3 = {}
        v1 = r3
        r3[1] = "Snow White"
        r3[2] = "Pure Red"
        r3[3] = "Winter Sky"
        while true do
            if not v19() then
                break
            end

            _C2[1] = 25
            r4 = Helper_FindFirstChild_506(v11, v1, v37, _C2, cell4)
            pcall(r4)
            task.wait(_C2[1])
            _C2 = { _C2[1] }
        end
    end
end

local function Helper_Tool_367(arg1)
    local r3
    local r2 = arg1
    r2, r3 = r2.IsA, r2
    r2 = r2(r3, "Tool")
    local _pc = -1
    while _pc do
        if _pc == -1 then
            _pc = r2 and 22700099 or 1000034
        elseif _pc == 800077 then
            r2 = arg1
            r2, r3 = r2.FindFirstChild, r2
            r2 = r2(r3, "Handle")
            if not r2 then
                r2 = arg1
                r2, r3 = r2.FindFirstChildWhichIsA, r2
                r2 = r2(r3, "BasePart")
            end

            r2 = r2 ~= nil
            break
        elseif _pc == 1000034 then
            r2 = arg1
            r2, r3 = r2.IsA, r2
            r2 = r2(r3, "Model")
            if r2 then
                _pc = 22700099
            else
                break
            end
        elseif _pc == 22700099 then
            r2 = arg1.Name
            r2, r3 = r2.sub, r2
            r2 = r2(r3, -6)
            _pc = r2 == " Fruit" and 800077 or 22700129
        elseif _pc == 22700129 then
            r2 = arg1.Name == "Fruit "
            if r2 then
                _pc = 800077
            else
                break
            end
        else
            break
        end
    end

    return r2
end

local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
local _C35 = { nil }
local u36
local u38
local _C41 = { nil }
local _C42 = { nil }
local u43
local u49
local u50
local u53
local u56
local u59
local u60
local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17
local v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33
local v34, v37, v39, v40, v44, v45, v46, v47, v48, v51, v52, v54, v55, v57, v58, r61
local r62, r63, r64, r65, r66, r67, r68, r70, r71, r72, r73, r74, r75, r107
v7 = 475255467
r61 = {
    [2753915549] = true,
    [85211729168715] = true,
    [4442272183] = true,
    [79091703265657] = true,
    [7449423635] = true,
    [100117331123089] = true,
}
if r61[game.PlaceId] then
    v8 = "https://realkidapi.online/api.php"
    r61 = game
    r61, r62 = r61.GetService, r61
    r61 = r61(r62, "HttpService")
    v9 = r61
    r61 = game
    r61, r62 = r61.GetService, r61
    r61 = r61(r62, "Workspace")
    v10 = r61
    v7 = bit32.bxor(v7, 2017249419)
    r62 = game
    r62, r63 = r62.GetService, r62
    r62 = r62(r63, "ReplicatedStorage")
    v11 = r62
    r62 = game
    r62, r63 = r62.GetService, r62
    r62 = r62(r63, "Lighting")
    v12 = r62
    r62 = game
    r62, r63 = r62.GetService, r62
    r62 = r62(r63, "Players")
    v13 = r62
    r62 = request
    if r62 then
        v14 = r62
    else
        r61 = http_request
        if r61 then
            v14 = r61
        elseif syn then
            r61 = syn.request
            if r61 then
                v14 = r61
            elseif fluxus then
                r61 = fluxus.request
                if r61 then
                    v14 = r61
                else
                    r61 = http
                    if r61 then
                        v14 = http.request
                    else
                        v14 = r61
                    end
                end
            else
                r61 = http
                if r61 then
                    v14 = http.request
                else
                    v14 = r61
                end
            end
        elseif fluxus then
            r61 = fluxus.request
            if r61 then
                v14 = r61
            else
                r61 = http
                if r61 then
                    v14 = http.request
                else
                    v14 = r61
                end
            end
        else
            r61 = http
            if r61 then
                v14 = http.request
            else
                v14 = r61
            end
        end
    end

    r61 = v13.LocalPlayer
    v15 = r61
    if not r61.Character then
        r61 = v15.CharacterAdded
        r61, r62 = r61.Wait, r61
        r61(r62)
    end

    r62 = game.JobId or ""
    r61 = tostring(r62)
    v16 = r61
    r61 = v9
    r61, r62 = r61.GenerateGUID, r61
    r61 = r61(r62, false)
    v17 = r61
    r61 = getgenv
    if r61 then
        r61 = getgenv()
        v18 = r61
        if r61 then
            if v18.__RealKidWebhookJob == v16 and v18.__RealKidWebhookActive then
                return
            end

            v18.__RealKidWebhookJob = v16
            v18.__RealKidWebhookActive = true
            v18.__RealKidWebhookToken = v17
        end
    else
        v18 = r61
    end

    r61 = Helper_JobId_120(v16, v18, v17)
    v19 = r61
    v20 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
    r61 = game.PlaceId == 2753915549
    if r61 then
        v21 = r61
    else
        v21 = game.PlaceId == 85211729168715
    end

    r61 = game.PlaceId == 7449423635
    if r61 then
        v22 = r61
    else
        v22 = game.PlaceId == 100117331123089
    end

    r61 = function(arg1)
        local v2, v3, v4, v5, r6, r7, r8, r9, r12, r13, r14, r15, r16, r17, r18, r19
        local r20
        v3 = {}
        r6 = 0
        for v2 = 1, #arg1, 3 do
            r12 = arg1
            r12, r13 = r12.byte, r12
            r15, r16, r17 = r12(r13, v2, v2 + 2)
            if r16 then
                r7 = r17
                r8 = r6
                r6 = r15
                r9 = r16
            else
                r7 = r17
                r8 = r6
                r6 = r15
                r9 = 0
            end

            r7 = r7 or 0
            if v2 + 1 > #arg1 then
                v4 = 2
                r8 = r7
                r7 = r9
            elseif v2 + 2 > #arg1 then
                v4 = 1
                r8 = r7
                r7 = r9
            else
                v4 = r8
                r8 = r7
                r7 = r9
            end

            v5 = r6 * 65536 + r7 * 256 + r8
            r15 = v20
            r15, r16 = r15.sub, r15
            r15 = r15(r16, math.floor(v5 / 262144) % 64 + 1, math.floor(v5 / 262144) % 64 + 1)
            v3[#v3 + 1] = r15
            r17 = v20
            r17, r18 = r17.sub, r17
            r19 = math.floor(v5 / 4096)
            r20 = math.floor(v5 / 4096)
            r17 = r17(r18, r19 % 64 + 1, r20 % 64 + 1)
            v3[#v3 + 1] = r17
            r18 = #v3 + 1
            if v4 >= 2 then
                r6 = r18
                r7 = "="
            else
                r6 = r18
                r12 = v20
                r12, r13 = r12.sub, r12
                r14 = math.floor(v5 / 64)
                r15 = math.floor(v5 / 64)
                r12 = r12(r13, r14 % 64 + 1, r15 % 64 + 1)
                r7 = r12
            end

            v3[r6] = r7
            r13 = #v3 + 1
            if v4 >= 1 then
                r6 = r13
                r7 = "="
            else
                r6 = r13
                r12 = v20
                r12, r13 = r12.sub, r12
                r12 = r12(r13, v5 % 64 + 1, v5 % 64 + 1)
                r7 = r12
            end

            v3[r6] = r7
            r6 = v4
        end

        return table.concat(v3)
    end

    v23 = r61
    v24 = {}
    r107 = v24
    r107[1] = 1116352408
    r107[2] = 1899447441
    r107[3] = 3049323471
    r107[4] = 3921009573
    r107[5] = 961987163
    r107[6] = 1508970993
    r107[7] = 2453635748
    r107[8] = 2870763221
    r107[9] = 3624381080
    r107[10] = 310598401
    r107[11] = 607225278
    r107[12] = 1426881987
    r107[13] = 1925078388
    r107[14] = 2162078206
    r107[15] = 2614888103
    r107[16] = 3248222580
    r107[17] = 3835390401
    r107[18] = 4022224774
    r107[19] = 264347078
    r107[20] = 604807628
    r107[21] = 770255983
    r107[22] = 1249150122
    r107[23] = 1555081692
    r107[24] = 1996064986
    r107[25] = 2554220882
    r107[26] = 2821834349
    r107[27] = 2952996808
    r107[28] = 3210313671
    r107[29] = 3336571891
    r107[30] = 3584528711
    r107[31] = 113926993
    r107[32] = 338241895
    r107[33] = 666307205
    r107[34] = 773529912
    r107[35] = 1294757372
    r107[36] = 1396182291
    r107[37] = 1695183700
    r107[38] = 1986661051
    r107[39] = 2177026350
    r107[40] = 2456956037
    r107[41] = 2730485921
    r107[42] = 2820302411
    r107[43] = 3259730800
    r107[44] = 3345764771
    r107[45] = 3516065817
    r107[46] = 3600352804
    r107[47] = 4094571909
    r107[48] = 275423344
    r107[49] = 430227734
    r107[50] = 506948616
    r107[51] = 659060556
    r107[52] = 883997877
    r107[53] = 958139571
    r107[54] = 1322822218
    r107[55] = 1537002063
    r107[56] = 1747873779
    r107[57] = 1955562222
    r107[58] = 2024104815
    r107[59] = 2227730452
    r107[60] = 2361852424
    r107[61] = 2428436474
    r107[62] = 2756734187
    r107[63] = 3204031479
    r107[64] = 3329325298
    r107 = Helper_char_53
    v25 = r107
    r107 = function(arg1)
        local _for_idx, _for_lim, _for_step = {}, {}, {}
        local v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, r16, r17
        local r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33
        local r34, r35, r36, r39
        r16 = #arg1 * 8
        r18 = string.rep("\0", (55 - #arg1) % 64)
        r20 = table.pack(math.floor(r16 / 4294967296))
        r19 = v25(table.unpack(r20, 1, r20.n))
        r20 = v25(r16)
        r17 = "\x80" .. r18 .. r19 .. r20
        v9 = arg1 .. r17
        v8 = {}
        r21 = v8
        r21[1] = 1779033703
        r21[2] = 3144134277
        r21[3] = 1013904242
        r21[4] = 2773480762
        r21[5] = 1359893119
        r21[6] = 2600822924
        r21[7] = 528734635
        r21[8] = 1541459225
        for v6 = 1, #v9, 64 do
            v10 = {}
            _for_idx[21], _for_lim[21], _for_step[21] = 0 - 1, 15 + 0, 1 + 0
            while true do
                _for_idx[21] += _for_step[21]
                if not ((if _for_step[21] <= 0 then _for_idx[21] >= _for_lim[21] else _for_idx[21] <= _for_lim[21])) then
                    break
                end

                v2 = _for_idx[21]
                r26 = v9
                r26, r27 = r26.byte, r26
                r32, r33, r34, r35 = r26(r27, v6 + v2 * 4, v6 + v2 * 4 + 3)
                r35, r36 = r32 * 16777216 + r33 * 65536 + r34 * 256, r35
                r35 += r36
                v10[v2] = r35
            end

            _for_idx[21], _for_lim[21], _for_step[21] = 16 - 1, 63 + 0, 1 + 0
            while true do
                _for_idx[21] += _for_step[21]
                if not ((if _for_step[21] <= 0 then _for_idx[21] >= _for_lim[21] else _for_idx[21] <= _for_lim[21])) then
                    break
                end

                v3 = _for_idx[21]
                r27 = v10[v3 - 15]
                r29 = v10[v3 - 2]
                r30 = bit32.bxor
                r31 = bit32.rrotate(r27, 7)
                r32 = bit32.rrotate(r27, 18)
                r33 = table.pack(bit32.rshift(r27, 3))
                r30 = r30(r31, r32, table.unpack(r33, 1, r33.n))
                r31 = bit32.bxor
                r32 = bit32.rrotate(r29, 17)
                r33 = bit32.rrotate(r29, 19)
                r34 = table.pack(bit32.rshift(r29, 10))
                r31 = r31(r32, r33, table.unpack(r34, 1, r34.n))
                r39 = (v10[v3 - 16] + r30 + v10[v3 - 7] + r31) % 4294967296
                v10[v3] = r39
            end

            r21, r22, r23, r24, r25, r26, r27, r28 = unpack(v8)
            v11 = r27
            v12 = r28
            v13 = r22
            v14 = r23
            v15 = r24
            r16 = r26
            r17 = r21
            r18 = r25
            _for_idx[24], _for_lim[24], _for_step[24] = 0 - 1, 63 + 0, 1 + 0
            while true do
                r24 = r18
                r25 = r17
                _for_idx[26] += _for_step[26]
                if not ((if _for_step[26] <= 0 then _for_idx[26] >= _for_lim[26] else _for_idx[26] <= _for_lim[26])) then
                    break
                end

                v4 = _for_idx[26]
                r17 = r24
                r18 = r25
                r29 = bit32.bxor
                r30 = bit32.rrotate(r17, 6)
                r31 = bit32.rrotate(r17, 11)
                r32 = table.pack(bit32.rrotate(r17, 25))
                r29 = r29(r30, r31, table.unpack(r32, 1, r32.n))
                r30 = bit32.bxor
                r31 = bit32.band(r17, r16)
                r32 = table.pack(bit32.band(bit32.bnot(r17), v11))
                r30 = r30(r31, table.unpack(r32, 1, r32.n))
                r30, r31 = v12 + r29, r30
                r30 = ((r30 + r31) + v24[v4 + 1] + v10[v4]) % 4294967296
                r31 = bit32.bxor
                r32 = bit32.rrotate(r18, 2)
                r33 = bit32.rrotate(r18, 13)
                r34 = table.pack(bit32.rrotate(r18, 22))
                r31 = r31(r32, r33, table.unpack(r34, 1, r34.n))
                r32 = bit32.bxor
                r33 = bit32.band(r18, v13)
                r34 = bit32.band(r18, v14)
                r35 = table.pack(bit32.band(v13, v14))
                r31 += r32(r33, r34, table.unpack(r35, 1, r35.n))
                v12 = v11
                v11 = r16
                r32 = (v15 + r30) % 4294967296
                v15 = v14
                v14 = v13
                v13 = r18
                r16 = r17
                r17 = (r30 + r31 % 4294967296) % 4294967296
                r18 = r32
            end

            r17 = r24
            r24 = {
                r25,
                v13,
                v14,
                v15,
                r17,
                r16,
                v11,
                v12,
            }
            r16 = r24
            for v5 = 1, 8 do
                r30 = (v8[v5] + r16[v5]) % 4294967296
                v8[v5] = r30
            end
        end

        r16 = {}
        for v7 = 1, 8 do
            r25 = v8[v7]
            r24 = v25(r25)
            r16[v7] = r24
        end

        r16, r17 = table.concat, r16
        return r16(r17)
    end

    v26 = r107
    r107 = string.rep("\0", 0)
    r61 = "08245e961cae02364ea99f9f6e9700c84d0020db5577ab3441c18ed9be128503" .. r107
    r62 = {}
    r63 = {}
    for v2 = 1, 64 do
        r71 = r61
        r71, r72 = r71.byte, r71
        r64 = string.char
        r70 = table.pack(bit32.bxor(r71(r72, v2), 54))
        r72 = r70
        r71 = r64(table.unpack(r72, 1, r72.n))
        r62[v2] = r71
        r74 = r61
        r74, r75 = r74.byte, r74
        r72 = string.char
        r73 = bit32.bxor
        r74 = r74(r75, v2)
        r73 = table.pack(r73(r74, 92))
        r72 = r72(table.unpack(r73, 1, r73.n))
        r63[v2] = r72
    end

    r61 = r63
    r62, r63 = table.concat, r62
    r62 = r62(r63)
    v27 = r62
    r61, r62 = table.concat, r61
    r61 = r61(r62)
    v28 = r61
    r61 = function(arg1)
        return v26(v28 .. v26(v27 .. arg1))
    end

    v29 = r61
    r61 = fn_52
    v30 = r61
    v31 = {}
    v32 = {}
    v33 = {}
    r61 = Http_type_36(v14)
    v34 = r61
    _C35[1] = nil
    local _cap13 = v33
    local _cap14 = v31
    local _cap15 = v32
    r62 = function(arg1, arg2, arg3, arg4)
        local v5, r6, r7, r8, r9, r10, r11, r12
        r6 = arg3 or ""
        v5 = arg2 .. r6
        r7 = { arg1, arg2, arg3, arg4 }
        _cap13[v5] = r7
        if _cap14[v5] then
            if not arg4 or _cap15[v5] then
                return
            end
        elseif _cap15[v5] then
            return
        end

        _cap15[v5] = true
        r6 = v34
        r7 = {
            ["type"] = arg1,
            ["name"] = arg2,
            ["jobId"] = v16,
        }
        r10 = game.PlaceId
        r7.placeId = r10 or 0
        r7.hint = arg4
        r6(r7, function(arg1)
            _cap15[v5] = nil
            if arg1 then
                _cap14[v5] = true
            end

            if _cap14[v5] and not _cap13[v5] then
                _C35[1](arg2, arg3)
            end
        end)
    end

    v37 = r62
    u36 = bit32.bxor(110029448, 2028371222 - 1978756627)
    u38 = bit32.bxor(v7, 1718604242)
    local _cap9 = v33
    local _cap10 = v31
    local _cap11 = v32
    local _cap12 = v37
    r65 = function(arg1, arg2)
        local v3, r4, r5, r6, r7, r8, r9, r10
        r4 = arg2 or ""
        r5 = arg1 .. r4
        v3 = r5
        r6 = r5
        _cap9[r6] = nil
        if _cap10[v3] then
            if _cap11[v3] then
                return
            end

            _cap11[v3] = true
            r4 = v34
            r5 = {
                ["deleted"] = true,
                ["name"] = arg1,
                ["jobId"] = v16,
            }
            r7 = game.PlaceId
            r5.placeId = r7 or 0
            r4(r5, function(arg1)
                _cap11[v3] = nil
                if arg1 then
                    _cap10[v3] = nil
                end

                if not _cap10[v3] and _cap9[v3] then
                    _cap12(unpack(_cap9[v3], 1, 4))
                end
            end)
        end
    end

    _C35[1] = r65
    if v21 then
        r62 = Crypto_Island_13({ v11 }, v10, v31, _C35, v37)
        task.spawn(r62)
    end

    local _cap7 = v10
    local _cap8 = v37
    task.spawn(function()
        local r2, r3
        local _pc = 1000047
        while _pc do
            if _pc == 1000047 then
                r2 = v19()
                if r2 then
                    _pc = 1000036
                else
                    break
                end
            elseif _pc == 1000023 then
                r2 = pcall
                r2(function()
                    local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
                    local v1, v2, r3, r4, r5, r6, r8, r9, r10
                    r3 = _cap7
                    r3, r4 = r3.FindFirstChild, r3
                    if r3(r4, "_WorldOrigin") then
                        r3 = _cap7._WorldOrigin
                        r3, r4 = r3.FindFirstChild, r3
                        r3 = r3(r4, "Locations")
                        if r3 then
                            r5 = r3
                            r5, r6 = r5.GetChildren, r5
                            r4, r5, r6 = ipairs(r5(r6))
                            r3 = nil
                            _tfor_fn[4], _tfor_st[4], _tfor_var[4] = __tfor_prep(r4, r5, r6)
                            local _pc3 = 22700144
                            while _pc3 do
                                if _pc3 == 22700144 then
                                    local k, v = _tfor_fn[4](_tfor_st[4], _tfor_var[4])
                                    _tfor_var[4] = k
                                    if _tfor_var[4] ~= nil then
                                        v1, v2 = k, v
                                        _pc3 = 22700125
                                    else
                                        _pc3 = 22700210
                                        break
                                    end
                                elseif _pc3 == 22700125 then
                                    r8 = v2
                                    r8, r9 = r8.GetAttribute, r8
                                    r8 = r8(r9, "TimeIn")
                                    r9 = type(r8)
                                    if r9 == "number" then
                                        _pc3 = 22700165
                                        break
                                    end

                                    _pc3 = 22700146
                                elseif _pc3 == 22700146 then
                                    r3 = r8
                                    _pc3 = 22700144
                                else
                                    break
                                end
                            end

                            while _pc3 do
                                if _pc3 == 22700165 then
                                    r3 = r8
                                    _pc3 = 22700210
                                elseif _pc3 == 22700210 then
                                    _pc3 = r3 and 22700106 or 8000213
                                elseif _pc3 == 22700106 then
                                    r4 = os.time()
                                    r3, r4 = r4, r3
                                    r3 -= r4
                                    _pc3 = r3 and 800030 or 8000213
                                elseif _pc3 == 800030 then
                                    _pc3 = r3 >= 14280 and 800062 or 8000213
                                elseif _pc3 == 800062 then
                                    _pc3 = r3 % 14400 >= 14280 and 8000055 or 800047
                                elseif _pc3 == 800047 then
                                    _pc3 = r3 % 14400 < 600 and 8000055 or 8000213
                                elseif _pc3 == 8000213 then
                                    r3 = _C35[1]
                                    r3("Server 4 Hours")
                                    break
                                elseif _pc3 == 8000055 then
                                    _cap8("Server", "Server 4 Hours")
                                    break
                                else
                                    break
                                end
                            end
                        else
                            r3 = _C35[1]
                            r3("Server 4 Hours")
                        end
                    else
                        r3 = _C35[1]
                        r3("Server 4 Hours")
                    end
                end)

                _pc = 1000047
            elseif _pc == 1000036 then
                r2 = task.wait(5)
                if r2 then
                    _pc = 1000023
                else
                    break
                end
            else
                break
            end
        end
    end)

    r61 = {}
    v39 = r61
    r61[1] = "Sweet Chalice"
    r61[2] = "Fist of Darkness"
    r61[3] = "God's Chalice"
    r61 = function(arg1)
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local v2, v3, r4, r5, r6, r9, r10, r11, r12, r13
        r5 = v13
        r5, r6 = r5.GetPlayers, r5
        r4, r5, r6 = ipairs(r5(r6))
        _tfor_fn[4], _tfor_st[4], _tfor_var[4] = __tfor_prep(r4, r5, r6)
        local _pc = 1000155
        while _pc do
            if _pc == 1000155 then
                local k, v = _tfor_fn[4](_tfor_st[4], _tfor_var[4])
                _tfor_var[4] = k
                if _tfor_var[4] ~= nil then
                    v2, v3 = k, v
                    _pc = 1000126
                else
                    return false
                end
            elseif _pc == 1000045 then
                _pc = r4 and 1000075 or 1000155
            elseif _pc == 1000075 then
                r10 = r4
                r10, r11 = r10.FindFirstChild, r10
                r10 = r10(r11, arg1)
                if r10 then
                    return true
                end

                _pc = 1000155
            elseif _pc == 1000126 then
                r9 = v3
                r9, r10 = r9.FindFirstChild, r9
                r9 = r9(r10, "Backpack")
                r10 = v3.Character
                if r9 then
                    r4 = r10
                    r11 = r9
                    r11, r12 = r11.FindFirstChild, r11
                    r11 = r11(r12, arg1)
                    r5 = r11
                else
                    r4 = r10
                    r5 = r9
                end

                if r5 then
                    return true
                end

                _pc = 1000045
            else
                break
            end
        end
    end

    v40 = r61
    _C41[1] = false
    _C42[1] = 0
    if v22 then
        r61 = task.spawn
        r63 = Helper_WaitForChild_61(v15, { v19 }, _C41, _C42)
        u43 = bit32.bxor(296425689, bit32.bor(2616998987 + 2187423011, 0))
        r61(r63)
    end

    local _cap4 = v39
    local _cap5 = v40
    local _cap6 = v37
    task.spawn(function()
        local r2, r3
        while true do
            if not v19() then
                break
            end

            pcall(function()
                local v1, v2, r3, r4, r5, r8, r9, r10
                r3, r4, r5 = ipairs(_cap4)
                for k, v in __tfor_prep(r3, r4, r5) do
                    v1, v2 = k, v
                    r8 = _cap5(v2)
                    if r8 then
                        _cap6("Item", v2)
                    else
                        r8 = _C35[1]
                        r8(v2)
                    end
                end
            end)

            task.wait(5)
        end
    end)

    task.spawn(Loader_Awakened_Ice_Admiral_55(v19, { v10 }, { v37 }, _C35, { v22 }, { v21 }, { v11 }, _C41, _C42, { v12 }))
    task.spawn(Loader_PlaceId_18(v19, { v11 }, { v37 }, _C35))
    v44 = {}
    v45 = {}
    r61 = Helper_Tool_367
    v46 = r61
    r61 = function(arg1)
        local r3, r4
        if v45[arg1] then
            return
        end

        local r2
        if v46(arg1) then
            r2 = arg1.Name
            v45[arg1] = r2
            r3 = v44
            r4 = v44[r2] or 0
            r3[r2] = r4 + 1
            if v44[r2] == 1 then
                v37("Fruit", r2)
            end
        end
    end

    v47 = r61
    r61 = function(arg1)
        local r3, r4, r5
        local r2 = v45[arg1]
        if r2 then
            v45[arg1] = nil
            r3 = v44[r2] or 1
            r3 -= 1
            r4 = v44
            if r3 > 0 then
                r3, r4 = r4, r3
                r5 = r4 or nil
            else
                r3, r4 = r4, r3
                r5 = nil
            end

            r3[r2] = r5
            if r4 <= 0 then
                r2, r3 = _C35[1], r2
                r2(r3)
            end
        end
    end

    u49 = nil
    u50 = nil
    v48 = r61
    r61 = v10.ChildAdded
    r61, r62 = r61.Connect, r61
    u49 = r61(r62, function(arg1)
        local r3
        local r2
        if v19() then
            r2 = arg1
            r2, r3 = r2.IsA, r2
            r2 = r2(r3, "Tool")
            local _pc2 = -1
            while _pc2 do
                if _pc2 == -1 then
                    _pc2 = r2 and 22700014 or 1000071
                elseif _pc2 == 800104 then
                    r2 = v19()
                    if r2 then
                        _pc2 = 800121
                    else
                        break
                    end
                elseif _pc2 == 800121 then
                    v47(arg1)
                    break
                elseif _pc2 == 1000071 then
                    r2 = arg1
                    r2, r3 = r2.IsA, r2
                    r2 = r2(r3, "Model")
                    if r2 then
                        _pc2 = 22700014
                    else
                        break
                    end
                elseif _pc2 == 22700014 then
                    r2 = v46(arg1)
                    if not r2 then
                        task.wait(0.2)
                    end

                    if arg1.Parent == v10 then
                        _pc2 = 800104
                    else
                        break
                    end
                else
                    break
                end
            end

            return
        end

        r2 = u49
        r2, r3 = r2.Disconnect, r2
        r2(r3)
        return
    end)

    r61 = v10.ChildRemoved
    r61, r62 = r61.Connect, r61
    u50 = r61(r62, function(arg1)
        local r3
        local r2
        if v19() then
            v48(arg1)
            return
        end

        r2 = u50
        r2, r3 = r2.Disconnect, r2
        r2(r3)
    end)

    r62 = v10
    r62, r63 = r62.GetChildren, r62
    r61, r62, r63 = ipairs(r62(r63))
    _tfor_fn[61], _tfor_st[61], _tfor_var[61] = __tfor_prep(r61, r62, r63)
    while true do
        local k, v = _tfor_fn[61](_tfor_st[61], _tfor_var[61])
        _tfor_var[61] = k
        if _tfor_var[61] == nil then
            break
        end

        v3, v4 = k, v
        v47(v4)
    end

    r61 = game
    r61, r62 = r61.GetService, r61
    r61 = r61(r62, "CollectionService")
    v51 = {}
    v51["Pink Pig Berry"] = true
    v51["Red Cherry Berry"] = true
    v51["White Cloud Berry"] = true
    v52 = {}
    u53 = false
    r63 = function()
        local _tfor_fn, _tfor_st, _tfor_var = {}, {}, {}
        local v1, v2, v3, v4, v5, r6, r7, r8, r9, r12, r13, r14, r17, r18, r19
        u53 = false
        r6 = v19()
        if r6 then
            r6 = {}
            r7, r8, r9 = pairs(v52)
            _tfor_fn[7], _tfor_st[7], _tfor_var[7] = __tfor_prep(r7, r8, r9)
            while true do
                local k, v = _tfor_fn[7](_tfor_st[7], _tfor_var[7])
                _tfor_var[7] = k
                if _tfor_var[7] == nil then
                    break
                end

                v3, v4 = k, v
                if v3.Parent then
                    r13 = v3
                    r13, r14 = r13.GetAttributes, r13
                    r12, r13, r14 = pairs(r13(r14))
                    for k, v in __tfor_prep(r12, r13, r14) do
                        v1, v2 = k, v
                        if v51[v2] then
                            r6[v2] = true
                        end
                    end
                else
                    r12 = v4
                    r12, r13 = r12.Disconnect, r12
                    r12(r13)
                    v52[v3] = nil
                end
            end

            r7, r8, r9 = pairs(v51)
            _tfor_fn[7], _tfor_st[7], _tfor_var[7] = __tfor_prep(r7, r8, r9)
            while true do
                _tfor_var[7] = _tfor_fn[7](_tfor_st[7], _tfor_var[7])
                if _tfor_var[7] == nil then
                    break
                end

                v5 = _tfor_var[7]
                if r6[v5] then
                    v37("Berries", v5)
                else
                    r12 = _C35[1]
                    r12(v5)
                end
            end
        end
    end

    v54 = r63
    r63 = function()
        if u53 then
            return
        elseif v19() then
            u53 = true
            task.defer(v54)
            return
        else
            return
        end
    end

    v55 = r63
    local _cap1 = v52
    local _cap2 = v19
    local _cap3 = v55
    r63 = function(arg1)
        local r4
        if _cap1[arg1] then
            return
        end

        local r2 = _cap1
        local r3 = arg1.AttributeChanged
        r3, r4 = r3.Connect, r3
        r2[arg1] = r3(r4, function()
            local r3
            local r2
            if _cap2() then
                _cap3()
                return
            end

            if _cap1[arg1] then
                r2 = _cap1[arg1]
                r2, r3 = r2.Disconnect, r2
                r2(r3)
                _cap1[arg1] = nil
            end
        end)

        _cap3()
    end

    v57 = r63
    r63 = function(arg1)
        local r3
        local r2 = v52[arg1]
        if r2 then
            r2, r3 = r2.Disconnect, r2
            r2(r3)
            v52[arg1] = nil
        end

        v55()
    end

    u59 = nil
    u60 = nil
    v58 = r63
    r63 = r61
    r63, r64 = r63.GetInstanceAddedSignal, r63
    r63 = r63(r64, "BerryBush")
    u56 = bit32.bxor(118776373, bit32.bxor(bit32.bxor(v7, 1894514869), 213091669))
    r66 = r63
    r66, r67 = r66.Connect, r66
    u59 = r66(r67, function(arg1)
        local r3
        local r2
        if v19() then
            v57(arg1)
            return
        end

        r2 = u59
        r2, r3 = r2.Disconnect, r2
        r2(r3)
    end)

    r66 = r61
    r66, r67 = r66.GetInstanceRemovedSignal, r66
    r66 = r66(r67, "BerryBush")
    r66, r67 = r66.Connect, r66
    u60 = r66(r67, function(arg1)
        local r3
        local r2
        if v19() then
            v58(arg1)
            return
        end

        r2 = u60
        r2, r3 = r2.Disconnect, r2
        r2(r3)
    end)

    r67 = r61
    r67, r68 = r67.GetTagged, r67
    r66, r67, r68 = ipairs(r67(r68, "BerryBush"))
    _tfor_fn[61], _tfor_st[61], _tfor_var[61] = __tfor_prep(r66, r67, r68)
    while true do
        local k, v = _tfor_fn[61](_tfor_st[61], _tfor_var[61])
        _tfor_var[61] = k
        if _tfor_var[61] == nil then
            break
        end

        v5, v6 = k, v
        v57(v6)
    end

    v55()
    r62 = Loader_Snow_White_238(v19, { v11 }, { v37 }, _C35)
    task.spawn(r62)
end
