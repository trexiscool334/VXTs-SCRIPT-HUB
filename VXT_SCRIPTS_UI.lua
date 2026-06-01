-- VXT SCRIPTS
-- Roblox Studio UI Framework Template
-- LocalScript

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VXTScripts"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(900, 550)
Main.Position = UDim2.fromScale(.5,.5)
Main.AnchorPoint = Vector2.new(.5,.5)
Main.BackgroundColor3 = Color3.fromRGB(18,18,22)
Main.Parent = ScreenGui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0,16)

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(170,0,255)
Stroke.Thickness = 2
Stroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,60)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,1,0)
Title.BackgroundTransparency = 1
Title.Text = "VXT SCRIPTS"
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 30
Title.TextColor3 = Color3.new(1,1,1)
Title.Parent = Header

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,180,1,-60)
Sidebar.Position = UDim2.new(0,0,0,60)
Sidebar.BackgroundColor3 = Color3.fromRGB(22,22,28)
Sidebar.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,8)
Layout.Parent = Sidebar

local Tabs = {"Trading","Duel Finder","Duel Hub","Configs"}
local Pages = {}

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-190,1,-70)
Content.Position = UDim2.new(0,190,0,65)
Content.BackgroundTransparency = 1
Content.Parent = Main

for _,TabName in ipairs(Tabs) do
	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1,-10,0,45)
	Button.Text = TabName
	Button.Font = Enum.Font.GothamBold
	Button.TextSize = 16
	Button.TextColor3 = Color3.new(1,1,1)
	Button.BackgroundColor3 = Color3.fromRGB(30,30,35)
	Button.Parent = Sidebar

	local Page = Instance.new("ScrollingFrame")
	Page.Size = UDim2.fromScale(1,1)
	Page.Visible = false
	Page.Parent = Content

	Pages[TabName] = Page

	Button.MouseButton1Click:Connect(function()
		for _,P in pairs(Pages) do
			P.Visible = false
		end
		Page.Visible = true
	end)
end

Pages["Trading"].Visible = true

print("VXT SCRIPTS UI Loaded")
