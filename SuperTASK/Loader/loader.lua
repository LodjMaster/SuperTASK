local Loader = {}

local BaseURL = "https://raw.githubusercontent.com"

local function LoadRemote(RelativePath)
    local Source = game:HttpGet(BaseURL .. RelativePath, true)
    local Chunk, CompileErr = loadstring(Source, "@" .. RelativePath)
    if not Chunk then
        error("Failed to compile " .. RelativePath .. ": " .. tostring(CompileErr))
    end
    return Chunk()
end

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

-- Fetch dependencies from your repository (update paths if your folder names differ)
local Config = LoadRemote("Config/config.lua")
local Debug = false
local Initialize = LoadRemote("Core/initialize.lua")
local Recorder = LoadRemote("Core/recorder.lua")

-- Execute immediately on loadstring
Loader.Start(Config, Debug, Initialize, Recorder)

return Loader
