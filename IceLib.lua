--// Ice Library - Core
--// Part 1

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

print("Ice Library Loaded!")

local Ice = {}

local Tabs = {}
local CurrentTab = nil

-- Remove old GUI
local Old = PlayerGui:FindFirstChild("IceLibrary")
if Old then
    Old:Destroy()
end

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IceLibrary"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = PlayerGui

-- Main Frame
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 600, 0, 360)
Main.Position = UDim2.new(0.5, -300, 0.5, -180)
Main.BackgroundColor3 = Color3.fromRGB(18, 24, 34)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = Main

-- Ice Glow
local Glow = Instance.new("UIStroke")
Glow.Color = Color3.fromRGB(120, 220, 255)
Glow.Thickness = 2
Glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
Glow.Parent = Main

-- Top Bar
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 38, 52)
TopBar.BorderSizePixel = 0
TopBar.Parent = Main

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 12)
TopCorner.Parent = TopBar

-- Fix bottom rounding
local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(1, 0, 0, 12)
Fill.Position = UDim2.new(0, 0, 1, -12)
Fill.BackgroundColor3 = TopBar.BackgroundColor3
Fill.BorderSizePixel = 0
Fill.Parent = TopBar

-- Title
local Title = Instance.new("TextLabel")
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 12, 0, 0)
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Font = Enum.Font.GothamBold
Title.Text = "Ice Library"
Title.TextSize = 18
Title.TextColor3 = Color3.fromRGB(180, 240, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- Tabs Holder
local TabButtons = Instance.new("ScrollingFrame")
TabButtons.Name = "TabButtons"
TabButtons.Position = UDim2.new(0, 0, 0, 38)
TabButtons.Size = UDim2.new(0, 170, 1, -38)
TabButtons.BackgroundColor3 = Color3.fromRGB(23, 30, 42)
TabButtons.BorderSizePixel = 0
TabButtons.ScrollBarThickness = 3
TabButtons.CanvasSize = UDim2.new(0,0,0,0)
TabButtons.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.Padding = UDim.new(0,6)
TabLayout.Parent = TabButtons

local TabPadding = Instance.new("UIPadding")
TabPadding.PaddingTop = UDim.new(0,8)
TabPadding.PaddingLeft = UDim.new(0,8)
TabPadding.PaddingRight = UDim.new(0,8)
TabPadding.Parent = TabButtons

-- Content
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Position = UDim2.new(0,170,0,38)
Content.Size = UDim2.new(1,-170,1,-38)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- Dragging (same feel as CrimsonLib)
local Dragging = false
local DragInput
local DragStart
local StartPos

TopBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
	or input.UserInputType == Enum.UserInputType.Touch then

		Dragging = true
		DragStart = input.Position
		StartPos = Main.Position

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				Dragging = false
			end
		end)
	end
end)

TopBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement
	or input.UserInputType == Enum.UserInputType.Touch then
		DragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == DragInput and Dragging then
		local Delta = input.Position - DragStart

		Main.Position = UDim2.new(
			StartPos.X.Scale,
			StartPos.X.Offset + Delta.X,
			StartPos.Y.Scale,
			StartPos.Y.Offset + Delta.Y
		)
	end
end)

--// Part 2
--// Top Bar Buttons (- and X)

local ButtonHolder = Instance.new("Frame")
ButtonHolder.Name = "ButtonHolder"
ButtonHolder.AnchorPoint = Vector2.new(1, 0.5)
ButtonHolder.Position = UDim2.new(1, -10, 0.5, 0)
ButtonHolder.Size = UDim2.new(0, 64, 0, 24)
ButtonHolder.BackgroundTransparency = 1
ButtonHolder.Parent = TopBar

local ButtonLayout = Instance.new("UIListLayout")
ButtonLayout.FillDirection = Enum.FillDirection.Horizontal
ButtonLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
ButtonLayout.Padding = UDim.new(0, 6)
ButtonLayout.Parent = ButtonHolder

-- Minimize Button
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.new(0, 24, 0, 24)
Minimize.BackgroundColor3 = Color3.fromRGB(90, 210, 255)
Minimize.Text = "—"
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 18
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.BorderSizePixel = 0
Minimize.AutoButtonColor = false
Minimize.Parent = ButtonHolder

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(1,0)
MinCorner.Parent = Minimize

-- Close Button
local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0, 24, 0, 24)
Close.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
Close.Text = "×"
Close.Font = Enum.Font.GothamBold
Close.TextSize = 18
Close.TextColor3 = Color3.new(1,1,1)
Close.BorderSizePixel = 0
Close.AutoButtonColor = false
Close.Parent = ButtonHolder

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1,0)
CloseCorner.Parent = Close

-- Hover / Press Animation
local function AnimateButton(Button, NormalColor, HoverColor)
	Button.MouseEnter:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.15), {
			Size = UDim2.new(0, 28, 0, 28),
			BackgroundColor3 = HoverColor
		}):Play()
	end)

	Button.MouseLeave:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.15), {
			Size = UDim2.new(0, 24, 0, 24),
			BackgroundColor3 = NormalColor
		}):Play()
	end)

	Button.MouseButton1Down:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.08), {
			Size = UDim2.new(0, 21, 0, 21)
		}):Play()
	end)

	Button.MouseButton1Up:Connect(function()
		TweenService:Create(Button, TweenInfo.new(0.08), {
			Size = UDim2.new(0, 28, 0, 28)
		}):Play()
	end)
end

AnimateButton(
	Minimize,
	Color3.fromRGB(90, 210, 255),
	Color3.fromRGB(140, 230, 255)
)

AnimateButton(
	Close,
	Color3.fromRGB(255, 90, 90),
	Color3.fromRGB(255, 120, 120)
)

-- Variables
local Minimized = false
local OriginalSize = Main.Size

-- Minimize Animation
Minimize.MouseButton1Click:Connect(function()
	Minimized = not Minimized

	if Minimized then
		TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			Size = UDim2.new(OriginalSize.X.Scale, OriginalSize.X.Offset, 0, 38)
		}):Play()

		TabButtons.Visible = false
		Content.Visible = false
	else
		TabButtons.Visible = true
		Content.Visible = true

		TweenService:Create(Main, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
			Size = OriginalSize
		}):Play()
	end
end)

-- Close Animation
Close.MouseButton1Click:Connect(function()
	local Tween = TweenService:Create(
		Main,
		TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In),
		{
			Size = UDim2.new(0,0,0,0),
			BackgroundTransparency = 1
		}
	)

	Tween:Play()

	Tween.Completed:Connect(function()
		ScreenGui:Destroy()
	end)
end)

--// Ice:CreateSplash()
--// Part 3

function Ice:CreateSplash(Settings)
	Settings = Settings or {}

	local SplashText = Settings.Text or "Loading..."

	local Splash = Instance.new("Frame")
	Splash.Name = "Splash"
	Splash.Size = UDim2.new(1,0,1,0)
	Splash.Position = UDim2.new(0,0,0,0)
	Splash.BackgroundColor3 = Color3.fromRGB(80,190,255)
	Splash.BorderSizePixel = 0
	Splash.ZIndex = 999
	Splash.Parent = ScreenGui

	local Label = Instance.new("TextLabel")
	Label.AnchorPoint = Vector2.new(0.5,0.5)
	Label.Position = UDim2.new(0.5,0,0.5,0)
	Label.Size = UDim2.new(0.9,0,0,60)
	Label.BackgroundTransparency = 1
	Label.Font = Enum.Font.GothamBold
	Label.Text = ""
	Label.TextColor3 = Color3.fromRGB(255,255,255)
	Label.TextSize = 34
	Label.TextTransparency = 0
	Label.ZIndex = 1000
	Label.Parent = Splash

	-- Typewriter Effect
	for i = 1, #SplashText do
		Label.Text = string.sub(SplashText,1,i)
		task.wait(0.05)
	end

	task.wait(0.8)

	-- Fade Out
	TweenService:Create(
		Splash,
		TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
		{
			BackgroundTransparency = 1
		}
	):Play()

	TweenService:Create(
		Label,
		TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
		{
			TextTransparency = 1
		}
	):Play()

	task.wait(0.4)
	Splash:Destroy()
end

--// Ice:CreateNotif()
--// Part 4

function Ice:CreateNotif(Settings)
	Settings = Settings or {}

	local TitleText = Settings.Title or "Notification"
	local BodyText = Settings.Text or ""

	-- Notification Holder
	local Holder = ScreenGui:FindFirstChild("IceNotifications")

	if not Holder then
		Holder = Instance.new("Frame")
		Holder.Name = "IceNotifications"
		Holder.AnchorPoint = Vector2.new(1,1)
		Holder.Position = UDim2.new(1,-15,1,-15)
		Holder.Size = UDim2.new(0,320,1,-30)
		Holder.BackgroundTransparency = 1
		Holder.Parent = ScreenGui

		local Layout = Instance.new("UIListLayout")
		Layout.FillDirection = Enum.FillDirection.Vertical
		Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
		Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
		Layout.Padding = UDim.new(0,8)
		Layout.Parent = Holder
	end

	-- Notification
	local Notif = Instance.new("Frame")
	Notif.Size = UDim2.new(1,0,0,75)
	Notif.BackgroundColor3 = Color3.fromRGB(24,32,45)
	Notif.BorderSizePixel = 0
	Notif.ClipsDescendants = true
	Notif.BackgroundTransparency = 1
	Notif.Parent = Holder

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,10)
	Corner.Parent = Notif

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Thickness = 2
	Stroke.Parent = Notif

	local Glow = Instance.new("Frame")
	Glow.Size = UDim2.new(0,5,1,0)
	Glow.BackgroundColor3 = Color3.fromRGB(120,220,255)
	Glow.BorderSizePixel = 0
	Glow.Parent = Notif

	local GlowCorner = Instance.new("UICorner")
	GlowCorner.CornerRadius = UDim.new(0,10)
	GlowCorner.Parent = Glow

	local Title = Instance.new("TextLabel")
	Title.BackgroundTransparency = 1
	Title.Position = UDim2.new(0,14,0,8)
	Title.Size = UDim2.new(1,-20,0,20)
	Title.Font = Enum.Font.GothamBold
	Title.Text = TitleText
	Title.TextSize = 17
	Title.TextColor3 = Color3.fromRGB(190,240,255)
	Title.TextXAlignment = Enum.TextXAlignment.Left
	Title.Parent = Notif

	local Text = Instance.new("TextLabel")
	Text.BackgroundTransparency = 1
	Text.Position = UDim2.new(0,14,0,30)
	Text.Size = UDim2.new(1,-20,0,35)
	Text.Font = Enum.Font.Gotham
	Text.Text = BodyText
	Text.TextWrapped = true
	Text.TextSize = 14
	Text.TextColor3 = Color3.fromRGB(255,255,255)
	Text.TextXAlignment = Enum.TextXAlignment.Left
	Text.TextYAlignment = Enum.TextYAlignment.Top
	Text.Parent = Notif

	-- Slide In
	Notif.Position = UDim2.new(1.2,0,0,0)

	TweenService:Create(
		Notif,
		TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
		{
			Position = UDim2.new(0,0,0,0),
			BackgroundTransparency = 0
		}
	):Play()

	-- Stay
	task.wait(3)

	-- Slide Out
	local Out = TweenService:Create(
		Notif,
		TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.In),
		{
			Position = UDim2.new(1.2,0,0,0),
			BackgroundTransparency = 1
		}
	)

	Out:Play()

	Out.Completed:Connect(function()
		Notif:Destroy()
	end)
end

--// Part 5
--// Ice:CreateTab()

local Tab = {}
Tab.__index = Tab

function Ice:CreateTab(Name)
	Name = Name or "New Tab"

	-- Tab Button
	local Button = Instance.new("TextButton")
	Button.Name = Name
	Button.Size = UDim2.new(1,-10,0,38)
	Button.BackgroundColor3 = Color3.fromRGB(32,42,56)
	Button.BorderSizePixel = 0
	Button.AutoButtonColor = false
	Button.Font = Enum.Font.GothamBold
	Button.Text = Name
	Button.TextColor3 = Color3.fromRGB(210,210,210)
	Button.TextSize = 15
	Button.Parent = TabButtons

	local ButtonCorner = Instance.new("UICorner")
	ButtonCorner.CornerRadius = UDim.new(0,8)
	ButtonCorner.Parent = Button

	-- Blue Accent
	local Accent = Instance.new("Frame")
	Accent.Size = UDim2.new(0,4,1,0)
	Accent.BackgroundColor3 = Color3.fromRGB(120,220,255)
	Accent.Visible = false
	Accent.BorderSizePixel = 0
	Accent.Parent = Button

	local AccentCorner = Instance.new("UICorner")
	AccentCorner.CornerRadius = UDim.new(0,8)
	AccentCorner.Parent = Accent

	-- Container
	local Container = Instance.new("ScrollingFrame")
	Container.Name = Name
	Container.Size = UDim2.new(1,0,1,0)
	Container.BackgroundTransparency = 1
	Container.BorderSizePixel = 0
	Container.ScrollBarThickness = 3
	Container.CanvasSize = UDim2.new(0,0,0,0)
	Container.Visible = false
	Container.Parent = Content

	local Layout = Instance.new("UIListLayout")
	Layout.Padding = UDim.new(0,8)
	Layout.Parent = Container

	local Padding = Instance.new("UIPadding")
	Padding.PaddingTop = UDim.new(0,10)
	Padding.PaddingLeft = UDim.new(0,10)
	Padding.PaddingRight = UDim.new(0,10)
	Padding.PaddingBottom = UDim.new(0,10)
	Padding.Parent = Container

	Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		Container.CanvasSize = UDim2.new(0,0,0,Layout.AbsoluteContentSize.Y + 10)
	end)

	local NewTab = setmetatable({}, Tab)
	NewTab.Button = Button
	NewTab.Container = Container

	-- Animation
	Button.MouseButton1Click:Connect(function()

		if CurrentTab then
			CurrentTab.Container.Visible = false

			TweenService:Create(CurrentTab.Button,TweenInfo.new(0.2),{
				BackgroundColor3 = Color3.fromRGB(32,42,56),
				TextColor3 = Color3.fromRGB(210,210,210)
			}):Play()

			CurrentTab.Button:FindFirstChildWhichIsA("Frame").Visible = false
		end

		Container.Visible = true
		Accent.Visible = true
		CurrentTab = NewTab

		TweenService:Create(Button,TweenInfo.new(0.2),{
			BackgroundColor3 = Color3.fromRGB(55,90,120),
			TextColor3 = Color3.fromRGB(255,255,255)
		}):Play()
	end)

	-- Auto-select first tab
	if not CurrentTab then
		CurrentTab = NewTab
		Container.Visible = true
		Accent.Visible = true

		Button.BackgroundColor3 = Color3.fromRGB(55,90,120)
		Button.TextColor3 = Color3.fromRGB(255,255,255)
	end

	return NewTab
end

--// Tab:CreateTextbox()
--// Supports:
--// Mode = "Number"
--// Mode = "Text"

function Tab:CreateTextbox(Settings)
	Settings = Settings or {}

	local Title = Settings.Title or "Textbox"
	local Mode = Settings.Mode or "Text"
	local Current = Settings.Current or ""
	local Min = Settings.Min or 0
	local Max = Settings.Max or math.huge
	local Callback = Settings.Callback or function() end

	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(1,0,0,52)
	Holder.BackgroundColor3 = Color3.fromRGB(34,45,60)
	Holder.BorderSizePixel = 0
	Holder.Parent = self.Container

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Thickness = 1
	Stroke.Parent = Holder

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0,12,0,0)
	TitleLabel.Size = UDim2.new(0.55,0,1,0)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextColor3 = Color3.new(1,1,1)
	TitleLabel.TextSize = 15
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Holder

	local Box = Instance.new("TextBox")
	Box.AnchorPoint = Vector2.new(1,0.5)
	Box.Position = UDim2.new(1,-10,0.5,0)
	Box.Size = UDim2.new(0,110,0,32)
	Box.BackgroundColor3 = Color3.fromRGB(25,33,46)
	Box.BorderSizePixel = 0
	Box.ClearTextOnFocus = false
	Box.Font = Enum.Font.Gotham
	Box.TextSize = 15
	Box.TextColor3 = Color3.fromRGB(255,255,255)
	Box.Parent = Holder

	local BoxCorner = Instance.new("UICorner")
	BoxCorner.CornerRadius = UDim.new(0,6)
	BoxCorner.Parent = Box

	local BoxStroke = Instance.new("UIStroke")
	BoxStroke.Color = Color3.fromRGB(120,220,255)
	BoxStroke.Parent = Box

	if Mode == "Number" then
		Current = tonumber(Current) or Min
		Box.Text = tostring(Current)
		Box.PlaceholderText = tostring(Current)
	else
		Current = tostring(Current)
		Box.Text = Current
		Box.PlaceholderText = Current
	end

	Box.PlaceholderColor3 = Color3.fromRGB(170,170,170)

	Box.Focused:Connect(function()
		TweenService:Create(BoxStroke,TweenInfo.new(0.15),{
			Color = Color3.fromRGB(180,240,255)
		}):Play()
	end)

	Box.FocusLost:Connect(function()

		TweenService:Create(BoxStroke,TweenInfo.new(0.15),{
			Color = Color3.fromRGB(120,220,255)
		}):Play()

		if Mode == "Number" then

			local Value = tonumber(Box.Text)

			if not Value then
				Value = Current
			end

			Value = math.clamp(Value, Min, Max)

			Current = Value
			Box.Text = tostring(Value)

			task.spawn(Callback, Value)

		else

			Current = Box.Text

			task.spawn(Callback, Current)

		end

	end)

	return Box
end

--// Tab:CreateSlider()

function Tab:CreateSlider(Settings)
	Settings = Settings or {}

	local Title = Settings.Title or "Slider"
	local Min = tonumber(Settings.Min) or 0
	local Max = tonumber(Settings.Max) or 100
	local Value = tonumber(Settings.Current) or Min
	local Callback = Settings.Callback or function() end

	Value = math.clamp(Value, Min, Max)

	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(1,0,0,62)
	Holder.BackgroundColor3 = Color3.fromRGB(34,45,60)
	Holder.BorderSizePixel = 0
	Holder.Parent = self.Container

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Parent = Holder

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0,12,0,6)
	TitleLabel.Size = UDim2.new(0.65,0,0,20)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextSize = 15
	TitleLabel.TextColor3 = Color3.new(1,1,1)
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Holder

	local ValueLabel = Instance.new("TextLabel")
	ValueLabel.BackgroundTransparency = 1
	ValueLabel.AnchorPoint = Vector2.new(1,0)
	ValueLabel.Position = UDim2.new(1,-12,0,6)
	ValueLabel.Size = UDim2.new(0,70,0,20)
	ValueLabel.Font = Enum.Font.GothamBold
	ValueLabel.Text = tostring(Value)
	ValueLabel.TextSize = 15
	ValueLabel.TextColor3 = Color3.fromRGB(180,240,255)
	ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	ValueLabel.Parent = Holder

	local Bar = Instance.new("Frame")
	Bar.Position = UDim2.new(0,12,1,-18)
	Bar.Size = UDim2.new(1,-24,0,6)
	Bar.BackgroundColor3 = Color3.fromRGB(22,30,40)
	Bar.BorderSizePixel = 0
	Bar.Parent = Holder

	local BarCorner = Instance.new("UICorner")
	BarCorner.CornerRadius = UDim.new(1,0)
	BarCorner.Parent = Bar

	local Fill = Instance.new("Frame")
	Fill.Size = UDim2.new((Value-Min)/(Max-Min),0,1,0)
	Fill.BackgroundColor3 = Color3.fromRGB(120,220,255)
	Fill.BorderSizePixel = 0
	Fill.Parent = Bar

	local FillCorner = Instance.new("UICorner")
	FillCorner.CornerRadius = UDim.new(1,0)
	FillCorner.Parent = Fill

	local Knob = Instance.new("Frame")
	Knob.AnchorPoint = Vector2.new(0.5,0.5)
	Knob.Position = UDim2.new((Value-Min)/(Max-Min),0,0.5,0)
	Knob.Size = UDim2.new(0,18,0,18)
	Knob.BackgroundColor3 = Color3.fromRGB(235,250,255)
	Knob.BorderSizePixel = 0
	Knob.Parent = Bar

	local KnobCorner = Instance.new("UICorner")
	KnobCorner.CornerRadius = UDim.new(1,0)
	KnobCorner.Parent = Knob

	local Dragging = false

	local function Update(Input)
		local Percent = math.clamp((Input.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X,0,1)

		Value = math.floor((Min + (Max-Min)*Percent)+0.5)

		Fill.Size = UDim2.new(Percent,0,1,0)
		Knob.Position = UDim2.new(Percent,0,0.5,0)
		ValueLabel.Text = tostring(Value)

		task.spawn(Callback,Value)
	end

	Bar.InputBegan:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1
		or Input.UserInputType == Enum.UserInputType.Touch then

			Dragging = true
			Update(Input)
		end
	end)

	Bar.InputEnded:Connect(function(Input)
		if Input.UserInputType == Enum.UserInputType.MouseButton1
		or Input.UserInputType == Enum.UserInputType.Touch then

			Dragging = false
		end
	end)

	UserInputService.InputChanged:Connect(function(Input)
		if Dragging and (Input.UserInputType == Enum.UserInputType.MouseMovement
		or Input.UserInputType == Enum.UserInputType.Touch) then
			Update(Input.Position)
		end
	end)

	return Holder
end

--// Tab:CreateDropdown()

function Tab:CreateDropdown(Settings)
	Settings = Settings or {}

	local Title = Settings.Title or "Dropdown"
	local Options = Settings.Options or {}
	local Current = Settings.Current or (Options[1] or "None")
	local Callback = Settings.Callback or function() end

	local Open = false

	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(1,0,0,50)
	Holder.BackgroundColor3 = Color3.fromRGB(34,45,60)
	Holder.BorderSizePixel = 0
	Holder.ClipsDescendants = true
	Holder.Parent = self.Container

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Parent = Holder

	local Button = Instance.new("TextButton")
	Button.Size = UDim2.new(1,0,0,50)
	Button.BackgroundTransparency = 1
	Button.Text = ""
	Button.Parent = Holder

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0,12,0,0)
	TitleLabel.Size = UDim2.new(0.55,0,1,0)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextSize = 15
	TitleLabel.TextColor3 = Color3.new(1,1,1)
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Holder

	local ValueLabel = Instance.new("TextLabel")
	ValueLabel.BackgroundTransparency = 1
	ValueLabel.AnchorPoint = Vector2.new(1,0.5)
	ValueLabel.Position = UDim2.new(1,-35,0.5,0)
	ValueLabel.Size = UDim2.new(0,140,0,20)
	ValueLabel.Font = Enum.Font.Gotham
	ValueLabel.Text = tostring(Current)
	ValueLabel.TextSize = 14
	ValueLabel.TextColor3 = Color3.fromRGB(180,240,255)
	ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	ValueLabel.Parent = Holder

	local Arrow = Instance.new("TextLabel")
	Arrow.BackgroundTransparency = 1
	Arrow.AnchorPoint = Vector2.new(1,0.5)
	Arrow.Position = UDim2.new(1,-12,0.5,0)
	Arrow.Size = UDim2.new(0,20,0,20)
	Arrow.Font = Enum.Font.GothamBold
	Arrow.Text = "▼"
	Arrow.TextSize = 14
	Arrow.TextColor3 = Color3.fromRGB(180,240,255)
	Arrow.Parent = Holder

	local List = Instance.new("Frame")
	List.Position = UDim2.new(0,0,0,50)
	List.Size = UDim2.new(1,0,0,#Options*36)
	List.BackgroundTransparency = 1
	List.Parent = Holder

	local Layout = Instance.new("UIListLayout")
	Layout.Padding = UDim.new(0,4)
	Layout.Parent = List

	for _,Option in ipairs(Options) do
		local Opt = Instance.new("TextButton")
		Opt.Size = UDim2.new(1,-12,0,32)
		Opt.Position = UDim2.new(0,6,0,0)
		Opt.BackgroundColor3 = Color3.fromRGB(25,33,46)
		Opt.BorderSizePixel = 0
		Opt.Font = Enum.Font.Gotham
		Opt.Text = Option
		Opt.TextSize = 14
		Opt.TextColor3 = Color3.new(1,1,1)
		Opt.Parent = List

		local OC = Instance.new("UICorner")
		OC.CornerRadius = UDim.new(0,6)
		OC.Parent = Opt

		Opt.MouseButton1Click:Connect(function()
			Current = Option
			ValueLabel.Text = Option

			Open = false

			TweenService:Create(Holder,TweenInfo.new(0.2),{
				Size = UDim2.new(1,0,0,50)
			}):Play()

			Arrow.Text = "▼"

			task.spawn(Callback,Option)
		end)
	end

	Button.MouseButton1Click:Connect(function()

		Open = not Open

		if Open then

			TweenService:Create(Holder,TweenInfo.new(0.2),{
				Size = UDim2.new(1,0,0,50+(#Options*36)+8)
			}):Play()

			Arrow.Text = "▲"

		else

			TweenService:Create(Holder,TweenInfo.new(0.2),{
				Size = UDim2.new(1,0,0,50)
			}):Play()

			Arrow.Text = "▼"

		end

	end)

	return Holder
end

--// Tab:CreateText()

function Tab:CreateText(Settings)
	Settings = Settings or {}

	local Text = Settings.Text or "Text"

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1,0,0,24)
	Label.BackgroundTransparency = 1
	Label.Font = Enum.Font.GothamBold
	Label.Text = Text
	Label.TextSize = 15
	Label.TextColor3 = Color3.fromRGB(235,245,255)
	Label.TextWrapped = true
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.AutomaticSize = Enum.AutomaticSize.Y
	Label.Parent = self.Container

	return Label
end

--// Tab:CreateParagraph()

function Tab:CreateParagraph(Settings)
	Settings = Settings or {}

	local Title = Settings.Title or "Paragraph"
	local Text = Settings.Text or ""

	local Holder = Instance.new("Frame")
	Holder.Size = UDim2.new(1,0,0,70)
	Holder.BackgroundColor3 = Color3.fromRGB(34,45,60)
	Holder.BorderSizePixel = 0
	Holder.AutomaticSize = Enum.AutomaticSize.Y
	Holder.Parent = self.Container

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Parent = Holder

	local Padding = Instance.new("UIPadding")
	Padding.PaddingTop = UDim.new(0,10)
	Padding.PaddingBottom = UDim.new(0,10)
	Padding.PaddingLeft = UDim.new(0,12)
	Padding.PaddingRight = UDim.new(0,12)
	Padding.Parent = Holder

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Size = UDim2.new(1,0,0,20)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextSize = 16
	TitleLabel.TextColor3 = Color3.fromRGB(190,240,255)
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Holder

	local Body = Instance.new("TextLabel")
	Body.BackgroundTransparency = 1
	Body.Position = UDim2.new(0,0,0,24)
	Body.Size = UDim2.new(1,0,0,40)
	Body.AutomaticSize = Enum.AutomaticSize.Y
	Body.Font = Enum.Font.Gotham
	Body.Text = Text
	Body.TextWrapped = true
	Body.TextSize = 14
	Body.TextColor3 = Color3.fromRGB(255,255,255)
	Body.TextXAlignment = Enum.TextXAlignment.Left
	Body.TextYAlignment = Enum.TextYAlignment.Top
	Body.Parent = Holder

	return Holder
end

--// Tab:CreateToggle()

function Tab:CreateToggle(Settings)
	Settings = Settings or {}

	local Title = Settings.Title or "Toggle"
	local State = Settings.Current or false
	local Callback = Settings.Callback or function() end

	local Holder = Instance.new("TextButton")
	Holder.Size = UDim2.new(1,0,0,42)
	Holder.BackgroundColor3 = Color3.fromRGB(34,45,60)
	Holder.BorderSizePixel = 0
	Holder.AutoButtonColor = false
	Holder.Text = ""
	Holder.Parent = self.Container

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0,8)
	Corner.Parent = Holder

	local Stroke = Instance.new("UIStroke")
	Stroke.Color = Color3.fromRGB(120,220,255)
	Stroke.Parent = Holder

	local TitleLabel = Instance.new("TextLabel")
	TitleLabel.BackgroundTransparency = 1
	TitleLabel.Position = UDim2.new(0,12,0,0)
	TitleLabel.Size = UDim2.new(0.65,0,1,0)
	TitleLabel.Font = Enum.Font.GothamBold
	TitleLabel.Text = Title
	TitleLabel.TextSize = 15
	TitleLabel.TextColor3 = Color3.new(1,1,1)
	TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
	TitleLabel.Parent = Holder

	local Status = Instance.new("TextLabel")
	Status.AnchorPoint = Vector2.new(1,0.5)
	Status.Position = UDim2.new(1,-12,0.5,0)
	Status.Size = UDim2.new(0,55,0,22)
	Status.BackgroundTransparency = 1
	Status.Font = Enum.Font.GothamBold
	Status.TextSize = 15
	Status.Parent = Holder

	local function Update()
		if State then
			Status.Text = "ON"
			Status.TextColor3 = Color3.fromRGB(120,255,170)
		else
			Status.Text = "OFF"
			Status.TextColor3 = Color3.fromRGB(255,120,120)
		end
	end

	Update()

	Holder.MouseEnter:Connect(function()
		TweenService:Create(Holder,TweenInfo.new(0.15),{
			BackgroundColor3 = Color3.fromRGB(45,60,80)
		}):Play()
	end)

	Holder.MouseLeave:Connect(function()
		TweenService:Create(Holder,TweenInfo.new(0.15),{
			BackgroundColor3 = Color3.fromRGB(34,45,60)
		}):Play()
	end)

	Holder.MouseButton1Down:Connect(function()
		TweenService:Create(Holder,TweenInfo.new(0.08),{
			Size = UDim2.new(1,-6,0,38)
		}):Play()
	end)

	Holder.MouseButton1Up:Connect(function()
		TweenService:Create(Holder,TweenInfo.new(0.08),{
			Size = UDim2.new(1,0,0,42)
		}):Play()
	end)

	Holder.MouseButton1Click:Connect(function()

		State = not State

		TweenService:Create(Status,TweenInfo.new(0.08),{
			TextTransparency = 1
		}):Play()

		task.wait(0.08)

		Update()

		Status.TextTransparency = 1

		TweenService:Create(Status,TweenInfo.new(0.12),{
			TextTransparency = 0
		}):Play()

		task.spawn(Callback, State)

	end)

	return Holder
end

return Ice
