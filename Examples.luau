local Fluent, SaveManager, InterfaceManager, FloatingButtonManager = loadstring(readfile("Fluent-Modded.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
local FBM = FloatingButtonManager

local Window = Fluent:CreateWindow({
	Title = "Fluent-Modded",
	SubTitle = "Example",
	TabWidth = 160,
	Size = UDim2.fromOffset(580, 520),
	Search = {
		Enabled = true,
		Position = "Content",
	},
	UserProfile = {
		Enabled = true,
		Position = "SideBar",
	},
	Acrylic = true,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.LeftControl,
})

local Tabs = {
	Main = Window:AddTab({ Title = "Main", Icon = "house", Description = "Every element, variant and group of the library" }),
	Settings = Window:AddTab({ Title = "Settings", Icon = "settings", Description = "Interface, configs and floating buttons" }),
}

local Options = Fluent.Options

local Ready = false
local LastReport = {}

local function Report(Title, Value)
	if not Ready then
		return
	end

	local Now = os.clock()

	if LastReport[Title] and Now - LastReport[Title] < 0.4 then
		return
	end

	LastReport[Title] = Now

	Fluent:Notify({
		Title = "Example",
		Content = tostring(Title),
		SubContent = tostring(Value),
		Duration = 2,
	})
end

local function MakeDraggable(topbarobject, object, locked)
    local Dragging = false
    local DragInput
    local DragStart
    local StartPosition

    local Holding = false
    local HoldTime = 1.0
    local MoveCancelThreshold = 6
    local HoldToken = 0

    object:SetAttribute("Locked", locked or false)

    local function Update(input)
        if object:GetAttribute("Locked") then return end
        local delta = input.Position - DragStart
        if delta.Magnitude > MoveCancelThreshold then
            object:SetAttribute("Dragged", true)
        end
        object.Position = UDim2.new(
            StartPosition.X.Scale,
            StartPosition.X.Offset + delta.X,
            StartPosition.Y.Scale,
            StartPosition.Y.Offset + delta.Y
        )
    end

    local function ToggleLock()
        local newState = not object:GetAttribute("Locked")
        object:SetAttribute("Locked", newState)

        Fluent:Notify({
            Title = newState and "Button Locked" or "Button Unlocked",
            Content = newState and "This button is now locked in place." or "This button can now be moved.",
            Duration = 2
        })
    end

    topbarobject.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
        and input.UserInputType ~= Enum.UserInputType.Touch then
            return
        end

        Dragging = not object:GetAttribute("Locked")
        Holding = true
        DragStart = input.Position
        StartPosition = object.Position
        object:SetAttribute("Dragged", false)

        HoldToken += 1
        local token = HoldToken

        task.delay(HoldTime, function()
            if Holding and token == HoldToken then
                ToggleLock()
            end
        end)

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                Dragging = false
                Holding = false
            end
        end)
    end)

    topbarobject.InputChanged:Connect(function(input)
        if not DragStart then return end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            if (input.Position - DragStart).Magnitude > MoveCancelThreshold then
                Holding = false
            end
            DragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == DragInput and Dragging then
            Update(input)
        end
    end)
end

local DFunctions = {}

local TweenService = game:GetService("TweenService")

local ButtonStyle = {
	Noise = 1,
	Corner = 14,
}

local function ThemeValue(Name, Default)
	local Value = Fluent:GetThemeProperty(Name)

	if Value == nil then
		return Default
	end

	return Value
end

local function SampleSequence(Sequence, Time)
	local Keypoints = Sequence.Keypoints

	Time = math.clamp(Time, 0, 1)

	for Index = 1, #Keypoints - 1 do
		local From, To = Keypoints[Index], Keypoints[Index + 1]

		if Time <= To.Time then
			local Span = To.Time - From.Time

			if Span <= 0 then
				return To.Value
			end

			return From.Value:Lerp(To.Value, (Time - From.Time) / Span)
		end
	end

	return Keypoints[#Keypoints].Value
end

local function BlendSequences(From, To, Alpha)
	if Alpha <= 0 then
		return From
	end

	if Alpha >= 1 then
		return To
	end

	local Points = {}

	for Index = 0, 8 do
		local Time = Index / 8

		Points[Index + 1] = ColorSequenceKeypoint.new(
			Time,
			SampleSequence(From, Time):Lerp(SampleSequence(To, Time), Alpha)
		)
	end

	return ColorSequence.new(Points)
end

local function ScaleTransparency(Base, Strength)
	return 1 - (1 - Base) * math.clamp(Strength, 0, 1)
end

local function WindowTint()
	local Paint = Window and Window.AcrylicPaint

	if Paint and Paint.Tint then
		return Paint.Tint.BackgroundTransparency
	end

	return Fluent.TransparencyAmount or 0.45
end

local function IsAnimated()
	return Fluent.Animated == true and Fluent.ShineEnabled == true
end

local function ThemeSequences()
	local Static = ThemeValue("AcrylicGradient")

	if typeof(Static) ~= "ColorSequence" then
		Static = ColorSequence.new(Color3.fromRGB(60, 60, 64), Color3.fromRGB(30, 30, 34))
	end

	local Pair = ThemeValue("ButtonGradient")
	local Animated, Stroke = Static, nil

	if typeof(Pair) == "table" then
		if typeof(Pair.Background) == "ColorSequence" then
			Animated = Pair.Background
		end

		if typeof(Pair.Stroke) == "ColorSequence" then
			Stroke = Pair.Stroke
		end
	end

	if not Stroke then
		Stroke = ColorSequence.new(ThemeValue("Accent", Color3.new(1, 1, 1)))
	end

	return Static, Animated, Stroke
end

local ButtonFont = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

local function PingPong(Value)
	return 0.5 - 0.5 * math.cos(Value * math.pi * 2)
end

local function Bump(Distance, Width)
	local Ratio = Distance / Width

	return math.exp(-Ratio * Ratio)
end

local function Tuning(Key)
	if Fluent.GetAnimationTuning then
		return Fluent:GetAnimationTuning(Key) or 1
	end

	return 1
end

-- follows the Animated Theme group of the Interface Manager
local function AnimationParams(Shine)
	return {
		Speed = (Shine.Speed or 0.5) * Tuning("Speed"),
		Rotation = (Shine.RotationSpeed or 25) * Tuning("Rotation") * 1.2,
		Glow = Tuning("Glow"),
		Pulse = Tuning("Pulse"),
		Sway = (Shine.Sway or 16) * Tuning("Motion"),
	}
end

local function Glide(Object, Time, Properties)
	TweenService:Create(Object, TweenInfo.new(Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), Properties):Play()
end

function DFunctions.CreateButton(ButtonName, Name, Size1, Size2, ScriptLogic, CircleMode)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = ButtonName
    screenGui.ResetOnSpawn = false
    screenGui.Parent = LocalPlayer.PlayerGui

    local frame = Instance.new("Frame")
    frame.Name = ButtonName
    frame.Size = UDim2.new(Size1, 0, Size2, 0)
    frame.Position = UDim2.new(0.5 - Size1 / 2, 0, 0.5 - Size2 / 2, 0)
    frame.BackgroundTransparency = 1
    frame.Parent = screenGui

    local body = Instance.new("Frame")
    body.Name = "Body"
    body.Size = UDim2.fromScale(1, 1)
    body.BackgroundTransparency = 1
    body.Parent = frame

    local scale = Instance.new("UIScale")
    scale.Scale = 0.85
    scale.Parent = body

    local corners = {}

    local function Round(Parent)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, ButtonStyle.Corner)
        corner.Parent = Parent
        table.insert(corners, corner)
        return corner
    end

    local function Layer(Class, Properties)
        local object = Instance.new(Class)
        object.Size = UDim2.fromScale(1, 1)
        object.BorderSizePixel = 0

        for Key, Value in pairs(Properties) do
            object[Key] = Value
        end

        object.Parent = body
        Round(object)

        return object
    end

    -- acrylic stack: tint, gradient, noise, gloss, stroke, hover
    local tint = Layer("Frame", { Name = "Tint", BackgroundColor3 = Color3.new(0, 0, 0) })

    local paint = Layer("Frame", {
        Name = "Gradient",
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.4,
    })

    local gradient = Instance.new("UIGradient")
    gradient.Rotation = 55
    gradient.Parent = paint

    local grain = Layer("ImageLabel", {
        Name = "Grain",
        BackgroundTransparency = 1,
        Image = "rbxassetid://9968344105",
        ImageTransparency = 0.98,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(128, 128),
    })

    local noise = Layer("ImageLabel", {
        Name = "Noise",
        BackgroundTransparency = 1,
        Image = "rbxassetid://9968344227",
        ImageTransparency = 0.9,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(128, 128),
    })

    local gloss = Layer("Frame", {
        Name = "Gloss",
        BackgroundColor3 = Color3.new(1, 1, 1),
    })

    local glossGradient = Instance.new("UIGradient")
    glossGradient.Rotation = 90
    glossGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.8),
        NumberSequenceKeypoint.new(0.45, 0.94),
        NumberSequenceKeypoint.new(1, 1),
    })
    glossGradient.Parent = gloss

    local border = Layer("Frame", { Name = "Stroke", BackgroundTransparency = 1 })

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 2
    stroke.Color = Color3.new(1, 1, 1)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = border

    local strokeGradient = Instance.new("UIGradient")
    strokeGradient.Parent = stroke

    local hover = Layer("Frame", { Name = "Hover", BackgroundTransparency = 1 })

    local button = Instance.new("TextButton")
    button.Name = "Button"
    button.Size = UDim2.fromScale(1, 1)
    button.BackgroundTransparency = 1
    button.Text = Name
    button.FontFace = ButtonFont
    button.TextSize = 20
    button.AutoButtonColor = false
    button.Parent = body

    local toggle = Instance.new("TextButton")
    toggle.Name = "ShapeSwitch"
    toggle.Size = UDim2.new(0, 28, 0, 28)
    toggle.Position = UDim2.new(1, 6, 0.5, -14)
    toggle.BackgroundTransparency = 0.1
    toggle.AutoButtonColor = false
    toggle.FontFace = ButtonFont
    toggle.TextSize = 16
    toggle.Text = "○"
    toggle.Visible = false
    toggle.Parent = body

    local toggleCorner = Instance.new("UICorner")
    toggleCorner.CornerRadius = UDim.new(1, 0)
    toggleCorner.Parent = toggle

    local toggleStroke = Instance.new("UIStroke")
    toggleStroke.Thickness = 1
    toggleStroke.Transparency = 0.5
    toggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    toggleStroke.Parent = toggle

    local state = {
        ThemeName = nil,
        Noise = nil,
        Tint = nil,
        Blend = IsAnimated() and 1 or 0,
        LastBlend = -1,
        Phase = 0,
        Flow = 0,
        Wave = 0,
        Sweep = 0,
        Counter = 0,
        Sway = 0,
        Breath = 0,
        Static = nil,
        Palette = nil,
        Stroke = nil,
        Shine = {},
        Base = 55,
    }

    local function ApplyTheme()
        local Main = ThemeValue("AcrylicMain", Color3.fromRGB(30, 30, 30))
        local Border = ThemeValue("AcrylicBorder", Color3.fromRGB(80, 80, 80))
        local Text = ThemeValue("Text", Color3.new(1, 1, 1))

        tint.BackgroundColor3 = Main
        hover.BackgroundColor3 = Text
        button.TextColor3 = Text

        toggle.BackgroundColor3 = Main
        toggle.TextColor3 = Text
        toggleStroke.Color = Border

        grain.ImageTransparency = ScaleTransparency(0.98, ButtonStyle.Noise)
        noise.ImageTransparency = ScaleTransparency(ThemeValue("AcrylicNoise", 0.9), ButtonStyle.Noise)

        local Shine = ThemeValue("Shine")

        state.Shine = typeof(Shine) == "table" and Shine or {}
        state.Static, state.Palette, state.Stroke = ThemeSequences()
        state.Base = ThemeValue("AcrylicRotation", 55)
        state.LastBlend = -1

        strokeGradient.Color = state.Stroke
    end

    local function Compose(Eased, Params)
        local Palette = state.Palette
        local Mid = SampleSequence(Palette, 0.5)
        local Shine = state.Shine
        local Highlight = Shine.Highlight or Mid:Lerp(Color3.new(1, 1, 1), 0.3)
        local Depth = Shine.Depth or SampleSequence(Palette, 0)
        local Width = math.max(Shine.Width or 0.22, 0.05)
        local Intensity = math.min((Shine.Intensity or 0.4) * Params.Glow, 1)
        local Breathe = (Shine.Breathe or 0.12) * Params.Pulse
        local Primary = -0.3 + PingPong(state.Sweep) * 1.6
        local Secondary = 1.3 - PingPong(state.Counter) * 1.6
        local Breath = (math.sin(state.Breath) + 1) * 0.5
        local Points = {}

        for Index = 0, 12 do
            local Time = Index / 12
            local Lead = SampleSequence(Palette, PingPong(Time * 0.5 - state.Flow))
            local Trail = SampleSequence(Palette, PingPong(Time * 0.8 + state.Wave))
            local Color = Lead:Lerp(Trail, 0.35):Lerp(Depth, Breath * Breathe)
            local Lift = math.min(Bump(Time - Primary, Width) + Bump(Time - Secondary, Width * 1.4) * 0.45, 1)

            Color = Color:Lerp(Highlight, Lift * Intensity)
            Points[Index + 1] = ColorSequenceKeypoint.new(Time, SampleSequence(state.Static, Time):Lerp(Color, Eased))
        end

        return ColorSequence.new(Points)
    end

    local connection
    connection = RunService.Heartbeat:Connect(function(dt)
        if not frame.Parent then
            connection:Disconnect()
            return
        end

        if Fluent.Theme ~= state.ThemeName or ButtonStyle.Noise ~= state.Noise then
            state.ThemeName = Fluent.Theme
            state.Noise = ButtonStyle.Noise
            ApplyTheme()
        end

        local Amount = WindowTint()

        if Amount ~= state.Tint then
            state.Tint = Amount
            tint.BackgroundTransparency = Amount
        end

        dt = math.min(dt, 1 / 20)

        local Target = IsAnimated() and 1 or 0

        if state.Blend ~= Target then
            local Step = dt / 0.6

            if Target > state.Blend then
                state.Blend = math.min(state.Blend + Step, Target)
            else
                state.Blend = math.max(state.Blend - Step, Target)
            end
        end

        local Eased = state.Blend * state.Blend * (3 - 2 * state.Blend)
        local Idle = Eased == 0 and state.LastBlend == 0

        if Idle and state.Phase == 0 then
            return
        end

        local Params = AnimationParams(state.Shine)
        local Advance = dt * Params.Speed

        if Eased > 0 then
            state.Flow = (state.Flow + Advance * 0.16) % 1
            state.Wave = (state.Wave + Advance * 0.09) % 1
            state.Sweep = (state.Sweep + Advance * 0.2) % 1
            state.Counter = (state.Counter + Advance * 0.13) % 1
            state.Sway = (state.Sway + Advance * 0.0715) % 1
            state.Breath = (state.Breath + Advance * 1.4) % (math.pi * 2)
        end

        -- the original stroke: spins while animated, rests at 0 otherwise
        if Target == 1 then
            state.Phase = (state.Phase + Params.Rotation * dt) % 360
        elseif state.Phase ~= 0 then
            local Next = state.Phase + Params.Rotation * dt

            state.Phase = (Params.Rotation <= 0 or Next >= 360) and 0 or Next
        end

        strokeGradient.Rotation = state.Phase

        if Idle then
            return
        end

        gradient.Color = Compose(Eased, Params)
        gradient.Rotation = state.Base
            + (math.sin(state.Sway * math.pi * 4) * Params.Sway + math.sin(state.Sway * math.pi * 2 + 1.3) * Params.Sway * 0.5) * Eased
        state.LastBlend = Eased

        if Eased == 0 then
            state.Flow, state.Wave, state.Sweep, state.Counter, state.Sway, state.Breath = 0, 0, 0, 0, 0, 0
        end
    end)

    local originalSize = UDim2.new(Size1, 0, Size2, 0)
    local holding = false
    local holdStart = 0
    local hideAt = 0
    local hovered = false
    local isCircle = CircleMode or false

    local function applyVisual(circle)
        local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
        local radius = circle and UDim.new(1, 0) or UDim.new(0, ButtonStyle.Corner)

        for _, corner in ipairs(corners) do
            corner.CornerRadius = radius
        end

        if circle then
            button.TextWrapped = true
            button.TextScaled = true
            button.TextSize = math.max(math.floor(s * 0.45), 8)
            toggle.Text = "▢"
        else
            button.TextWrapped = false
            button.TextScaled = false
            button.TextSize = 20
            toggle.Text = "○"
        end
    end

    local function applyShape(circle)
        frame:SetAttribute("IsCircle", circle)

        if circle then
            local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
            frame.Size = UDim2.new(0, s, 0, s)
        else
            frame.Size = originalSize
        end

        applyVisual(circle)
    end

    FBM:AddButton(ButtonName, frame, false, isCircle)
    ApplyTheme()
    state.ThemeName = Fluent.Theme
    state.Noise = ButtonStyle.Noise
    applyShape(isCircle)

    frame:GetAttributeChangedSignal("IsCircle"):Connect(function()
        applyVisual(frame:GetAttribute("IsCircle") == true)
    end)

    Glide(scale, 0.45, { Scale = 1 })

    task.spawn(function()
        while frame.Parent do
            task.wait(0.25)
            if toggle.Visible and tick() - hideAt >= 10 then
                toggle.Visible = false
            end
        end
    end)

    button.MouseEnter:Connect(function()
        hovered = true
        Glide(hover, 0.2, { BackgroundTransparency = 0.9 })
        Glide(scale, 0.2, { Scale = 1.04 })
    end)

    button.MouseLeave:Connect(function()
        hovered = false
        Glide(hover, 0.25, { BackgroundTransparency = 1 })
        Glide(scale, 0.25, { Scale = 1 })
    end)

    button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            holding = true
            holdStart = tick()
            Glide(hover, 0.1, { BackgroundTransparency = 0.82 })
        end
    end)

    button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            Glide(hover, 0.2, { BackgroundTransparency = hovered and 0.9 or 1 })

            if holding then
                holding = false
                if tick() - holdStart >= 0.6 then
                    toggle.Visible = true
                    hideAt = tick()
                end
            end
        end
    end)

    toggle.MouseButton1Click:Connect(function()
        hideAt = tick()
        applyShape(not frame:GetAttribute("IsCircle"))
    end)

    button.Activated:Connect(function()
        if ScriptLogic and not frame:GetAttribute("Dragged") then
            ScriptLogic(button)
        end
    end)

    MakeDraggable(button, frame, false)

    return button
end

function DFunctions.UpdateButton(Name, Size1, Size2)
    local gui = LocalPlayer.PlayerGui:FindFirstChild(Name)
    local frame = gui and gui:FindFirstChild(Name)
    if not frame then
        return
    end

    frame.Size = UDim2.new(Size1, 0, Size2, 0)
    if frame:GetAttribute("IsCircle") then
        local s = math.min(frame.AbsoluteSize.X, frame.AbsoluteSize.Y)
        frame.Size = UDim2.new(0, s, 0, s)
    end
end

function DFunctions.DestroyButton(Name)
    local gui = LocalPlayer.PlayerGui:FindFirstChild(Name)
    if gui then
        gui:Destroy()
    end
    FBM.Buttons[Name] = nil
end

do
	local Welcome = Tabs.Main:AddSection("Welcome")

	Welcome:AddParagraph({
		Title = "Fluent-Modded",
		Icon = "sparkles",
		Content = "Dialogs, notifications, paragraphs, buttons, toggles, sliders, inputs, keybinds, dropdowns, segments, color pickers and groups.",
	})

	Welcome:AddParagraph({
		Title = "Holderless Paragraph",
		Content = "A paragraph without the holder background and border.",
		Holderless = true,
	})

	Welcome:AddParagraph({ Title = "Info", Variant = "Info", Description = "A callout with the Info variant." })
	Welcome:AddParagraph({ Title = "Success", Variant = "Success", Description = "Saved without errors." })
	Welcome:AddParagraph({ Title = "Warning", Variant = "Warning", Description = "This action can be slow." })
	Welcome:AddParagraph({ Title = "Danger", Variant = "Danger", Description = "This action cannot be undone." })

	Welcome:AddSpace({ Height = 8 })

	Welcome:AddButton({
		Title = "Notification",
		Icon = "bell",
		Description = "Shows a notification",
		Callback = function()
			Fluent:Notify({
				Title = "Notification",
				Content = "Button pressed",
				SubContent = "Rendered with the active theme",
				Duration = 5,
			})
		end,
	})

	Welcome:AddButton({
		Title = "Maximize",
		Icon = "maximize",
		Description = "Maximizes the window and restores it after two seconds",
		Callback = function()
			Window.Maximize(true)
			task.delay(2, function()
				Window.Maximize(false)
			end)
		end,
	})

	local RichSection = Tabs.Main:AddSection("Rich Text")

	RichSection:AddParagraph({
		Title = "<gradient:#ff5f6d:#ffc371><bold>MiniMessage</bold> Title</gradient>",
		Content = "<red>red</red> <green>green</green> <#5599ff>hex</#5599ff> <color:#ff9f43>color tag</color>, <bold>bold</bold>, <italic>italic</italic>, <underline>underline</underline> and <strikethrough>strikethrough</strikethrough>.",
		Holderless = true,
	})

	RichSection:AddParagraph({
		Title = "<bold><color:#7bed9f>Description</color></bold> <gray>with nested tags</gray>",
		Description = "<gradient:#00c6ff:#0072ff>Gradient text</gradient><br><italic><underline>Nested</underline> <bold>styles</bold></italic> on a second line, plus <yellow>named colors</yellow>.",
		Holderless = true,
	})

	RichSection:AddParagraph({
		Title = "[b][color=#ff6b6b]BBCode[/color][/b] Title",
		Content = "[color=#4dabf7]blue[/color], [i]italic[/i], [u]underline[/u], [s]strike[/s] and [gradient=#f093fb,#f5576c]gradient[/gradient].",
		Holderless = true,
	})

	RichSection:AddParagraph({
		Title = "<font color=\"#feca57\"><b>Roblox</b></font> native tags",
		Content = "Native <b>bold</b>, <i>italic</i>, <u>underline</u> and <font color=\"#ff7675\">font color</font> still work as before.",
		Holderless = true,
	})

	local RichParagraph = RichSection:AddParagraph({
		Title = "<gradient:#a18cd1:#fbc2eb>Live</gradient> <bold>SetTitle</bold> / <bold>SetDesc</bold>",
		Description = "Updated at runtime with <green>SetTitle</green> and <green>SetDesc</green>.",
		Holderless = true,
	})

	RichSection:AddButton({
		Title = "Update Rich Paragraph",
		Description = "Calls <bold>SetTitle</bold> and <bold>SetDesc</bold> with <gradient:#f6d365:#fda085>MiniMessage</gradient>",
		Icon = "refresh-cw",
		Callback = function()
			RichParagraph:SetTitle("<gradient:#84fab0:#8fd3f4>Updated</gradient> <bold>" .. os.date("%X") .. "</bold>")
			RichParagraph:SetDesc("<italic>Changed at</italic> <yellow>" .. os.date("%X") .. "</yellow> with <red>rich</red> <green>text</green>.")
		end,
	})

	local Buttons = Tabs.Main:AddSection("Buttons")

	Buttons:AddButton({
		Title = "Row",
		Description = "The whole row is clickable",
		Icon = "mouse-pointer-click",
		Variant = "Row",
		Callback = function()
			Report("Row", "clicked")
		end,
	})

	for _, Variant in ipairs({ "Primary", "Accent", "Tonal", "Outline", "Ghost", "Danger" }) do
		Buttons:AddButton({
			Title = Variant,
			Description = "Button with the " .. Variant .. " variant",
			Icon = "mouse-pointer-click",
			Variant = Variant,
			ButtonText = "Run",
			ButtonIcon = "play",
			Callback = function()
				Report(Variant, "clicked")
			end,
		})
	end

	for _, Variant in ipairs({ "Icon", "IconTonal", "IconDanger" }) do
		Buttons:AddButton({
			Title = Variant,
			Description = "Button with the " .. Variant .. " variant",
			Variant = Variant,
			ButtonIcon = "settings",
			Callback = function()
				Report(Variant, "clicked")
			end,
		})
	end

	for _, Variant in ipairs({ "Wide", "WideTonal", "WideOutline", "WideAccent", "WideDanger" }) do
		Buttons:AddButton({
			Title = Variant,
			Variant = Variant,
			ButtonIcon = "play",
			Callback = function()
				Report(Variant, "clicked")
			end,
		})
	end

	local Dialogs = Tabs.Main:AddSection("Dialogs")

	Dialogs:AddButton({
		Title = "Reset Dialog",
		Description = "Destructive action with a danger tone",
		Callback = function()
			Window:Dialog({
				Title = "Reset elements?",
				Content = "The toggle and sliders below will return to their default values.",
				Icon = "rotate-ccw",
				Tone = "Danger",
				Dismissible = true,
				Buttons = {
					{ Title = "Keep Values", Style = "Ghost", Align = "left" },
					{
						Title = "Reset Values",
						Style = "Danger",
						Callback = function()
							Options.MyToggle:SetValue(false)
							Options.MySlider:SetValue(50)
						end,
					},
				},
			})
		end,
	})

	Dialogs:AddButton({
		Title = "Quick Save Dialog",
		Description = "Confirms before saving a quick config",
		Callback = function()
			Window:Dialog({
				Title = "Save a quick config?",
				Content = "Your current settings are stored as QuickSave. An existing config with that name is replaced.",
				Icon = "save",
				Tone = "Success",
				Dismissible = true,
				Buttons = {
					{ Title = "Cancel", Style = "Ghost", Align = "left" },
					{
						Title = "Save Config",
						Style = "Success",
						Callback = function()
							local Success, Error = SaveManager:Save("QuickSave")

							if Success then
								Options.SaveManager_ConfigList:SetValues(SaveManager:RefreshConfigList())
							end

							Fluent:Notify({
								Title = "Configs",
								Content = Success and "Saved QuickSave" or ("Save failed: " .. tostring(Error)),
								Duration = 5,
							})
						end,
					},
				},
			})
		end,
	})

	local PopupButton = Dialogs:AddButton({
		Title = "Popup",
		Description = "Floating card that does not block the window",
		Callback = function()
			Window:Popup({
				Title = "Quick tip",
				Content = "Click anywhere outside to dismiss this popup.",
				Icon = "lightbulb",
				Placement = "TopRight",
				Duration = 8,
				Buttons = {
					{ Title = "Got it", Style = "Primary" },
				},
			})
		end,
	})

	Dialogs:AddButton({
		Title = "Anchored Popup",
		Description = "Opens right below the Popup button",
		Callback = function()
			Window:Popup({
				Title = "Anchored",
				Content = "This popup is positioned relative to the button above.",
				Target = PopupButton.Frame,
				Width = 280,
				Tone = "Success",
				Icon = "check",
			})
		end,
	})

	local ButtonStyle = Dialogs:AddDropdown("DialogButtonStyle", {
		Title = "Button Style",
		Description = "Pick a dialog button style to preview",
		Values = {
			"Primary",
			"Secondary",
			"Tonal",
			"Outline",
			"Ghost",
			"Danger",
			"SoftDanger",
			"Success",
			"SoftSuccess",
			"Warning",
			"SoftWarning",
		},
		Multi = false,
		Default = 1,
	})

	Dialogs:AddButton({
		Title = "Preview Button Style",
		Description = "Opens a dialog using the selected style",
		Callback = function()
			local Style = ButtonStyle.Value
			local Tone = nil

			for _, Name in ipairs({ "Danger", "Success", "Warning" }) do
				if string.find(Style, Name) then
					Tone = Name
				end
			end

			Window:Dialog({
				Title = Style .. " button",
				Content = "This is how the " .. Style .. " style looks with the active theme.",
				Icon = "mouse-pointer-click",
				Tone = Tone,
				Dismissible = true,
				Buttons = {
					{ Title = "Close", Style = "Ghost", Align = "left" },
					{ Title = Style, Style = Style },
				},
			})
		end,
	})

	local Toggles = Tabs.Main:AddSection("Toggle")

	local Toggle = Toggles:AddToggle("MyToggle", {
		Title = "Toggle",
		Icon = "toggle-right",
		Description = "Enable or disable something",
		Default = false,
	})

	Toggle:OnChanged(function()
		Report("Toggle", Toggle.Value)
	end)

	for _, Variant in ipairs({ "Switch", "Simplefield", "Radio", "Check", "Box", "Pill" }) do
		Toggles:AddToggle(Variant .. "Toggle", {
			Title = Variant .. " Toggle",
			Variant = Variant,
			Default = Variant == "Pill" or Variant == "Check",
		})
	end

	local Sliders = Tabs.Main:AddSection("Slider")

	local Slider = Sliders:AddSlider("MySlider", {
		Title = "Slider",
		Icon = "sliders-horizontal",
		Description = "Drag sideways or tap the tooltip",
		Default = 50,
		Min = 0,
		Max = 100,
		Rounding = 0,
		Callback = function(Value)
			Report("Slider", Value)
		end,
	})

	Slider:OnChanged(function(Value)
		Report("Slider changed", Value)
	end)

	for _, Variant in ipairs({
		"Pill",
		"Bubble",
		"Compact",
		"Input",
		"Labeled",
		"Inline",
		"Stat",
		"Gradient",
		"Accent",
		"Alpha",
	}) do
		Sliders:AddSlider(Variant .. "Slider", {
			Title = Variant .. " Slider",
			Description = "Click the value to type it",
			Variant = Variant,
			Label = "Opacity",
			Default = 40,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Suffix = "%",
		})
	end

	local WideSection = Tabs.Main:AddSection("Wide")

	for _, Variant in ipairs({
		"Default",
		"Pill",
		"Bubble",
		"Compact",
		"Input",
		"Labeled",
		"Inline",
		"Accent",
		"Alpha",
	}) do
		WideSection:AddSlider("Wide" .. Variant .. "Slider", {
			Title = Variant .. " Wide Slider",
			Description = "Slider with the Wide parameter",
			Variant = Variant,
			Wide = true,
			Label = "Opacity",
			Default = 40,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Suffix = "%",
		})
	end

	local Dropdowns = Tabs.Main:AddSection("Dropdown")

	Dropdowns:AddDropdown("MyDropdown", {
		Title = "Dropdown",
		Icon = "list",
		Description = "Pick a value",
		Values = { "Option 1", "Option 2", "Option 3" },
		Multi = false,
		Default = 1,
		Callback = function(Value)
			Report("Dropdown", Value)
		end,
	})

	for _, Variant in ipairs({ "Compact", "Pill" }) do
		Dropdowns:AddDropdown(Variant .. "Dropdown", {
			Title = Variant .. " Dropdown",
			Variant = Variant,
			Values = { "Alpha", "Beta", "Gamma" },
			Default = 1,
		})
	end

	Dropdowns:AddDropdown("SearchDropdown", {
		Title = "Searchable Dropdown",
		Icon = "search",
		Description = "Type to filter values",
		Values = { "Apple", "Apricot", "Banana", "Blueberry", "Cherry", "Grape", "Lemon", "Mango", "Orange", "Peach", "Pear", "Strawberry" },
		Search = true,
		Multi = false,
		Default = 1,
		Callback = function(Value)
			Report("Searchable", Value)
		end,
	})

	local MultiDropdown = Dropdowns:AddDropdown("MyMultiDropdown", {
		Title = "Multi Dropdown",
		Description = "Pick several values",
		Values = { "Alpha", "Beta", "Gamma", "Delta" },
		Multi = true,
		Default = { "Alpha" },
	})

	MultiDropdown:OnChanged(function(Value)
		local Selected = {}

		for Name, State in next, Value do
			if State == true then
				table.insert(Selected, Name)
			end
		end

		Report("Multi", table.concat(Selected, ", "))
	end)

	local Inputs = Tabs.Main:AddSection("Input")

	for _, Entry in ipairs({
		{ Variant = "Default", Placeholder = "Enter text" },
		{
			Variant = "Field",
			Placeholder = "Nickname",
			Validate = function(Value)
				return Value == "" or #Value >= 3 or "Use at least 3 characters"
			end,
		},
		{ Variant = "Search", Placeholder = "Search" },
		{ Variant = "Underline", Placeholder = "Type here" },
		{ Variant = "Rename", Default = "My Preset" },
		{ Variant = "Password", Placeholder = "Password" },
		{ Variant = "Combo", Prefix = "version-", Placeholder = "a1b2c3" },
		{
			Variant = "Action",
			Placeholder = "Job ID",
			Action = function(Value)
				Report("Join", Value)
			end,
		},
		{ Variant = "Copy", Default = "FLUENT-MODDED-KEY" },
		{ Variant = "Number", Default = "16" },
	}) do
		Inputs:AddInput(Entry.Variant .. "Input", {
			Title = Entry.Variant .. " Input",
			Variant = Entry.Variant,
			Placeholder = Entry.Placeholder,
			Default = Entry.Default,
			Prefix = Entry.Prefix,
			Validate = Entry.Validate,
			Action = Entry.Action,
			Callback = function(Value)
				Report(Entry.Variant, Value)
			end,
		})
	end

	local Keybinds = Tabs.Main:AddSection("Keybind")

	for _, Entry in ipairs({
		{ Variant = "Default", Key = "E" },
		{ Variant = "Reset", Key = "LeftControl+Q", Combo = true },
		{ Variant = "Keys", Key = "LeftControl+LeftShift+F", Combo = true },
		{ Variant = "Kbd", Key = "LeftAlt+G", Combo = true },
		{ Variant = "Soft", Key = "H" },
		{ Variant = "Text", Key = "LeftControl+J", Combo = true },
	}) do
		Keybinds:AddKeybind(Entry.Variant .. "Keybind", {
			Title = Entry.Variant .. " Keybind",
			Description = Entry.Combo and "Supports key combos" or "Click to rebind",
			Variant = Entry.Variant,
			Combo = Entry.Combo,
			Mode = "Toggle",
			Default = Entry.Key,
			Callback = function(State)
				Report(Entry.Variant, State)
			end,
			ChangedCallback = function(Key)
				Report(Entry.Variant, "bound to " .. tostring(Key))
			end,
		})
	end

	local Segments = Tabs.Main:AddSection("Segment")

	for _, Variant in ipairs({ "Default", "Compact", "Full", "Underline" }) do
		Segments:AddSegment(Variant .. "Segment", {
			Title = Variant .. " Segment",
			Variant = Variant,
			Values = { "Low", "Medium", "High" },
			Default = "Medium",
			Callback = function(Value)
				Report(Variant, Value)
			end,
		})
	end

	local Pickers = Tabs.Main:AddSection("Color Picker")

	local PickerVariants = { "Map", "Chromium", "Disc", "Ring", "Spectrum", "Sliders", "Swatches" }
	local PickerIds = {}
	local PickerColors = {
		Color3.fromRGB(220, 30, 60),
		Color3.fromRGB(255, 149, 0),
		Color3.fromRGB(255, 204, 0),
		Color3.fromRGB(52, 199, 89),
		Color3.fromRGB(0, 122, 255),
		Color3.fromRGB(88, 86, 214),
		Color3.fromRGB(175, 82, 222),
	}

	for Index, Variant in ipairs(PickerVariants) do
		local Id = "Colorpicker" .. Variant

		PickerIds[Index] = Id

		Pickers:AddColorpicker(Id, {
			Title = Variant .. " Colorpicker",
			Description = "Uses the " .. Variant .. " variant",
			Icon = "pipette",
			Default = PickerColors[Index],
			Transparency = 0,
			Variant = Variant,
			Callback = function(Value)
				Report("Color " .. Variant, Value)
			end,
		})
	end

	Pickers:AddColorpicker("ColorpickerPreset", {
		Title = "Preset Colorpicker",
		Description = "Preset replaces the default colors of the bottom row",
		Icon = "palette",
		Default = Color3.fromRGB(255, 99, 71),
		Variant = "Chromium",
		Preset = {
			Color3.fromRGB(255, 99, 71),
			Color3.fromRGB(255, 165, 0),
			Color3.fromRGB(255, 215, 0),
			"#2ecc71",
			"#1abc9c",
			"#3498db",
			"#9b59b6",
			"#e84393",
		},
		Callback = function(Value)
			Report("Color Preset", Value)
		end,
	})

	table.insert(PickerIds, "ColorpickerPreset")

	local PillSwatch = false
	local PopupMode = false
	local SwatchButton
	local ModeButton

	SwatchButton = Pickers:AddButton({
		Title = "Swatch Design",
		Description = "Current: Square",
		Callback = function()
			PillSwatch = not PillSwatch

			for _, Id in ipairs(PickerIds) do
				Options[Id]:SetSwatch(PillSwatch and "Pill" or "Square")
			end

			SwatchButton:SetDesc("Current: " .. (PillSwatch and "Pill" or "Square"))
		end,
	})

	ModeButton = Pickers:AddButton({
		Title = "Picker UI",
		Description = "Current: Dialog",
		Callback = function()
			PopupMode = not PopupMode

			for _, Id in ipairs(PickerIds) do
				Options[Id]:SetUsePopup(PopupMode)
			end

			ModeButton:SetDesc("Current: " .. (PopupMode and "Popup" or "Dialog"))
		end,
	})

	local Floating = Tabs.Main:AddSection("Floating Buttons")

	local FloatingNames = { "ExampleNotify", "ExampleToggle", "ExampleReset" }

	local function PlaceButton(Button, X, Y)
		Button.Parent.Position = UDim2.fromScale(X, Y)
	end

	local function CreateExampleButtons()
		local Notify = DFunctions.CreateButton("ExampleNotify", "Notify", 0.12, 0.07, function()
			Fluent:Notify({
				Title = "Floating Button",
				Content = "Notify button pressed",
				SubContent = "Hold a button to move it, hold again to lock it",
				Duration = 4,
			})
		end, false)

		local Toggle = DFunctions.CreateButton("ExampleToggle", "Toggle", 0.12, 0.07, function()
			Options.MyToggle:SetValue(not Options.MyToggle.Value)
		end, false)

		local Reset = DFunctions.CreateButton("ExampleReset", "Reset", 0.08, 0.08, function()
			Options.MySlider:SetValue(50)
		end, true)

		PlaceButton(Notify, 0.04, 0.3)
		PlaceButton(Toggle, 0.04, 0.4)
		PlaceButton(Reset, 0.05, 0.5)
	end

	local function DestroyExampleButtons()
		for _, Name in ipairs(FloatingNames) do
			DFunctions.DestroyButton(Name)
		end
	end

	Floating:AddToggle("FloatingButtonsToggle", {
		Title = "Example Floating Buttons",
		Icon = "mouse-pointer-click",
		Description = "Shows three buttons that FBM can save",
		Variant = "Pill",
		Default = true,
		Callback = function(Value)
			DestroyExampleButtons()

			if Value then
				CreateExampleButtons()
			end
		end,
	})

	Floating:AddSlider("FloatingButtonWidth", {
		Title = "Notify Button Width",
		Icon = "move-diagonal",
		Description = "Resizes the Notify floating button",
		Variant = "Pill",
		Default = 12,
		Min = 6,
		Max = 30,
		Rounding = 0,
		Suffix = "%",
		Callback = function(Value)
			DFunctions.UpdateButton("ExampleNotify", tonumber(Value) / 100, 0.07)
		end,
	})

	Floating:AddSlider("FloatingButtonNoise", {
		Title = "Button Noise",
		Icon = "layers",
		Description = "Acrylic grain strength on the floating buttons",
		Variant = "Pill",
		Default = 100,
		Min = 0,
		Max = 100,
		Rounding = 0,
		Suffix = "%",
		Callback = function(Value)
			ButtonStyle.Noise = tonumber(Value) / 100
		end,
	})

	Floating:AddParagraph({
		Title = "How it works",
		Variant = "Info",
		Description = "Buttons follow the <bold>Transparency</bold>, <bold>Animated Theme</bold> and theme colors of the Interface Manager. With Animated off they fall back to the static acrylic gradient. Drag to move, hold <bold>0.6s</bold> to reveal the shape switch, hold <bold>1s</bold> to lock. Save the result in Floating Buttons Config.",
	})

	local Tooltips = Tabs.Main:AddSection("Tooltip")

	Tooltips:AddButton({
		Title = "Hold Button",
		Description = "Press and hold this row",
		Icon = "hand",
		Tooltip = "Tooltip shown after holding the row",
		Callback = function()
			Report("Tooltip Button", "clicked")
		end,
	})

	Tooltips:AddToggle("TooltipToggle", {
		Title = "Hold Toggle",
		Icon = "toggle-right",
		Variant = "Pill",
		Tooltip = "Works on every element with a Title",
		Default = false,
	})

	Tooltips:AddSlider("TooltipSlider", {
		Title = "Hold And Drag Slider",
		Icon = "sliders-horizontal",
		Description = "The tooltip stays visible while you drag",
		Variant = "Pill",
		Tooltip = "Hold, then slide to change the value",
		Default = 50,
		Min = 0,
		Max = 100,
		Rounding = 0,
	})

	Tooltips:AddDropdown("TooltipDropdown", {
		Title = "Custom Delay Dropdown",
		Icon = "list",
		Description = "Tooltip appears after one second",
		Values = { "Alpha", "Beta", "Gamma" },
		Default = 1,
		Tooltip = {
			Text = "<bold>Delay</bold> set with <yellow>Tooltip.Delay</yellow> and rich text support",
			Delay = 1,
		},
	})

	Tooltips:AddInput("TooltipInput", {
		Title = "Hold Input",
		Icon = "type",
		Placeholder = "Enter text",
		Tooltip = "Inputs show tooltips too",
	})

	local Marquees = Tabs.Main:AddSection("Marquee")

	Marquees:AddToggle("MarqueeEnabled", {
		Title = "Marquee",
		Icon = "text-cursor-input",
		Description = "Global switch for every long title",
		Variant = "Pill",
		Default = true,
		Callback = function(Value)
			Fluent:SetMarquee(Value)
		end,
	})

	Marquees:AddToggle("MarqueeLongToggle", {
		Title = "This very long toggle title scrolls automatically so every word stays readable inside the row",
		Variant = "Pill",
		Default = false,
	})

	Marquees:AddButton({
		Title = "This very long button title scrolls automatically while the row keeps its size untouched",
		Variant = "Row",
		Callback = function()
			Report("Marquee Button", "clicked")
		end,
	})

	Marquees:AddToggle("MarqueeDisabledToggle", {
		Title = "This very long toggle title has Marquee set to false so it is truncated instead of scrolling",
		Variant = "Pill",
		Marquee = false,
		Default = false,
	})

	local Dividers = Tabs.Main:AddSection("Divider")

	Dividers:AddDivider({ Text = "Left", TextPosition = "Left" })
	Dividers:AddDivider({ Text = "Center", TextPosition = "Center" })
	Dividers:AddDivider({ Text = "Right", TextPosition = "Right", TextOffset = 24, Thickness = 2 })
	Dividers:AddDivider({ Text = "Custom", TextPosition = "Left", TextOffset = 40, Color = Color3.fromRGB(255, 120, 80), TextColor = Color3.fromRGB(255, 120, 80) })
	Dividers:AddDivider({})

	local Visibility = Tabs.Main:AddSection("Visibility")

	local Target = Visibility:AddParagraph({
		Title = "Target",
		Description = "This element can be hidden and shown again.",
	})

	Visibility:AddToggle("TargetVisible", {
		Title = "Show Target",
		Default = true,
		Callback = function(Value)
			Target:SetVisibility(Value)
		end,
	})

	local Viewports = Tabs.Main:AddSection("Viewport")

	local Viewer = Viewports:AddViewport("CharacterViewport", {
		Title = "Character Preview",
		Description = "Drag to orbit, right click or Shift + drag to pan, scroll or pinch to zoom, double click to reset",
		Height = 220,
		Camera = {
			FieldOfView = 45,
			Smoothing = 14,
		},
		Controls = {
			Inertia = true,
			DoubleClick = true,
			LockScroll = true,
		},
		Light = {
			Ambient = Color3.fromRGB(200, 200, 200),
			Color = Color3.fromRGB(140, 140, 140),
		},
		AutoRotate = {
			Speed = 0,
			Delay = 2,
		},
	})

	local TestAnimation, TestSpeed = 75202452138001, 1.524
	local Walk = 507777826

	local function PlayTest(Model)
		Viewer:StopAnimations(Model)

		local Track = Viewer:PlayAnimation(Model, TestAnimation, { Looped = true })

		Track:AdjustSpeed(TestSpeed)

		return Track
	end

	local Mirroring = true
	local Mirrored = {}
	local Failed = setmetatable({}, { __mode = "k" })
	local Built = false
	local Rebuilding = false
	local Pending = false
	local Debounce = 0

	local function ClearMirror()
		for _, Clone in pairs(Mirrored) do
			pcall(Clone.Stop, Clone, 0.1)
		end

		table.clear(Mirrored)
		table.clear(Failed)
	end

	local function Rebuild()
		if Rebuilding then
			Pending = true

			return
		end

		Rebuilding = true

		repeat
			Pending = false

			ClearMirror()
			Viewer:Clear()

			local Success = pcall(function()
				return Viewer:Add(LocalPlayer.Character or LocalPlayer.UserId, Built and { Focus = false } or nil)
			end)

			Built = Built or Success
		until not Pending

		Rebuilding = false
	end

	local function Schedule()
		Debounce += 1

		local Current = Debounce

		task.delay(0.5, function()
			if Current == Debounce and Mirroring then
				Rebuild()
			end
		end)
	end

	local Appearance = { "Accessory", "Shirt", "Pants", "ShirtGraphic", "BodyColors", "CharacterMesh", "Tool" }

	local function IsAppearance(Object)
		for _, Class in ipairs(Appearance) do
			if Object:IsA(Class) then
				return true
			end
		end

		return false
	end

	local function Watch(Character)
		Character.DescendantAdded:Connect(function(Object)
			if IsAppearance(Object) then
				Schedule()
			end
		end)

		Character.DescendantRemoving:Connect(function(Object)
			if IsAppearance(Object) then
				Schedule()
			end
		end)
	end

	LocalPlayer.CharacterAppearanceLoaded:Connect(function(Character)
		Watch(Character)

		if Mirroring then
			task.spawn(Rebuild)
		end
	end)

	task.spawn(function()
		if LocalPlayer.Character then
			Watch(LocalPlayer.Character)
		end

		Rebuild()
	end)

	RunService.Heartbeat:Connect(function()
		if not Mirroring or Rebuilding then
			return
		end

		local Model = Viewer:GetModels()[1]
		local Character = LocalPlayer.Character
		local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
		local Animator = Humanoid and Humanoid:FindFirstChildOfClass("Animator")

		if not Model or not Animator then
			return
		end

		local Live = {}

		for _, Track in ipairs(Animator:GetPlayingAnimationTracks()) do
			Live[Track] = true

			local Clone = Mirrored[Track]

			if Clone then
				if Clone.Speed ~= Track.Speed then
					Clone:AdjustSpeed(Track.Speed)
				end

				if math.abs(Clone.WeightTarget - Track.WeightTarget) > 0.01 then
					Clone:AdjustWeight(Track.WeightTarget, 0.1)
				end

				local Gap = math.abs(Clone.TimePosition - Track.TimePosition)

				if Gap > 0.2 and Gap < Track.Length - 0.2 then
					Clone.TimePosition = Track.TimePosition
				end
			elseif not Failed[Track] then
				local Id = Track.Animation and Track.Animation.AnimationId

				if Id and Id ~= "" then
					local Success, Result = pcall(function()
						return Viewer:PlayAnimation(Model, Id, {
							Looped = Track.Looped,
							Priority = Track.Priority,
							Speed = Track.Speed,
							Weight = Track.WeightTarget,
							Time = Track.TimePosition,
							FadeTime = 0.1,
						})
					end)

					if Success then
						Mirrored[Track] = Result
					else
						Failed[Track] = true
					end
				else
					Failed[Track] = true
				end
			end
		end

		for Track, Clone in pairs(Mirrored) do
			if not Live[Track] then
				Viewer:StopAnimation(Model, Clone, 0.1)
				Mirrored[Track] = nil
			end
		end
	end)

	local function Manual()
		if Options.ViewerMirror and Options.ViewerMirror.Value then
			Options.ViewerMirror:SetValue(false)
		end
	end

	Viewports:AddToggle("ViewerMirror", {
		Title = "Mirror Player",
		Icon = "user",
		Description = "The preview copies your animations, outfit, tools and respawns",
		Variant = "Pill",
		Default = true,
		Callback = function(Value)
			Mirroring = Value

			if Value then
				task.spawn(Rebuild)
			else
				ClearMirror()
				Viewer:StopAnimations()
			end
		end,
	})

	Viewports:AddButton({
		Title = "Play Test Animation",
		Description = "Turns Mirror Player off and plays " .. TestAnimation .. " with AdjustSpeed(" .. TestSpeed .. ")",
		Callback = function()
			Manual()

			local Model = Viewer:GetModels()[1]

			if Model then
				PlayTest(Model)
			end
		end,
	})

	Viewports:AddButton({
		Title = "Stop Animation",
		Description = "Turns Mirror Player off and stops every animation",
		Callback = function()
			Manual()

			local Model = Viewer:GetModels()[1]

			if Model then
				Viewer:StopAnimations(Model)
			end
		end,
	})

	Viewports:AddButton({
		Title = "Walk Forward",
		Description = "Turns Mirror Player off and plays the walk animation while the character moves",
		Callback = function()
			Manual()

			local Model = Viewer:GetModels()[1]

			if not Model then
				return
			end

			local Pivot = Model:GetPivot()

			Viewer:MoveTo(Model, Pivot.Position + Pivot.LookVector * 6, {
				Speed = 5,
				Walk = Walk,
			}, function()
				PlayTest(Model)
			end)
		end,
	})

	Viewports:AddToggle("ViewerAutoRotate", {
		Title = "Auto Rotate",
		Default = false,
		Callback = function(Value)
			Viewer:SetAutoRotate(Value and 25 or 0, 1.5)
		end,
	})

	Viewports:AddButton({
		Title = "Reset Camera",
		Callback = function()
			Viewer:Reset()
		end,
	})

	Viewer:OnClick(function(Model)
		Report("Viewport", Model and Model.Name or "empty space")
	end)

	local Groups = Tabs.Main:AddSection("Groups")

	local Hidden = Groups:AddChildrenGroup("HideInfoGroup", {
		Title = "Hide Information",
		Description = "Choose what stays private",
		Icon = "eye-off",
		Default = true,
	})

	for _, Name in ipairs({ "Display Name", "Username", "User ID", "Robux" }) do
		Hidden:AddToggle("Hide" .. string.gsub(Name, " ", ""), {
			Title = Name,
			Icon = "user",
			Variant = "Check",
			Default = Name == "Username",
		})
	end

	local Advance = Groups:AddChildrenGroup("AdvancedGroup", {
		Title = "Advanced Settings",
		Description = "A group can hold every element",
		Icon = "settings-2",
		Variant = "Expand",
	})

	Advance:AddSegment("GroupSegment", {
		Title = "Quality",
		Variant = "Compact",
		Values = { "Low", "High" },
	})

	Advance:AddSlider("GroupSlider", {
		Title = "Render Distance",
		Variant = "Pill",
		Default = 250,
		Min = 50,
		Max = 1000,
		Rounding = 0,
	})

	Advance:AddDropdown("GroupDropdown", {
		Title = "Target",
		Values = { "Nearest", "Weakest", "Strongest" },
		Default = 1,
	})

	Advance:AddInput("GroupInput", {
		Title = "Tag",
		Placeholder = "Enter text",
	})

	local Nested = Advance:AddChildrenGroup("NestedGroup", {
		Title = "Nested Group",
	})

	Nested:AddKeybind("NestedKeybind", {
		Title = "Quick Key",
		Variant = "Soft",
		Default = "V",
	})

	Nested:AddButton({
		Title = "Nested Button",
		Callback = function()
			Report("Nested Button", "clicked")
		end,
	})

	local Stacks = Tabs.Main:AddSection("Stacks")

	local Actions = Stacks:AddHStack("ActionsStack", {
		Gap = 6,
	})

	for _, Variant in ipairs({ "Primary", "Tonal", "Danger" }) do
		Actions:AddButton({
			Title = Variant,
			Variant = Variant,
			ButtonText = "Run",
			Callback = function()
				Report("HStack " .. Variant, "clicked")
			end,
		})
	end

	local Columns = Stacks:AddHStack("ColumnsStack", {
		Gap = 8,
		Weights = { 1, 2 },
	})

	local Left = Columns:AddVStack("LeftStack", {
		Gap = 4,
	})

	Left:AddToggle("StackToggleOne", {
		Title = "Option One",
		Variant = "Check",
		Default = true,
	})

	Left:AddToggle("StackToggleTwo", {
		Title = "Option Two",
		Variant = "Check",
	})

	local Right = Columns:AddVStack("RightStack", {
		Gap = 4,
	})

	Right:AddSegment("StackSegment", {
		Title = "Mode",
		Variant = "Compact",
		Values = { "Fast", "Safe" },
	})

	Right:AddInput("StackInput", {
		Title = "Label",
		Placeholder = "Enter text",
	})
end

do
	local OpenGui = Instance.new("ScreenGui")
	OpenGui.Name = "openshit"
	OpenGui.Parent = LocalPlayer.PlayerGui
	OpenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	OpenGui.ResetOnSpawn = false

	local OpenButton = Instance.new("TextButton")
	OpenButton.Name = "mainopen"
	OpenButton.Parent = OpenGui
	OpenButton.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
	OpenButton.BackgroundTransparency = 1
	OpenButton.Position = UDim2.new(0.101969875, 0, 0.110441767, 0)
	OpenButton.Size = UDim2.new(0, 64, 0, 42)
	OpenButton.Text = ""
	OpenButton.Visible = true

	local BackgroundImage = Instance.new("ImageLabel")
	BackgroundImage.Name = "RotatingBackground"
	BackgroundImage.Parent = OpenButton
	BackgroundImage.Size = UDim2.new(2.2 + 0.1, 0, 2.2 + 0.1, 0)
	BackgroundImage.Position = UDim2.new(0.5, 0, 0.5, 0)
	BackgroundImage.AnchorPoint = Vector2.new(0.5, 0.5)
	BackgroundImage.BackgroundTransparency = 1
	BackgroundImage.Image = "rbxassetid://115629468950993"
	BackgroundImage.SizeConstraint = Enum.SizeConstraint.RelativeXX
	BackgroundImage.ZIndex = 0

	local FrontImage = Instance.new("ImageLabel")
	FrontImage.Name = "StaticIcon"
	FrontImage.Parent = OpenButton
	FrontImage.Size = UDim2.new(0.85, 0, 1, 0)
	FrontImage.Position = UDim2.new(0.5, 0, 0.5, 0)
	FrontImage.AnchorPoint = Vector2.new(0.5, 0.5)
	FrontImage.BackgroundTransparency = 1
	FrontImage.Image = "rbxassetid://80277179956565"
	FrontImage.ZIndex = 1
	FrontImage.ScaleType = Enum.ScaleType.Stretch

	local FrontImageCorner = Instance.new("UICorner")
	FrontImageCorner.CornerRadius = UDim.new(1, 0)
	FrontImageCorner.Parent = FrontImage

	local Rotation = 0
	local Speed = 90
	local LastTime = tick()

	task.spawn(function()
		while OpenGui.Parent do
			local Now = tick()
			local Delta = Now - LastTime
			LastTime = Now

			Rotation = (Rotation + Speed * Delta) % 360
			BackgroundImage.Rotation = Rotation

			task.wait()
		end
	end)

	MakeDraggable(OpenButton, OpenButton, false)

	local function PlaySound(SoundId: string)
		local Sound = Instance.new("Sound")
		Sound.SoundId = "rbxassetid://" .. SoundId
		Sound.Parent = SoundService
		Sound:Play()
		Sound.Ended:Connect(function()
			Sound:Destroy()
		end)
	end

	local SoundIds = { "7127123605", "137566474343039", "438666542", "257001341", "257000833", "7127123554", "131607746976396", "97325669841459", "109312518223078" }

	OpenButton.MouseButton1Click:Connect(function()
		PlaySound(SoundIds[math.random(#SoundIds)])
		Window:Minimize()

		local function SmoothSpeed(Target, Duration)
			local Start = Speed
			local Steps = 30

			for Index = 1, Steps do
				Speed = Start + (Target - Start) * (Index / Steps)
				task.wait(Duration / Steps)
			end

			Speed = Target
		end

		SmoothSpeed(360, 0.4)
		task.wait(0.5)
		SmoothSpeed(180, 0.4)
		task.wait(0.3)
		SmoothSpeed(90, 0.4)
	end)

	task.spawn(function()
		repeat
			task.wait(0.5)
		until Fluent.Unloaded

		for Name in pairs(FBM.Buttons) do
			DFunctions.DestroyButton(Name)
		end

		OpenGui:Destroy()
	end)
end

InterfaceManager:SetLibrary(Fluent)
SaveManager:SetLibrary(Fluent)
FloatingButtonManager:SetLibrary(Fluent)

InterfaceManager:SetFolder("FluentModdedExample")
SaveManager:SetFolder("FluentModdedExample")
FloatingButtonManager:SetFolder("FluentModdedExample/FloatingButtons")

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "DialogButtonStyle", "FloatingButtonsToggle", "FloatingButtonWidth", "FloatingButtonNoise", "TargetVisible", "ViewerAutoRotate", "ViewerMirror", "MarqueeEnabled" })

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)
FloatingButtonManager:BuildConfigSection(Tabs.Settings)

Window:SelectTab(1)

Fluent:Notify({
	Title = "Interface",
	Content = "Example loaded",
	SubContent = "Everything initialized successfully",
	Duration = 5,
})

SaveManager:LoadAutoloadConfig()
FloatingButtonManager:LoadAutoloadConfig()

task.delay(1, function()
	Ready = true
end)
