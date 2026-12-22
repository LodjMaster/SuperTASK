
local Main = {}

local function onButtonPressed(ButtonName)
    print(ButtonName)
end

function Main.Create(PlayerGui)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SuperTASK"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = PlayerGui

    local Container = Instance.new("Frame")
    Container.Name = "Controls"
    Container.Size = UDim2.new(0, 150, 0, 76)
    Container.Position = UDim2.new(0, 12, 0.5, -38)
    Container.BackgroundTransparency = 1
    Container.Parent = ScreenGui

    local function CreateButton(Name, Text, Size, Position)
        local Button = Instance.new("TextButton")

        Button.Name = Name
        Button.Text = Text
        Button.Size = Size
        Button.Position = Position

        Button.BackgroundColor3 = Color3.fromRGB(125, 100, 25)
        Button.BackgroundTransparency = 0.2

        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextSize = 14
        Button.Font = Enum.Font.GothamMedium

        Button.BorderSizePixel = 0
        Button.AutoButtonColor = true

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 5)
        Corner.Parent = Button

        Button.MouseButton1Click:Connect(function()
            onButtonPressed(Name)
        end)

        Button.Parent = Container

        return Button
    end

    -- Top row
    CreateButton(
        "Menu",
        "Menu",
        UDim2.new(0, 68, 0, 32),
        UDim2.new(0, 0, 0, 0)
    )

    CreateButton(
        "More",
        "More",
        UDim2.new(0, 68, 0, 32),
        UDim2.new(0, 74, 0, 0)
    )

    -- Bottom row
    for i = 1, 3 do
        CreateButton(
            tostring(i),
            tostring(i),
            UDim2.new(0, 42, 0, 32),
            UDim2.new(0, (i - 1) * 47, 0, 40)
        )
    end

    return ScreenGui
end

return Main
