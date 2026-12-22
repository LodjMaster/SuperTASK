-- SuperTASK Loader
print("[SuperTASK] Initializing loader...")

local BaseURL = "https://githubusercontent.com"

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

-- Load and initialize the GUI
local MainGUI = loadScript("GUI/main.lua")
getgenv().SuperTASK.GUI = MainGUI

if MainGUI and type(MainGUI.Create) == "function" then
    local targetParent = (gethui and gethui()) 
        or game:GetService("CoreGui") 
        or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
        
    getgenv().SuperTASK.ScreenGui = MainGUI.Create(targetParent)
    print("[SuperTASK] GUI created successfully!")
end

print("[SuperTASK] All active scripts loaded!")
