
local Config = require(script.Parent.config)

local Debug = {}

Debug.messages = {
    loading_started = true,
    loading_finished = true,
    recording_started = true,
    recording_stopped = true,
    playback_started = true,
    playback_stopped = true,
}

function Debug.log(messageId, message)
    if not Config.debug_messages then
        return
    end

    if Debug.messages[messageId] then
        print("[SuperTASK DEBUG] " .. message)
    end
end

return Debug
