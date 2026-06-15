-- Sena FPS Booster Premium Hub
-- Fixed Graphic Reset, Added Custom Toggle Switch, X Close, and Floating Button
-- All Texts Converted to English

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local UICorner = Instance.new("UICorner")
local TopBar = Instance.new("Frame")
local Title = Instance.new("TextLabel")
local CloseBtn = Instance.new("TextButton")

local ContentFrame = Instance.new("Frame")
local RowFrame = Instance.new("Frame")
local FeatureLabel = Instance.new("TextLabel")
local ToggleContainer = Instance.new("TextButton")
local ToggleCircle = Instance.new("Frame")
local CircleCorner = Instance.new("UICorner")
local ContainerCorner = Instance.new("UICorner")

local OpenButton = Instance.new("TextButton")
local OpenCorner = Instance.new("UICorner")

-- Screen GUI Setup
ScreenGui.Name = "SenaPremiumHub"
ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-----------------------------------------
-- 1. Floating Open Button
-----------------------------------------
OpenButton.Name = "SenaOpenButton"
OpenButton.Parent = ScreenGui
OpenButton.BackgroundColor3 = Color3.fromRGB(35, 150, 250)
OpenButton.Position = UDim2.new(0.05, 0, 0.2, 0)
OpenButton.Size = UDim2.new(0, 45, 0, 45)
OpenButton.Font = Enum.Font.GothamBold
OpenButton.Text = "S"
OpenButton.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenButton.TextSize = 20.000
OpenButton.Visible = false -- Hidden initially as main menu starts open
OpenButton.Active = true
OpenButton.Draggable = true

OpenCorner.CornerRadius = UDim.new(1, 0)
OpenCorner.Parent = OpenButton

-----------------------------------------
-- 2. Main Frame Setup
-----------------------------------------
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 32, 36) -- Dark Grey Style
MainFrame.Position = UDim2.new(0.35, 0, 0.3, 0)
MainFrame.Size = UDim2.new(0, 360, 0, 200)
MainFrame.Active = true
MainFrame.Draggable = true

UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Top Bar Setup
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.BackgroundTransparency = 1.000
TopBar.Size = UDim2.new(1, 0, 0, 45)

Title.Name = "Title"
Title.Parent = TopBar
Title.BackgroundTransparency = 1.000
Title.Position = UDim2.new(0, 15, 0, 0)
Title.Size = UDim2.new(0, 250, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Sena - Hub [PREMIUM VERSION]"
Title.TextColor3 = Color3.fromRGB(220, 225, 230)
Title.TextSize = 15.000
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Close Button (X)
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = TopBar
CloseBtn.BackgroundTransparency = 1.000
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(150, 155, 165)
CloseBtn.TextSize = 16.000

-----------------------------------------
-- 3. Content Frame & Toggle Switch
-----------------------------------------
ContentFrame.Name = "ContentFrame"
ContentFrame.Parent = MainFrame
ContentFrame.BackgroundColor3 = Color3.fromRGB(24, 25, 28)
ContentFrame.Position = UDim2.new(0, 15, 0, 55)
ContentFrame.Size = UDim2.new(1, -30, 1, -70)

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentFrame

-- Feature Row Setup
RowFrame.Name = "RowFrame"
RowFrame.Parent = ContentFrame
RowFrame.BackgroundTransparency = 1.000
RowFrame.Position = UDim2.new(0, 15, 0, 20)
RowFrame.Size = UDim2.new(1, -30, 0, 40)

FeatureLabel.Name = "FeatureLabel"
FeatureLabel.Parent = RowFrame
FeatureLabel.BackgroundTransparency = 1.000
FeatureLabel.Size = UDim2.new(0, 200, 1, 0)
FeatureLabel.Font = Enum.Font.GothamMedium
FeatureLabel.Text = "Auto Ultimate FPS Booster"
FeatureLabel.TextColor3 = Color3.fromRGB(200, 205, 210)
FeatureLabel.TextSize = 15.000
FeatureLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Toggle Container (OFF State Color)
ToggleContainer.Name = "ToggleContainer"
ToggleContainer.Parent = RowFrame
ToggleContainer.BackgroundColor3 = Color3.fromRGB(60, 64, 72)
ToggleContainer.Position = UDim2.new(1, -55, 0, 7)
ToggleContainer.Size = UDim2.new(0, 50, 0, 26)
ToggleContainer.Text = ""

ContainerCorner.CornerRadius = UDim.new(1, 0)
ContainerCorner.Parent = ToggleContainer

-- Toggle Circle
ToggleCircle.Name = "ToggleCircle"
ToggleCircle.Parent = ToggleContainer
ToggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
ToggleCircle.Position = UDim2.new(0, 3, 0, 3)
ToggleCircle.Size = UDim2.new(0, 20, 0, 20)

CircleCorner.CornerRadius = UDim.new(1, 0)
CircleCorner.Parent = ToggleCircle

-----------------------------------------
-- ⚙️ Optimization & Logic Execution
-----------------------------------------
local IsEnabled = false
local OriginalSettings = {}

-- Backup original server graphics to restore smoothly later
local function SaveGameGraphics()
    OriginalSettings.QualityLevel = settings().Rendering.QualityLevel
    OriginalSettings.GlobalShadows = game:GetService("Lighting").GlobalShadows
    OriginalSettings.Objects = {}
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            OriginalSettings.Objects[obj] = {
                Material = obj.Material,
                CastShadow = obj.CastShadow
            }
        elseif obj:IsA("Decal") or obj:IsA("Texture") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            OriginalSettings.Objects[obj] = {
                Enabled = (obj:IsA("ParticleEmitter") or obj:IsA("Trail")) and obj.Enabled or nil,
                Transparency = (obj:IsA("Decal") or obj:IsA("Texture")) and obj.Transparency or nil
            }
        end
    end
end

-- Optimization Logic (ON)
local function TurnOnFPS()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    game:GetService("Lighting").GlobalShadows = false
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            obj.Material = Enum.Material.SmoothPlastic
            obj.CastShadow = false
        elseif obj:IsA("Decal") or obj:IsA("Texture") then
            obj.Transparency = 1
        elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
            obj.Enabled = false
        end
    end
    if setfpscap then setfpscap(240) end
end

-- Restore Settings Logic (OFF)
local function TurnOffFPS()
    settings().Rendering.QualityLevel = OriginalSettings.QualityLevel or Enum.QualityLevel.Automatic
    game:GetService("Lighting").GlobalShadows = OriginalSettings.GlobalShadows ~= false
    
    if OriginalSettings.Objects then
        for obj, props in pairs(OriginalSettings.Objects) do
            if obj and obj.Parent then
                if obj:IsA("BasePart") then
                    obj.Material = props.Material
                    obj.CastShadow = props.CastShadow
                elseif obj:IsA("Decal") or obj:IsA("Texture") then
                    obj.Transparency = props.Transparency
                elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") then
                    obj.Enabled = props.Enabled
                end
            end
        end
    end
    if setfpscap then setfpscap(60) end
end

-- Switch Listener
ToggleContainer.MouseButton1Click:Connect(function()
    IsEnabled = not IsEnabled
    if IsEnabled then
        SaveGameGraphics()
        TurnOnFPS()
        -- Animated Toggle Switch (ON Style)
        ToggleContainer:TweenBackgroundColor3(Color3.fromRGB(35, 150, 250), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
        ToggleCircle:TweenPosition(UDim2.new(0, 27, 0, 3), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
    else
        TurnOffFPS()
        -- Animated Toggle Switch (OFF Style)
        ToggleContainer:TweenBackgroundColor3(Color3.fromRGB(60, 64, 72), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
        ToggleCircle:TweenPosition(UDim2.new(0, 3, 0, 3), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2)
    end
end)

-- Window Close Mechanism
CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenButton.Visible = true
end)

-- Window Open Mechanism
OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenButton.Visible = false
end)
