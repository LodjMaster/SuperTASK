
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Recorder = {}

Recorder.Frames = {}
Recorder.IsRecording = false
Recorder.GameSpeed = 1

local Player = Players.LocalPlayer

local RenderConnection = nil
local HeartbeatConnection = nil

local LatestHeartbeatDelta = 0

-- Get the current character components
local function getCharacterComponents()
    local Character = Player.Character

    if not Character then
        return nil
    end

    local Root = Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Root or not Humanoid then
        return nil
    end

    return Character, Root, Humanoid
end

-- Capture the current player state
local function captureFrame(FrameTime)
    local Character, Root, Humanoid = getCharacterComponents()

    if not Character then
        return
    end

    local Camera = Workspace.CurrentCamera

    if not Camera then
        return
    end

    local FrameNumber = #Recorder.Frames + 1

    local CameraRotation =
        Camera.CFrame - Camera.CFrame.Position

    local CameraZoom =
        (Camera.CFrame.Position - Camera.Focus.Position).Magnitude

    local FPS = 1 / math.max(FrameTime, 0.000001)

    local TPS = 0

    if LatestHeartbeatDelta > 0 then
        TPS = 1 / LatestHeartbeatDelta
    end

    local Frame = {
        Number = FrameNumber,

        -- Future interpolation support
        IsInterpolated = false,
        SourceFrames = {},

        -- Character state
        RootPosition = Root.Position,
        RootRotation = Root.CFrame - Root.Position,

        RootLinearVelocity = Root.AssemblyLinearVelocity,
        RootAngularVelocity = Root.AssemblyAngularVelocity,

        HumanoidState = Humanoid:GetState().Name,

        -- Camera state
        CameraRotation = CameraRotation,
        CameraZoom = CameraZoom,

        -- Shiftlock approximation
        ShiftlockEnabled =
            UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter,

        -- Timing information
        FrameTime = FrameTime,

        Simulation = {
            FPS = FPS,
            TPS = TPS,
            GameSpeed = Recorder.GameSpeed,
        },
    }

    table.insert(Recorder.Frames, Frame)
end

-- Begin recording
function Recorder.Start()
    if Recorder.IsRecording then
        return false
    end

    Recorder.Frames = {}
    Recorder.IsRecording = true

    LatestHeartbeatDelta = 0

    HeartbeatConnection = RunService.Heartbeat:Connect(function(DeltaTime)
        LatestHeartbeatDelta = DeltaTime
    end)

    RenderConnection = RunService.RenderStepped:Connect(function(DeltaTime)
        if Recorder.IsRecording then
            captureFrame(DeltaTime)
        end
    end)

    return true
end

-- Stop recording
function Recorder.Stop()
    if not Recorder.IsRecording then
        return false
    end

    Recorder.IsRecording = false

    if RenderConnection then
        RenderConnection:Disconnect()
        RenderConnection = nil
    end

    if HeartbeatConnection then
        HeartbeatConnection:Disconnect()
        HeartbeatConnection = nil
    end

    return true
end

-- Delete all recorded frames
function Recorder.Clear()
    Recorder.Stop()
    table.clear(Recorder.Frames)
end

-- Get recorded frames
function Recorder.GetFrames()
    return Recorder.Frames
end

-- Get total frame count
function Recorder.GetFrameCount()
    return #Recorder.Frames
end

-- Get total recorded duration
function Recorder.GetDuration()
    local Duration = 0

    for _, Frame in ipairs(Recorder.Frames) do
        Duration += Frame.FrameTime
    end

    return Duration
end

-- Set the game speed metadata
function Recorder.SetGameSpeed(Speed)
    if typeof(Speed) ~= "number" or Speed <= 0 then
        return false
    end

    Recorder.GameSpeed = Speed
    return true
end

return Recorder
