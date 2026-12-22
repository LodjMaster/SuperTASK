local Loader = {}

-- Must use githubusercontent.com with the full path to your SuperTASK folder
local BaseURL = "https://githubusercontent.com/LodjMaster/SuperTASK/refs/heads/main/SuperTASK/"

local function LoadRemote(RelativePath)
    local FullURL = BaseURL .. RelativePath
    local Success, Source = pcall(function()
        return game:HttpGet(FullURL, true)
    end)

    if not Success or not Source or Source == "" then
        error("Failed to fetch " .. FullURL .. ": " .. tostring(Source))
    end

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
    print("hi")

    return true
end

-- Fetch dependencies from your repository
local Config = LoadRemote("functions/config.lua")
local Debug = true
local Initialize = LoadRemote("functions/init.lua")
local Recorder = LoadRemote("functions/recorder.lua")

-- Execute immediately on loadstring
Loader.Start(Config, Debug, Initialize, Recorder)

return Loader
