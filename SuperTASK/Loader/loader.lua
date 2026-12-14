
local Config = require(script.Parent.Parent.functions.config)
local Debug = require(script.Parent.Parent.functions.debug)
local Initialize = require(script.Parent.Parent.functions.init)

local startTime = os.clock()

print("[SuperTASK] Starting...")

Debug.log("loading_started", "Loading SuperTASK modules...")

local success, err = pcall(function()
    Initialize(Config, Debug)
end)

local loadTime = os.clock() - startTime

if not success then
    warn("[SuperTASK] Failed to initialize: " .. tostring(err))
    return
end

print("[SuperTASK] Successfully loaded!")
print(string.format("[SuperTASK] Actual load time: %.2fs", loadTime))
