-- RealKid Kaitun Max Loader (100% Self-Hosted, No-Key, No Luarmor)
local env = (type(getgenv) == "function" and getgenv()) or _G

if env.RealKidKaitunMaxLoaderLoaded then
    warn("[RealKid Kaitun Max] Bản Kaitun Max đang chạy")
    return
end
env.RealKidKaitunMaxLoaderLoaded = true

local BASE = "https://raw.githubusercontent.com/duongrrr/RealKidHub/refs/heads/main/kaitun/"
local function bust(url)
    return url .. "?v=" .. tostring(math.floor(tick()))
end

local function loadModule(localPaths, remoteUrl)
    if type(isfile) == "function" and type(readfile) == "function" then
        for _, path in ipairs(localPaths) do
            local existsOk, exists = pcall(isfile, path)
            if existsOk and exists then
                local readOk, source = pcall(readfile, path)
                if readOk and type(source) == "string" and #source > 0 then
                    local chunk, err = loadstring(source)
                    if chunk then
                        return chunk()
                    end
                    error(err)
                end
            end
        end
    end
    local chunk, err = loadstring(game:HttpGet(bust(remoteUrl)))
    if not chunk then
        error(err)
    end
    return chunk()
end

task.spawn(function()
    pcall(function()
        loadModule(
            {
                "01_RealkidKaitun_AnhDoMixi.lua",
                "kaitun/01_RealkidKaitun_AnhDoMixi.lua",
            },
            BASE .. "01_RealkidKaitun_AnhDoMixi.lua"
        )
    end)
end)

loadModule(
    {
        "04_RealkidKaitun_Main.lua",
        "kaitun/04_RealkidKaitun_Main.lua",
    },
    BASE .. "04_RealkidKaitun_Main.lua"
)
