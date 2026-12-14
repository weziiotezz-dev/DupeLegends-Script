
-- FINEZEZ HUB | Premium Loading Screen
-- MADE BY FINEZEZ

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local GUIParent = (gethui and gethui())
    or game:GetService("CoreGui")

-- SETTINGS
local TITLE = "FINEZEZ HUB"
local SUBTITLE = "INITIALIZING..."
local FOOTER = "MADE BY FINEZEZ"
local TOTAL_TIME = 120

-- Main script URL: use your verified script URL here.
local SCRIPT_URL = ""

-- THEME
local BG = Color3.fromRGB(16, 17, 25)
local BORDER = Color3.fromRGB(135, 95, 255)
local DIVIDER = Color3.fromRGB(48, 46, 68)
local PURPLE = Color3.fromRGB(115, 75, 235)
local LIGHT = Color3.fromRGB(190, 155, 255)
local TRACK = Color3.fromRGB(30, 31, 44)
local TEXT = Color3.fromRGB(245, 245, 255)
local SUBTEXT = Color3.fromRGB(145, 140, 170)

-- REMOVE OLD GUI
local old = GUIParent:FindFirstChild("FinezezLoader")
if old then old:Destroy() end

-- HELPER
local function make(class, props, radius)
    local obj = Instance.new(class)

    for k, v in pairs(props) do
        obj[k] = v
    end

    if radius then
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, radius)
        corner.Parent = obj
    end

    return obj
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FinezezLoader"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = GUIParent

-- MAIN
local Main = make("Frame", {
    Size = UDim2.fromOffset(330, 215),
    Position = UDim2.new(0.5, -165, 0.5, -107),
    BackgroundColor3 = BG,
    BorderSizePixel = 0,
    Active = true,
    Parent = ScreenGui,
}, 17)

local border = Instance.new("UIStroke")
border.Color = BORDER
border.Thickness = 2
border.Parent = Main

-- BRAND
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 35),
    Position = UDim2.fromOffset(0, 15),
    BackgroundTransparency = 1,
    Text = TITLE,
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    Parent = Main,
})

-- SUBTITLE
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.fromOffset(0, 47),
    BackgroundTransparency = 1,
    Text = SUBTITLE,
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    Parent = Main,
})

-- DIVIDER
make("Frame", {
    Size = UDim2.new(1, -40, 0, 1),
    Position = UDim2.fromOffset(20, 76),
    BackgroundColor3 = DIVIDER,
    BorderSizePixel = 0,
    Parent = Main,
})

-- PERCENTAGE
local Percent = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 40),
    Position = UDim2.fromOffset(0, 88),
    BackgroundTransparency = 1,
    Text = "0%",
    TextColor3 = TEXT,
    Font = Enum.Font.GothamBlack,
    TextSize = 30,
    Parent = Main,
})

-- BAR
local Track = make("Frame", {
    Size = UDim2.new(1, -44, 0, 15),
    Position = UDim2.fromOffset(22, 140),
    BackgroundColor3 = TRACK,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = Main,
}, 8)

local Fill = make("Frame", {
    Size = UDim2.new(0, 0, 1, 0),
    BackgroundColor3 = PURPLE,
    BorderSizePixel = 0,
    Parent = Track,
}, 8)

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, PURPLE),
    ColorSequenceKeypoint.new(1, LIGHT),
})
Gradient.Parent = Fill

-- STATUS
local Status = make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 17),
    Position = UDim2.fromOffset(0, 163),
    BackgroundTransparency = 1,
    Text = "Please wait...",
    TextColor3 = SUBTEXT,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    Parent = Main,
})

-- FOOTER
make("TextLabel", {
    Size = UDim2.new(1, 0, 0, 18),
    Position = UDim2.new(0, 0, 1, -27),
    BackgroundTransparency = 1,
    Text = FOOTER,
    TextColor3 = BORDER,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    Parent = Main,
})

-- DRAGGING
do
    local dragging
    local dragStart
    local startPos

    Main.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

            dragging = true
            dragStart = input.Position
            startPos = Main.Position

            local connection
            connection = input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                    connection:Disconnect()
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then

            local delta = input.Position - dragStart

            Main.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- LOADING ANIMATION
task.spawn(function()
    for i = 1, 100 do
        if not ScreenGui.Parent then return end

        Percent.Text = i .. "%"

        TweenService:Create(
            Fill,
            TweenInfo.new(
                TOTAL_TIME / 100,
                Enum.EasingStyle.Linear
            ),
            {
                Size = UDim2.new(i / 100, 0, 1, 0)
            }
        ):Play()

        task.wait(TOTAL_TIME / 100)
    end

    Percent.Text = "100%"
    Status.Text = "Loading complete!"
    Status.TextColor3 = Color3.fromRGB(100, 220, 155)

    Fill.Size = UDim2.new(1, 0, 1, 0)
end)
