local Loader = {}

local Config = {
    -- Your default configuration settings here
    Enabled = true,
    Version = "1.0.0"
}

local Debug = false

local function Initialize(cfg, isDebug)
    if isDebug then
        print("[SuperTASK Debug] Config loaded:", cfg.Version)
    end
    -- Your main initialization logic goes here
end

function Loader.Start(Cfg, IsDebug, InitFn)
    local StartTime = os.clock()

    print("[SuperTASK] Starting...")

    local Success, ErrorMessage = pcall(function()
        InitFn(Cfg, IsDebug)
    end)

    local LoadTime = os.clock() - StartTime

    if not Success then
        warn("[SuperTASK] Failed to initialize: " .. tostring(ErrorMessage))
        return false
    end

    print("[SuperTASK] Successfully loaded!")
    print(string.format(
        "[SuperTASK] Actual load time: %.2fs",
        LoadTime
    ))

    return true
end

-- Automatically execute when loaded via loadstring
Loader.Start(Config, Debug, Initialize)

return Loader
