local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local UIStroke = Instance.new("UIStroke")
local SpeedInput = Instance.new("TextBox")
local ApplyButton = Instance.new("TextButton")

ScreenGui.Parent = game:GetService("CoreGui")

Frame.Name = "MainFrame"
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Frame.Position = UDim2.new(0.5, -75, 0.5, -60)
Frame.Size = UDim2.new(0, 150, 0, 120)
Frame.Active = true
Frame.Draggable = true 

UIStroke.Parent = Frame
UIStroke.Thickness = 2
UIStroke.Color = Color3.fromRGB(60, 60, 60)
UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

SpeedInput.Name = "SpeedInput"
SpeedInput.Parent = Frame
SpeedInput.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
SpeedInput.Position = UDim2.new(0.1, 0, 0.15, 0)
SpeedInput.Size = UDim2.new(0.8, 0, 0, 35)
SpeedInput.Font = Enum.Font.SourceSans
SpeedInput.PlaceholderText = "Speed Value"
SpeedInput.Text = ""
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.TextSize = 16
SpeedInput.BorderSizePixel = 0

ApplyButton.Name = "ApplyButton"
ApplyButton.Parent = Frame
ApplyButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
ApplyButton.Position = UDim2.new(0.1, 0, 0.55, 0)
ApplyButton.Size = UDim2.new(0.8, 0, 0, 35)
ApplyButton.Font = Enum.Font.SourceSansBold
ApplyButton.Text = "Apply & Spoof"
ApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyButton.TextSize = 16
ApplyButton.BorderSizePixel = 0

local hooked = false

ApplyButton.MouseButton1Click:Connect(function()
    local p = game:GetService("Players").LocalPlayer
    local char = p.Character
    if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    local root = char:FindFirstChild("HumanoidRootPart")
    
    local newSpeed = tonumber(SpeedInput.Text) or 16
    
    if not hooked and root then
        local old
        old = hookmetamethod(game, "__index", function(self, key)
            if self == root and key == "WalkSpeed" then
                return 16
            end
            return old(self, key)
        end)
        hooked = true
        print("Hooked")
        ApplyButton.Text = "Applied"
        ApplyButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    end

    if hum then
        hum.WalkSpeed = newSpeed
    end
end)
