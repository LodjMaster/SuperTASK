-- SuperTASK Loader
print("[SuperTASK] Initializing loader...")

local BaseURL = "https://raw.githubusercontent.com/LodjMaster/SuperTASK/main/"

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

getgenv().SuperTASK = getgenv().SuperTASK or {}

getgenv().SuperTASK.Debug = loadScript("functions/debug.lua")
getgenv().SuperTASK.Recorder = loadScript("functions/recorder.lua")
getgenv().SuperTASK.GUI = loadScript("GUI/main.lua")

print("[SuperTASK] All active scripts loaded!")
