-- VXT SCRIPTS
-- Advanced Roblox Studio UI Framework (Safe Demo Version)

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Gui = Instance.new("ScreenGui")
Gui.Name = "VXTScripts"
Gui.ResetOnSpawn = false
Gui.Parent = PlayerGui

local Accent = Color3.fromRGB(170,0,255)

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(950,600)
Main.Position = UDim2.fromScale(.5,.5)
Main.AnchorPoint = Vector2.new(.5,.5)
Main.BackgroundColor3 = Color3.fromRGB(18,18,22)
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,18)

local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 2
Stroke.Color = Accent
Stroke.Parent = Main

-- Draggable
local dragging = false
local dragStart,startPos

Main.InputBegan:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = i.Position
		startPos = Main.Position
	end
end)

UserInputService.InputEnded:Connect(function(i)
	if i.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UserInputService.InputChanged:Connect(function(i)
	if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = i.Position - dragStart
		Main.Position = UDim2.new(
			startPos.X.Scale,startPos.X.Offset+delta.X,
			startPos.Y.Scale,startPos.Y.Offset+delta.Y
		)
	end
end)

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,60)
Header.BackgroundTransparency = 1
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-120,1,0)
Title.BackgroundTransparency = 1
Title.Text = "VXT SCRIPTS"
Title.Font = Enum.Font.Arcade
Title.TextScaled = true
Title.TextColor3 = Color3.new(1,1,1)
Title.Parent = Header

-- Minimize
local Min = Instance.new("TextButton")
Min.Size = UDim2.fromOffset(40,40)
Min.Position = UDim2.new(1,-90,0,10)
Min.Text = "-"
Min.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(40,40)
Close.Position = UDim2.new(1,-45,0,10)
Close.Text = "X"
Close.Parent = Header

Close.MouseButton1Click:Connect(function()
	Gui:Destroy()
end)

local minimized = false
Min.MouseButton1Click:Connect(function()
	minimized = not minimized
	TweenService:Create(Main,TweenInfo.new(.3),{
		Size = minimized and UDim2.fromOffset(950,60) or UDim2.fromOffset(950,600)
	}):Play()
end)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0,200,1,-60)
Sidebar.Position = UDim2.new(0,0,0,60)
Sidebar.BackgroundColor3 = Color3.fromRGB(24,24,30)
Sidebar.Parent = Main

local Search = Instance.new("TextBox")
Search.Size = UDim2.new(1,-10,0,35)
Search.Position = UDim2.new(0,5,0,5)
Search.PlaceholderText = "Search..."
Search.Text = ""
Search.Parent = Sidebar

local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1,0,1,-45)
TabHolder.Position = UDim2.new(0,0,0,45)
TabHolder.BackgroundTransparency = 1
TabHolder.Parent = Sidebar

local Layout = Instance.new("UIListLayout")
Layout.Parent = TabHolder

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-210,1,-70)
Content.Position = UDim2.new(0,205,0,65)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}

local function createPage(name)
	local page = Instance.new("ScrollingFrame")
	page.Size = UDim2.fromScale(1,1)
	page.Visible = false
	page.Parent = Content

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1,0,0,50)
	label.Text = name
	label.Font = Enum.Font.FredokaOne
	label.TextSize = 32
	label.BackgroundTransparency = 1
	label.TextColor3 = Color3.new(1,1,1)
	label.Parent = page

	return page
end

for _,name in ipairs({"Trading","Duel Finder","Duel Hub","Configs"}) do
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1,-10,0,40)
	b.Text = name
	b.Font = Enum.Font.FredokaOne
	b.Parent = TabHolder

	local page = createPage(name)
	Pages[name] = page

	b.MouseButton1Click:Connect(function()
		for _,p in pairs(Pages) do p.Visible = false end
		page.Visible = true
	end)
end

Pages["Trading"].Visible = true

-- Sample content
for i,text in ipairs({
	"Freeze Trade (Demo)",
	"Auto Accept (Demo)",
	"Trade History",
	"Trade Notifications"
}) do
	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(0,250,0,35)
	t.Position = UDim2.new(0,20,0,60 + (i*40))
	t.Text = text
	t.Font = Enum.Font.FredokaOne
	t.TextColor3 = Color3.new(1,1,1)
	t.BackgroundTransparency = 1
	t.Parent = Pages["Trading"]
end

-- Fake Duel Feed
task.spawn(function()
	local names = {"ShadowX","Void","Ghost","VXT","Nova","Pixel","Titan"}
	while task.wait(2) do
		if Pages["Duel Finder"] then
			local lbl = Instance.new("TextLabel")
			lbl.Size = UDim2.new(0,220,0,30)
			lbl.Position = UDim2.new(0,math.random(0,400),0,math.random(60,400))
			lbl.Text = names[math.random(1,#names)].." queued for duel"
			lbl.BackgroundTransparency = 1
			lbl.TextColor3 = Color3.new(1,1,1)
			lbl.Parent = Pages["Duel Finder"]
			game.Debris:AddItem(lbl,4)
		end
	end
end)

-- Notification function
local function Notify(msg)
	local n = Instance.new("TextLabel")
	n.Size = UDim2.fromOffset(250,50)
	n.Position = UDim2.new(1,-260,1,-60)
	n.Text = msg
	n.Parent = Gui
	wait(3)
	n:Destroy()
end

Notify("VXT SCRIPTS Loaded")

-- RGB Pulse
RunService.RenderStepped:Connect(function()
	local h = (tick()*0.15)%1
	Stroke.Color = Color3.fromHSV(h,1,1)
end)

print("Advanced VXT Loaded")
