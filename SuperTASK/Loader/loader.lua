
local Loader = {}

function Loader.Start(Config, Debug, Initialize, Recorder)
    local StartTime = os.clock()

    print("[SuperTASK] Starting...")

    local Success, ErrorMessage = pcall(function()
        Initialize(Config, Debug, Recorder)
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

return Loader
