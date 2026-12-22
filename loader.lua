-- SuperTASK Loader
print("[SuperTASK] Initializing loader...")

-- Base URL for raw GitHub files (adjust if files are inside a subfolder)
local BaseURL = "https://githubusercontent.com"

-- Helper function to safely fetch and run a Lua file
local function loadScript(relativePath)
    local url = BaseURL .. relativePath
    local fetchSuccess, sourceCode = pcall(function()
        return game:HttpGet(url, true)
    end)

    if not fetchSuccess or not sourceCode or sourceCode == "" then
        warn("[SuperTASK] Failed to fetch or file is empty: " .. relativePath)
        return nil
    end

    local compileFunc, compileErr = loadstring(sourceCode)
    if not compileFunc then
        warn("[SuperTASK] Syntax error in " .. relativePath .. ": " .. tostring(compileErr))
        return nil
    end

    local runSuccess, result = pcall(compileFunc)
    if not runSuccess then
        warn("[SuperTASK] Runtime error in " .. relativePath .. ": " .. tostring(result))
        return nil
    end

    print("[SuperTASK] Loaded: " .. relativePath)
    return result
end

-- Create a shared global environment so your scripts can communicate
getgenv().SuperTASK = getgenv().SuperTASK or {}

-- Load your active files in order (Functions first, then GUI)
getgenv().SuperTASK.Debug = loadScript("functions/debug.lua")
getgenv().SuperTASK.Recorder = loadScript("functions/recorder.lua")
getgenv().SuperTASK.GUI = loadScript("GUI/main.lua")

-- Uncomment these lines once you add code to the empty files:
-- getgenv().SuperTASK.Config = loadScript("config.lua")
-- getgenv().SuperTASK.Playback = loadScript("functions/playback.lua")
-- getgenv().SuperTASK.Recording = loadScript("functions/recording.lua")

print("[SuperTASK] All active scripts loaded!")
