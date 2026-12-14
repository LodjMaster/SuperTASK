
local function initialize(Config, Debug, Recorder)
    Debug.log("loading_started", "Initializing SuperTASK...")

    -- Initialize TAS systems
    Recorder.Clear()

    Debug.log("loading_finished", "SuperTASK initialized successfully!")
end

return initialize
