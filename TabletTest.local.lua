-- Place this LocalScript under StarterPlayer > StarterPlayerScripts.
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local playerGui = Players.LocalPlayer:WaitForChild("PlayerGui")

local backgroundColor = Color3.fromRGB(22, 25, 20)
local panelColor = Color3.fromRGB(33, 38, 28)
local buttonColor = Color3.fromRGB(44, 49, 38)
local targetColor = Color3.fromRGB(116, 119, 88)
local cursorColor = Color3.fromRGB(255, 201, 83)
local center = Vector2.new(0.5, 0.5)

local function make(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local gui = make("ScreenGui", {
    Name = "TabletTestPreview",
    ResetOnSpawn = false,
}, playerGui)

local panel = make("Frame", {
    Name = "TestPanel",
    AnchorPoint = center,
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.new(1, -32, 0, 298),
    BackgroundColor3 = panelColor,
    BorderSizePixel = 0,
}, gui)
make("UISizeConstraint", { MaxSize = Vector2.new(360, 298) }, panel)
make("UICorner", { CornerRadius = UDim.new(0, 10) }, panel)
make("UIPadding", {
    PaddingTop = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 12),
    PaddingRight = UDim.new(0, 12),
}, panel)
make("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, panel)

make("TextLabel", {
    LayoutOrder = 1,
    Size = UDim2.new(1, 0, 0, 24),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    Text = "TEST",
    TextSize = 16,
    TextColor3 = cursorColor,
}, panel)

local field = make("Frame", {
    Name = "Preview",
    LayoutOrder = 2,
    Size = UDim2.new(1, 0, 0, 94),
    BackgroundColor3 = backgroundColor,
    ClipsDescendants = true,
    BorderSizePixel = 0,
}, panel)
make("UICorner", { CornerRadius = UDim.new(0, 7) }, field)

local function point(name, x, size, color, zIndex)
    local dot = make("Frame", {
        Name = name,
        AnchorPoint = center,
        Position = UDim2.fromScale(x, 0.5),
        Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        ZIndex = zIndex,
    }, field)
    make("UICorner", { CornerRadius = UDim.new(1, 0) }, dot)
    return dot
end

local leftTargetX, rightTargetX = 0.24, 0.76
point("LeftTarget", leftTargetX, 20, targetColor, 1)
point("RightTarget", rightTargetX, 20, targetColor, 1)
local cursor = point("Cursor", leftTargetX, 8, cursorColor, 2)

local function control(name, label, order)
    local button = make("TextButton", {
        Name = name,
        LayoutOrder = order,
        Size = UDim2.new(1, 0, 0, 44),
        BackgroundColor3 = buttonColor,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamBold,
        Text = label,
        TextSize = 14,
        TextColor3 = Color3.new(1, 1, 1),
    }, panel)
    make("UICorner", { CornerRadius = UDim.new(0, 7) }, button)
    return button
end

local swap = control("SwitchTarget", "Switch target", 3)
local strength = control("RecoilStrength", "Recoil: FULL", 4)
local shot = control("PreviewShot", "Preview shot", 5)
local targetX, full = leftTargetX, true
local transition = TweenInfo.new(0.27, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local recovery = TweenInfo.new(0.32, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local cursorTween

local function moveCursor(timing)
    cursorTween = TweenService:Create(cursor, timing, {
        Position = UDim2.fromScale(targetX, 0.5),
    })
    cursorTween:Play()
end

swap.Activated:Connect(function()
    if cursorTween then cursorTween:Cancel() end
    targetX = targetX == leftTargetX and rightTargetX or leftTargetX
    moveCursor(transition)
end)

strength.Activated:Connect(function()
    full = not full
    strength.Text = full and "Recoil: FULL" or "Recoil: HALF"
end)

shot.Activated:Connect(function()
    if cursorTween then cursorTween:Cancel() end
    cursor.Position = UDim2.new(targetX, 0, 0.5, full and -32 or -16)
    moveCursor(recovery)
end)
