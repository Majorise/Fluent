--!optimize 2
--!native
--!nolint GlobalUsedAsLocal

--[[
    Write By: StyearX, Majorise, Xavier, Jovarias
    File Name: Fluent-Modded.lua
    Description: Mit Licence Roblox Ui Library 
    Require some executor environment stynax 
    License: MIT License / No License 
]]--

local cloneref = (cloneref or clonereference or function(Instance: any)
	return Instance
end)
local AssetService: AssetService = cloneref(game:GetService("AssetService"))
local ContentProvider: ContentProvider = cloneref(game:GetService("ContentProvider"))
local CoreGui: CoreGui = cloneref(game:GetService("CoreGui"))
local HttpService: HttpService = cloneref(game:GetService("HttpService"))
local Lighting: Lighting = cloneref(game:GetService("Lighting"))
local Players: Players = cloneref(game:GetService("Players"))
local RunService: RunService = cloneref(game:GetService("RunService"))
local TextService: TextService = cloneref(game:GetService("TextService"))
local TweenService: TweenService = cloneref(game:GetService("TweenService"))
local UserInputService: UserInputService = cloneref(game:GetService("UserInputService"))
local Workspace: Workspace = cloneref(game:GetService("Workspace"))

local LocalPlayer: Player = Players.LocalPlayer
local Camera: Camera = Workspace.CurrentCamera
local Mouse: Mouse = LocalPlayer:GetMouse()
local ProtectGui = protectgui or (syn and syn.protect_gui) or function() end
local RenderStepped: RBXScriptSignal = RunService.RenderStepped
local IsStudio: boolean = RunService:IsStudio()
local IsMobile: boolean = not IsStudio
	and table.find({ Enum.Platform.IOS, Enum.Platform.Android }, UserInputService:GetPlatform()) ~= nil
local Heartbeat: RBXScriptSignal = RunService.Heartbeat
local Stepped: RBXScriptSignal = RunService.Stepped

local White, Black, Gray, LightGray, DarkGray = Color3.fromRGB(255, 255, 255), Color3.fromRGB(0, 0, 0), Color3.fromRGB(128, 128, 128), Color3.fromRGB(211, 211, 211), Color3.fromRGB(64, 64, 64)
local Red, Green, Blue = Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 255, 0), Color3.fromRGB(0, 0, 255)
local Yellow, Orange, Purple, Pink = Color3.fromRGB(255, 255, 0), Color3.fromRGB(255, 165, 0), Color3.fromRGB(128, 0, 128), Color3.fromRGB(255, 192, 203)
local Cyan, Brown, Lime, Navy = Color3.fromRGB(0, 255, 255), Color3.fromRGB(139, 69, 19), Color3.fromRGB(0, 255, 0), Color3.fromRGB(0, 0, 128)
local Teal, Maroon, Olive, Silver = Color3.fromRGB(0, 128, 128), Color3.fromRGB(128, 0, 0), Color3.fromRGB(128, 128, 0), Color3.fromRGB(192, 192, 192)
local Gold, Indigo = Color3.fromRGB(255, 215, 0), Color3.fromRGB(75, 0, 130)

local CrimsonBackgrounds = {
	"rbxassetid://132324914333495",
	"rbxassetid://74252111742950",
}

local CrimsonBackground = CrimsonBackgrounds[math.random(1, #CrimsonBackgrounds)]

local Themes = {
	Names = {
		"Dark",
		"Darker",
		"Light",
		"Aqua",
		"Amethyst",
		"Rose",
		"Crimson",
		"Blood Red",
		"Azure",
		"Gold",
		"Greenish",
		"Neon",
		"Midnight",
		"Sunset",
		"Mint",
		"Citron",
		"Mocha",
		"AMOLED",
	},

	Dark = {
		Name = "Dark",
		Accent = Color3.fromRGB(150, 150, 150),
		AcrylicMain = Color3.fromRGB(60, 60, 60),
		AcrylicBorder = Color3.fromRGB(90, 90, 90),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(54, 54, 58)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(42, 42, 46)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 38)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(75, 75, 75),
      TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(120, 120, 120),
		Element = Color3.fromRGB(120, 120, 120),
		ElementBorder = Color3.fromRGB(35, 35, 35),
		InElementBorder = Color3.fromRGB(90, 90, 90),
		ElementTransparency = 0.87,
		ToggleSlider = Color3.fromRGB(120, 120, 120),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(120, 120, 120),
		DropdownFrame = Color3.fromRGB(160, 160, 160),
		DropdownHolder = Color3.fromRGB(45, 45, 45),
		DropdownBorder = Color3.fromRGB(35, 35, 35),
		DropdownOption = Color3.fromRGB(120, 120, 120),
		Keybind = Color3.fromRGB(120, 120, 120),
		Input = Color3.fromRGB(160, 160, 160),
		InputFocused = Color3.fromRGB(10, 10, 10),
		InputIndicator = Color3.fromRGB(150, 150, 150),
		Dialog = Color3.fromRGB(45, 45, 45),
		DialogHolder = Color3.fromRGB(35, 35, 35),
		DialogHolderLine = Color3.fromRGB(30, 30, 30),
		DialogButton = Color3.fromRGB(45, 45, 45),
		DialogButtonBorder = Color3.fromRGB(80, 80, 80),
		DialogBorder = Color3.fromRGB(70, 70, 70),
		DialogInput = Color3.fromRGB(55, 55, 55),
		DialogInputLine = Color3.fromRGB(160, 160, 160),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		SearchHighlight = Color3.fromRGB(255, 208, 96),
		Hover = Color3.fromRGB(120, 120, 120),
		HoverChange = 0.07,
		ShineEnabled = true,
		Shine = {
			Speed = 0.4,
			RotationSpeed = 20,
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(105, 105, 105)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(90, 90, 90),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 60)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 30)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 60, 60)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 120, 120)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 60, 60)),
			}),
		},
	},

	Darker = {
		Name = "Darker",
		Accent = Color3.fromRGB(150, 150, 150),
		AcrylicMain = Color3.fromRGB(14, 14, 14),
		AcrylicBorder = Color3.fromRGB(48, 48, 48),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 26, 26)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(16, 16, 16)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 8)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(50, 50, 50),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(110, 110, 110),
		Element = Color3.fromRGB(110, 110, 110),
		ElementBorder = Color3.fromRGB(28, 28, 28),
		InElementBorder = Color3.fromRGB(60, 60, 60),
		ElementTransparency = 0.9,
		ToggleSlider = Color3.fromRGB(110, 110, 110),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(90, 90, 90),
		DropdownFrame = Color3.fromRGB(140, 140, 140),
		DropdownHolder = Color3.fromRGB(22, 22, 22),
		DropdownBorder = Color3.fromRGB(30, 30, 30),
		DropdownOption = Color3.fromRGB(110, 110, 110),
		Keybind = Color3.fromRGB(110, 110, 110),
		Input = Color3.fromRGB(140, 140, 140),
		InputFocused = Color3.fromRGB(0, 0, 0),
		InputIndicator = Color3.fromRGB(150, 150, 150),
		Dialog = Color3.fromRGB(20, 20, 20),
		DialogHolder = Color3.fromRGB(14, 14, 14),
		DialogHolderLine = Color3.fromRGB(8, 8, 8),
		DialogButton = Color3.fromRGB(28, 28, 28),
		DialogButtonBorder = Color3.fromRGB(55, 55, 55),
		DialogBorder = Color3.fromRGB(45, 45, 45),
		DialogInput = Color3.fromRGB(32, 32, 32),
		DialogInputLine = Color3.fromRGB(150, 150, 150),
		Text = Color3.fromRGB(235, 235, 235),
		SubText = Color3.fromRGB(150, 150, 150),
		SearchHighlight = Color3.fromRGB(255, 200, 90),
		Hover = Color3.fromRGB(110, 110, 110),
		HoverChange = 0.07,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		ShineEnabled = true,
		Shine = {
			Speed = 0.4,
			RotationSpeed = 20,
			Intensity = 0.3,
			Width = 0.2,
			Breathe = 0.12,
			Sway = 14,
			Highlight = Color3.fromRGB(120, 120, 120),
			Depth = Color3.fromRGB(8, 8, 8),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 8, 8)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(48, 48, 48)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 8, 8)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(45, 45, 45),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(70, 70, 70)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 14)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(110, 110, 110)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40)),
			}),
		},
	},

	Light = {
		Name = "Light",
		Accent = Color3.fromRGB(64, 64, 72),
		AcrylicMain = Color3.fromRGB(245, 245, 247),
		AcrylicBorder = Color3.fromRGB(200, 200, 205),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(246, 246, 248)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(232, 232, 236)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.94,
		TitleBarLine = Color3.fromRGB(214, 214, 220),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(90, 90, 98),
		Element = Color3.fromRGB(90, 90, 98),
		ElementBorder = Color3.fromRGB(208, 208, 214),
		InElementBorder = Color3.fromRGB(214, 214, 220),
		ElementTransparency = 0.9,
		ToggleSlider = Color3.fromRGB(70, 70, 78),
		ToggleToggled = Color3.fromRGB(255, 255, 255),
		SliderRail = Color3.fromRGB(200, 200, 206),
		DropdownFrame = Color3.fromRGB(90, 90, 98),
		DropdownHolder = Color3.fromRGB(250, 250, 251),
		DropdownBorder = Color3.fromRGB(208, 208, 214),
		DropdownOption = Color3.fromRGB(64, 64, 72),
		Keybind = Color3.fromRGB(90, 90, 98),
		Input = Color3.fromRGB(90, 90, 98),
		InputFocused = Color3.fromRGB(232, 232, 236),
		InputIndicator = Color3.fromRGB(64, 64, 72),
		Dialog = Color3.fromRGB(252, 252, 253),
		DialogHolder = Color3.fromRGB(238, 238, 241),
		DialogHolderLine = Color3.fromRGB(222, 222, 226),
		DialogButton = Color3.fromRGB(236, 236, 240),
		DialogButtonBorder = Color3.fromRGB(200, 200, 206),
		DialogBorder = Color3.fromRGB(208, 208, 214),
		DialogInput = Color3.fromRGB(255, 255, 255),
		DialogInputLine = Color3.fromRGB(64, 64, 72),
		Text = Color3.fromRGB(24, 24, 28),
		SubText = Color3.fromRGB(100, 100, 108),
		SearchHighlight = Color3.fromRGB(190, 100, 0),
		Hover = Color3.fromRGB(60, 60, 68),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		ShadowTransparency = 0.55,
		TonalBackground = Color3.fromRGB(230, 230, 234),
		TonalText = Color3.fromRGB(50, 50, 58),
		ShineEnabled = true,
		Shine = {
			Speed = 0.4,
			RotationSpeed = 20,
			Intensity = 0.45,
			Width = 0.24,
			Breathe = 0.1,
			Sway = 14,
			Highlight = Color3.fromRGB(255, 255, 255),
			Depth = Color3.fromRGB(218, 218, 224),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(222, 222, 228)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(240, 240, 243)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(240, 240, 243)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 222, 228)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(200, 200, 206),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(222, 222, 228)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(200, 200, 206)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 120, 130)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 206)),
			}),
		},
	},

	Aqua = {
		Name = "Aqua",
		Accent = Color3.fromRGB(72, 200, 200),
		AcrylicMain = Color3.fromRGB(14, 26, 28),
		AcrylicBorder = Color3.fromRGB(44, 110, 112),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 160, 164)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(38, 110, 118)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 72, 80)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(61, 164, 165),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(32, 76, 80),
		Element = Color3.fromRGB(28, 66, 70),
		ElementBorder = Color3.fromRGB(44, 110, 112),
		InElementBorder = Color3.fromRGB(35, 86, 89),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(72, 200, 200),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(44, 110, 112),
		DropdownFrame = Color3.fromRGB(27, 65, 69),
		DropdownHolder = Color3.fromRGB(26, 61, 64),
		DropdownBorder = Color3.fromRGB(44, 110, 112),
		DropdownOption = Color3.fromRGB(72, 200, 200),
		Keybind = Color3.fromRGB(28, 66, 70),
		Input = Color3.fromRGB(24, 56, 60),
		InputFocused = Color3.fromRGB(13, 30, 32),
		InputIndicator = Color3.fromRGB(136, 219, 219),
		Dialog = Color3.fromRGB(26, 61, 65),
		DialogHolder = Color3.fromRGB(21, 50, 52),
		DialogHolderLine = Color3.fromRGB(13, 30, 32),
		DialogButton = Color3.fromRGB(31, 73, 77),
		DialogButtonBorder = Color3.fromRGB(44, 110, 112),
		DialogBorder = Color3.fromRGB(44, 110, 112),
		DialogInput = Color3.fromRGB(34, 79, 84),
		DialogInputLine = Color3.fromRGB(136, 219, 219),
		Text = Color3.fromRGB(238, 248, 248),
		SubText = Color3.fromRGB(160, 190, 192),
		SearchHighlight = Color3.fromRGB(96, 235, 232),
		Hover = Color3.fromRGB(72, 200, 200),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(27, 64, 66),
		TonalText = Color3.fromRGB(136, 219, 219),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(138, 238, 236),
			Depth = Color3.fromRGB(20, 56, 62),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 56, 62)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(52, 130, 134)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(78, 190, 192)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(52, 130, 134)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 56, 62)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(44, 110, 112),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(109, 211, 211)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 46, 49)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 110, 112)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(136, 219, 219)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 110, 112)),
			}),
		},
	},

	Amethyst = {
		Name = "Amethyst",
		Accent = Color3.fromRGB(164, 124, 236),
		AcrylicMain = Color3.fromRGB(20, 14, 30),
		AcrylicBorder = Color3.fromRGB(104, 76, 150),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(112, 78, 176)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(72, 48, 124)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 28, 80)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(140, 105, 202),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(60, 44, 94),
		Element = Color3.fromRGB(52, 38, 82),
		ElementBorder = Color3.fromRGB(104, 76, 150),
		InElementBorder = Color3.fromRGB(75, 55, 113),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(164, 124, 236),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(104, 76, 150),
		DropdownFrame = Color3.fromRGB(51, 37, 80),
		DropdownHolder = Color3.fromRGB(48, 35, 75),
		DropdownBorder = Color3.fromRGB(104, 76, 150),
		DropdownOption = Color3.fromRGB(164, 124, 236),
		Keybind = Color3.fromRGB(52, 38, 82),
		Input = Color3.fromRGB(44, 32, 70),
		InputFocused = Color3.fromRGB(23, 17, 37),
		InputIndicator = Color3.fromRGB(196, 170, 243),
		Dialog = Color3.fromRGB(48, 35, 76),
		DialogHolder = Color3.fromRGB(39, 28, 62),
		DialogHolderLine = Color3.fromRGB(23, 17, 37),
		DialogButton = Color3.fromRGB(57, 42, 90),
		DialogButtonBorder = Color3.fromRGB(104, 76, 150),
		DialogBorder = Color3.fromRGB(104, 76, 150),
		DialogInput = Color3.fromRGB(62, 46, 98),
		DialogInputLine = Color3.fromRGB(196, 170, 243),
		Text = Color3.fromRGB(242, 238, 250),
		SubText = Color3.fromRGB(176, 164, 196),
		SearchHighlight = Color3.fromRGB(200, 150, 255),
		Hover = Color3.fromRGB(164, 124, 236),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(52, 38, 75),
		TonalText = Color3.fromRGB(196, 170, 243),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(198, 160, 255),
			Depth = Color3.fromRGB(34, 22, 60),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 22, 60)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(90, 64, 142)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(136, 98, 210)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(90, 64, 142)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 22, 60)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(104, 76, 150),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(182, 150, 240)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 27, 57)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(104, 76, 150)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(196, 170, 243)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(104, 76, 150)),
			}),
		},
	},

	Rose = {
		Name = "Rose",
		Accent = Color3.fromRGB(255, 128, 168),
		AcrylicMain = Color3.fromRGB(36, 22, 28),
		AcrylicBorder = Color3.fromRGB(140, 76, 100),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 76, 104)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(96, 48, 68)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(56, 30, 42)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(209, 107, 141),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(97, 51, 69),
		Element = Color3.fromRGB(84, 44, 60),
		ElementBorder = Color3.fromRGB(140, 76, 100),
		InElementBorder = Color3.fromRGB(109, 58, 78),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(255, 128, 168),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(140, 76, 100),
		DropdownFrame = Color3.fromRGB(82, 43, 59),
		DropdownHolder = Color3.fromRGB(77, 40, 55),
		DropdownBorder = Color3.fromRGB(140, 76, 100),
		DropdownOption = Color3.fromRGB(255, 128, 168),
		Keybind = Color3.fromRGB(84, 44, 60),
		Input = Color3.fromRGB(71, 37, 51),
		InputFocused = Color3.fromRGB(38, 20, 27),
		InputIndicator = Color3.fromRGB(255, 172, 198),
		Dialog = Color3.fromRGB(78, 41, 56),
		DialogHolder = Color3.fromRGB(63, 33, 45),
		DialogHolderLine = Color3.fromRGB(38, 20, 27),
		DialogButton = Color3.fromRGB(92, 48, 66),
		DialogButtonBorder = Color3.fromRGB(140, 76, 100),
		DialogBorder = Color3.fromRGB(140, 76, 100),
		DialogInput = Color3.fromRGB(101, 53, 72),
		DialogInputLine = Color3.fromRGB(255, 172, 198),
		Text = Color3.fromRGB(252, 240, 244),
		SubText = Color3.fromRGB(200, 160, 176),
		SearchHighlight = Color3.fromRGB(255, 140, 180),
		Hover = Color3.fromRGB(255, 128, 168),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(84, 45, 59),
		TonalText = Color3.fromRGB(255, 172, 198),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(255, 176, 204),
			Depth = Color3.fromRGB(52, 26, 38),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(52, 26, 38)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(131, 67, 92)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(196, 100, 136)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(131, 67, 92)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 26, 38)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(140, 76, 100),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 153, 185)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(59, 31, 42)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 76, 100)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 172, 198)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 76, 100)),
			}),
		},
	},

	Crimson = {
		Name = "Crimson",
		Accent = Color3.fromRGB(244, 70, 98),
		AcrylicMain = Color3.fromRGB(40, 8, 14),
		AcrylicBorder = Color3.fromRGB(130, 22, 44),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(184, 30, 52)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(112, 20, 36)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(58, 12, 22)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(191, 38, 63),
      TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(85, 21, 37),
		Element = Color3.fromRGB(74, 18, 32),
		ElementBorder = Color3.fromRGB(130, 22, 44),
		InElementBorder = Color3.fromRGB(99, 20, 37),
		ElementTransparency = 0.86,
		ToggleSlider = Color3.fromRGB(244, 70, 98),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(130, 22, 44),
		DropdownFrame = Color3.fromRGB(73, 18, 31),
		DropdownHolder = Color3.fromRGB(68, 17, 29),
		DropdownBorder = Color3.fromRGB(130, 22, 44),
		DropdownOption = Color3.fromRGB(244, 70, 98),
		Keybind = Color3.fromRGB(74, 18, 32),
		Input = Color3.fromRGB(63, 15, 27),
		InputFocused = Color3.fromRGB(33, 8, 14),
		InputIndicator = Color3.fromRGB(240, 120, 139),
		Dialog = Color3.fromRGB(69, 17, 30),
		DialogHolder = Color3.fromRGB(56, 14, 24),
		DialogHolderLine = Color3.fromRGB(33, 8, 14),
		DialogButton = Color3.fromRGB(81, 20, 35),
		DialogButtonBorder = Color3.fromRGB(130, 22, 44),
		DialogBorder = Color3.fromRGB(130, 22, 44),
		DialogInput = Color3.fromRGB(89, 22, 38),
		DialogInputLine = Color3.fromRGB(240, 120, 139),
		Text = Color3.fromRGB(255, 214, 222),
		SubText = Color3.fromRGB(214, 120, 134),
		SearchHighlight = Color3.fromRGB(255, 110, 130),
		Hover = Color3.fromRGB(244, 70, 98),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(82, 17, 28),
		TonalText = Color3.fromRGB(240, 120, 139),
		Background = CrimsonBackground,
		Backgrounds = CrimsonBackgrounds,
		BackgroundTransparency = 0.15,
		ShineEnabled = true,
		Shine = {
			Speed = 0.45,
			RotationSpeed = 22,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.16,
			Sway = 16,
			Highlight = Color3.fromRGB(255, 96, 120),
			Depth = Color3.fromRGB(60, 8, 18),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 8, 18)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(119, 19, 37)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(168, 28, 52)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(119, 19, 37)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 8, 18)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(130, 22, 44),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(237, 89, 112)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 13, 22)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 22, 44)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 120, 139)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 22, 44)),
			}),
		},
	},

	["Blood Red"] = {
		Name = "Blood Red",
		Accent = Color3.fromRGB(232, 46, 46),
		AcrylicMain = Color3.fromRGB(30, 0, 0),
		AcrylicBorder = Color3.fromRGB(130, 10, 10),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 14, 14)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(86, 6, 6)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 0, 0)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(176, 16, 16),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(80, 9, 9),
		Element = Color3.fromRGB(70, 8, 8),
		ElementBorder = Color3.fromRGB(130, 10, 10),
		InElementBorder = Color3.fromRGB(97, 9, 9),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(232, 46, 46),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(130, 10, 10),
		DropdownFrame = Color3.fromRGB(69, 8, 8),
		DropdownHolder = Color3.fromRGB(64, 7, 7),
		DropdownBorder = Color3.fromRGB(130, 10, 10),
		DropdownOption = Color3.fromRGB(232, 46, 46),
		Keybind = Color3.fromRGB(70, 8, 8),
		Input = Color3.fromRGB(60, 7, 7),
		InputFocused = Color3.fromRGB(32, 4, 4),
		InputIndicator = Color3.fromRGB(223, 102, 102),
		Dialog = Color3.fromRGB(65, 7, 7),
		DialogHolder = Color3.fromRGB(52, 6, 6),
		DialogHolderLine = Color3.fromRGB(32, 4, 4),
		DialogButton = Color3.fromRGB(77, 9, 9),
		DialogButtonBorder = Color3.fromRGB(130, 10, 10),
		DialogBorder = Color3.fromRGB(130, 10, 10),
		DialogInput = Color3.fromRGB(84, 10, 10),
		DialogInputLine = Color3.fromRGB(223, 102, 102),
		Text = Color3.fromRGB(246, 232, 232),
		SubText = Color3.fromRGB(196, 140, 140),
		SearchHighlight = Color3.fromRGB(255, 96, 96),
		Hover = Color3.fromRGB(232, 46, 46),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(69, 4, 4),
		TonalText = Color3.fromRGB(223, 102, 102),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.16,
			Sway = 16,
			Highlight = Color3.fromRGB(244, 64, 64),
			Depth = Color3.fromRGB(44, 0, 0),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 0, 0)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(102, 9, 9)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 16, 16)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(102, 9, 9)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 0, 0)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(130, 10, 10),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(216, 67, 67)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(49, 6, 6)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(130, 10, 10)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(223, 102, 102)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 10, 10)),
			}),
		},
	},

	Azure = {
		Name = "Azure",
		Accent = Color3.fromRGB(96, 205, 255),
		AcrylicMain = Color3.fromRGB(37, 37, 46),
		AcrylicBorder = Color3.fromRGB(40, 80, 120),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(72, 142, 212)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(46, 90, 146)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 50, 84)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(80, 150, 220),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(40, 70, 100),
		Element = Color3.fromRGB(35, 60, 90),
		ElementBorder = Color3.fromRGB(40, 80, 120),
		InElementBorder = Color3.fromRGB(30, 55, 80),
		ElementTransparency = 0.9,
		ToggleSlider = Color3.fromRGB(96, 205, 255),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(40, 80, 120),
		DropdownFrame = Color3.fromRGB(33, 61, 89),
		DropdownHolder = Color3.fromRGB(32, 55, 87),
		DropdownBorder = Color3.fromRGB(40, 80, 120),
		DropdownOption = Color3.fromRGB(96, 205, 255),
		Keybind = Color3.fromRGB(35, 60, 90),
		Input = Color3.fromRGB(29, 52, 80),
		InputFocused = Color3.fromRGB(15, 30, 50),
		InputIndicator = Color3.fromRGB(140, 220, 255),
		Dialog = Color3.fromRGB(31, 56, 87),
		DialogHolder = Color3.fromRGB(26, 45, 70),
		DialogHolderLine = Color3.fromRGB(15, 30, 50),
		DialogButton = Color3.fromRGB(31, 56, 87),
		DialogButtonBorder = Color3.fromRGB(40, 80, 120),
		DialogBorder = Color3.fromRGB(40, 80, 120),
		DialogInput = Color3.fromRGB(35, 71, 106),
		DialogInputLine = Color3.fromRGB(140, 220, 255),
		Text = Color3.fromRGB(240, 240, 240),
		SubText = Color3.fromRGB(170, 170, 170),
		SearchHighlight = Color3.fromRGB(110, 210, 255),
		Hover = Color3.fromRGB(96, 205, 255),
		HoverChange = 0.05,
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 40, 70)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 220, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 40, 70)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(40, 80, 120),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 220, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 60, 90)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 80, 120)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 220, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 80, 120)),
			}),
		},
	},

	Gold = {
		Name = "Gold",
		Accent = Color3.fromRGB(255, 196, 84),
		AcrylicMain = Color3.fromRGB(28, 22, 12),
		AcrylicBorder = Color3.fromRGB(140, 104, 36),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(150, 114, 44)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(98, 72, 30)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(58, 42, 18)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(209, 159, 65),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(85, 64, 28),
		Element = Color3.fromRGB(74, 56, 24),
		ElementBorder = Color3.fromRGB(140, 104, 36),
		InElementBorder = Color3.fromRGB(104, 78, 29),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(255, 196, 84),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(140, 104, 36),
		DropdownFrame = Color3.fromRGB(73, 55, 24),
		DropdownHolder = Color3.fromRGB(68, 52, 22),
		DropdownBorder = Color3.fromRGB(140, 104, 36),
		DropdownOption = Color3.fromRGB(255, 196, 84),
		Keybind = Color3.fromRGB(74, 56, 24),
		Input = Color3.fromRGB(63, 48, 20),
		InputFocused = Color3.fromRGB(33, 25, 11),
		InputIndicator = Color3.fromRGB(255, 217, 144),
		Dialog = Color3.fromRGB(69, 52, 22),
		DialogHolder = Color3.fromRGB(56, 42, 18),
		DialogHolderLine = Color3.fromRGB(33, 25, 11),
		DialogButton = Color3.fromRGB(81, 62, 26),
		DialogButtonBorder = Color3.fromRGB(140, 104, 36),
		DialogBorder = Color3.fromRGB(140, 104, 36),
		DialogInput = Color3.fromRGB(89, 67, 29),
		DialogInputLine = Color3.fromRGB(255, 217, 144),
		Text = Color3.fromRGB(252, 246, 232),
		SubText = Color3.fromRGB(196, 176, 140),
		SearchHighlight = Color3.fromRGB(255, 204, 80),
		Hover = Color3.fromRGB(255, 196, 84),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(78, 60, 28),
		TonalText = Color3.fromRGB(255, 217, 144),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.42,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(255, 224, 138),
			Depth = Color3.fromRGB(48, 34, 12),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 34, 12)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(128, 97, 36)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(194, 148, 56)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(128, 97, 36)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 34, 12)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(140, 104, 36),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 208, 118)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 39, 17)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(140, 104, 36)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 217, 144)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(140, 104, 36)),
			}),
		},
	},

	Greenish = {
		Name = "Greenish",
		Accent = Color3.fromRGB(74, 208, 128),
		AcrylicMain = Color3.fromRGB(14, 26, 18),
		AcrylicBorder = Color3.fromRGB(44, 112, 72),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(74, 170, 112)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(46, 112, 74)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 66, 46)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(62, 170, 106),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(34, 80, 55),
		Element = Color3.fromRGB(30, 70, 48),
		ElementBorder = Color3.fromRGB(44, 112, 72),
		InElementBorder = Color3.fromRGB(36, 89, 59),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(74, 208, 128),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(44, 112, 72),
		DropdownFrame = Color3.fromRGB(29, 69, 47),
		DropdownHolder = Color3.fromRGB(28, 64, 44),
		DropdownBorder = Color3.fromRGB(44, 112, 72),
		DropdownOption = Color3.fromRGB(74, 208, 128),
		Keybind = Color3.fromRGB(30, 70, 48),
		Input = Color3.fromRGB(26, 60, 41),
		InputFocused = Color3.fromRGB(14, 32, 22),
		InputIndicator = Color3.fromRGB(137, 224, 172),
		Dialog = Color3.fromRGB(28, 65, 45),
		DialogHolder = Color3.fromRGB(22, 52, 36),
		DialogHolderLine = Color3.fromRGB(14, 32, 22),
		DialogButton = Color3.fromRGB(33, 77, 53),
		DialogButtonBorder = Color3.fromRGB(44, 112, 72),
		DialogBorder = Color3.fromRGB(44, 112, 72),
		DialogInput = Color3.fromRGB(36, 84, 58),
		DialogInputLine = Color3.fromRGB(137, 224, 172),
		Text = Color3.fromRGB(238, 250, 242),
		SubText = Color3.fromRGB(160, 196, 174),
		SearchHighlight = Color3.fromRGB(110, 240, 160),
		Hover = Color3.fromRGB(74, 208, 128),
		HoverChange = 0.05,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(27, 66, 42),
		TonalText = Color3.fromRGB(137, 224, 172),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(146, 255, 190),
			Depth = Color3.fromRGB(18, 44, 30),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 44, 30)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(43, 117, 72)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(64, 176, 106)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(43, 117, 72)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 44, 30)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(44, 112, 72),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 217, 153)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(21, 49, 34)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 112, 72)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(137, 224, 172)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 112, 72)),
			}),
		},
	},

	Neon = {
		Name = "Neon",
		Accent = Color3.fromRGB(184, 64, 255),
		AcrylicMain = Color3.fromRGB(6, 0, 16),
		AcrylicBorder = Color3.fromRGB(110, 34, 220),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 14, 86)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(58, 18, 168)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 36, 130)),
		}),
		AcrylicRotation = 60,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(154, 52, 241),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(46, 18, 110),
		Element = Color3.fromRGB(40, 16, 96),
		ElementBorder = Color3.fromRGB(110, 34, 220),
		InElementBorder = Color3.fromRGB(72, 24, 152),
		ElementTransparency = 0.86,
		ToggleSlider = Color3.fromRGB(184, 64, 255),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(110, 34, 220),
		DropdownFrame = Color3.fromRGB(39, 16, 94),
		DropdownHolder = Color3.fromRGB(37, 15, 88),
		DropdownBorder = Color3.fromRGB(110, 34, 220),
		DropdownOption = Color3.fromRGB(184, 64, 255),
		Keybind = Color3.fromRGB(40, 16, 96),
		Input = Color3.fromRGB(34, 14, 82),
		InputFocused = Color3.fromRGB(18, 7, 43),
		InputIndicator = Color3.fromRGB(209, 131, 255),
		Dialog = Color3.fromRGB(37, 15, 89),
		DialogHolder = Color3.fromRGB(30, 12, 72),
		DialogHolderLine = Color3.fromRGB(18, 7, 43),
		DialogButton = Color3.fromRGB(44, 18, 106),
		DialogButtonBorder = Color3.fromRGB(110, 34, 220),
		DialogBorder = Color3.fromRGB(110, 34, 220),
		DialogInput = Color3.fromRGB(48, 19, 115),
		DialogInputLine = Color3.fromRGB(209, 131, 255),
		Text = Color3.fromRGB(250, 246, 255),
		SubText = Color3.fromRGB(190, 170, 240),
		SearchHighlight = Color3.fromRGB(226, 140, 255),
		Hover = Color3.fromRGB(184, 64, 255),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(45, 14, 69),
		TonalText = Color3.fromRGB(209, 131, 255),
		ShineEnabled = true,
		Shine = {
			Speed = 0.55,
			RotationSpeed = 30,
			Intensity = 0.46,
			Width = 0.2,
			Breathe = 0.18,
			Sway = 20,
			Highlight = Color3.fromRGB(206, 108, 255),
			Depth = Color3.fromRGB(20, 6, 60),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 6, 60)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(62, 20, 137)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(96, 32, 200)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(62, 20, 137)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 6, 60)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(110, 34, 220),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(198, 102, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 11, 67)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 34, 220)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(209, 131, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 34, 220)),
			}),
		},
	},

	Midnight = {
		Name = "Midnight",
		Accent = Color3.fromRGB(118, 124, 255),
		AcrylicMain = Color3.fromRGB(8, 10, 24),
		AcrylicBorder = Color3.fromRGB(60, 70, 160),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 40, 100)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(22, 28, 70)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 15, 40)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(95, 102, 217),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(30, 34, 83),
		Element = Color3.fromRGB(26, 30, 72),
		ElementBorder = Color3.fromRGB(60, 70, 160),
		InElementBorder = Color3.fromRGB(41, 48, 112),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(118, 124, 255),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(60, 70, 160),
		DropdownFrame = Color3.fromRGB(25, 29, 71),
		DropdownHolder = Color3.fromRGB(24, 28, 66),
		DropdownBorder = Color3.fromRGB(60, 70, 160),
		DropdownOption = Color3.fromRGB(118, 124, 255),
		Keybind = Color3.fromRGB(26, 30, 72),
		Input = Color3.fromRGB(22, 26, 61),
		InputFocused = Color3.fromRGB(12, 14, 32),
		InputIndicator = Color3.fromRGB(166, 170, 255),
		Dialog = Color3.fromRGB(24, 28, 67),
		DialogHolder = Color3.fromRGB(20, 22, 54),
		DialogHolderLine = Color3.fromRGB(12, 14, 32),
		DialogButton = Color3.fromRGB(29, 33, 79),
		DialogButtonBorder = Color3.fromRGB(60, 70, 160),
		DialogBorder = Color3.fromRGB(60, 70, 160),
		DialogInput = Color3.fromRGB(31, 36, 86),
		DialogInputLine = Color3.fromRGB(166, 170, 255),
		Text = Color3.fromRGB(236, 238, 255),
		SubText = Color3.fromRGB(160, 166, 214),
		SearchHighlight = Color3.fromRGB(150, 156, 255),
		Hover = Color3.fromRGB(118, 124, 255),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(32, 35, 75),
		TonalText = Color3.fromRGB(166, 170, 255),
		ShineEnabled = true,
		Shine = {
			Speed = 0.45,
			RotationSpeed = 22,
			Intensity = 0.38,
			Width = 0.22,
			Breathe = 0.16,
			Sway = 16,
			Highlight = Color3.fromRGB(156, 162, 255),
			Depth = Color3.fromRGB(14, 16, 44),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 16, 44)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(40, 46, 113)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(62, 70, 170)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(40, 46, 113)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 16, 44)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(60, 70, 160),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(145, 150, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 21, 50)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 70, 160)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(166, 170, 255)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(60, 70, 160)),
			}),
		},
	},

	Sunset = {
		Name = "Sunset",
		Accent = Color3.fromRGB(255, 132, 76),
		AcrylicMain = Color3.fromRGB(26, 12, 10),
		AcrylicBorder = Color3.fromRGB(160, 76, 52),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(176, 78, 52)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(116, 48, 60)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(62, 28, 64)),
		}),
		AcrylicRotation = 70,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(217, 110, 66),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(94, 46, 41),
		Element = Color3.fromRGB(82, 40, 36),
		ElementBorder = Color3.fromRGB(160, 76, 52),
		InElementBorder = Color3.fromRGB(117, 56, 43),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(255, 132, 76),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(160, 76, 52),
		DropdownFrame = Color3.fromRGB(80, 39, 35),
		DropdownHolder = Color3.fromRGB(75, 37, 33),
		DropdownBorder = Color3.fromRGB(160, 76, 52),
		DropdownOption = Color3.fromRGB(255, 132, 76),
		Keybind = Color3.fromRGB(82, 40, 36),
		Input = Color3.fromRGB(70, 34, 31),
		InputFocused = Color3.fromRGB(37, 18, 16),
		InputIndicator = Color3.fromRGB(255, 175, 139),
		Dialog = Color3.fromRGB(76, 37, 33),
		DialogHolder = Color3.fromRGB(62, 30, 27),
		DialogHolderLine = Color3.fromRGB(37, 18, 16),
		DialogButton = Color3.fromRGB(90, 44, 40),
		DialogButtonBorder = Color3.fromRGB(160, 76, 52),
		DialogBorder = Color3.fromRGB(160, 76, 52),
		DialogInput = Color3.fromRGB(98, 48, 43),
		DialogInputLine = Color3.fromRGB(255, 175, 139),
		Text = Color3.fromRGB(255, 242, 234),
		SubText = Color3.fromRGB(206, 166, 150),
		SearchHighlight = Color3.fromRGB(255, 150, 90),
		Hover = Color3.fromRGB(255, 132, 76),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(76, 38, 25),
		TonalText = Color3.fromRGB(255, 175, 139),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 26,
			Intensity = 0.42,
			Width = 0.24,
			Breathe = 0.14,
			Sway = 20,
			Highlight = Color3.fromRGB(255, 176, 108),
			Depth = Color3.fromRGB(54, 24, 34),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(54, 24, 34)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(138, 60, 54)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(206, 90, 70)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(138, 60, 54)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(54, 24, 34)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(160, 76, 52),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 157, 112)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(57, 28, 25)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 76, 52)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 175, 139)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 76, 52)),
			}),
		},
	},

	Mint = {
		Name = "Mint",
		Accent = Color3.fromRGB(84, 224, 170),
		AcrylicMain = Color3.fromRGB(8, 22, 20),
		AcrylicBorder = Color3.fromRGB(44, 128, 106),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(64, 172, 148)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(36, 116, 104)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 72, 70)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.9,
		TitleBarLine = Color3.fromRGB(68, 186, 144),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(28, 78, 71),
		Element = Color3.fromRGB(24, 68, 62),
		ElementBorder = Color3.fromRGB(44, 128, 106),
		InElementBorder = Color3.fromRGB(33, 95, 82),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(84, 224, 170),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(44, 128, 106),
		DropdownFrame = Color3.fromRGB(24, 67, 61),
		DropdownHolder = Color3.fromRGB(22, 63, 57),
		DropdownBorder = Color3.fromRGB(44, 128, 106),
		DropdownOption = Color3.fromRGB(84, 224, 170),
		Keybind = Color3.fromRGB(24, 68, 62),
		Input = Color3.fromRGB(20, 58, 53),
		InputFocused = Color3.fromRGB(11, 31, 28),
		InputIndicator = Color3.fromRGB(144, 235, 200),
		Dialog = Color3.fromRGB(22, 63, 58),
		DialogHolder = Color3.fromRGB(18, 51, 46),
		DialogHolderLine = Color3.fromRGB(11, 31, 28),
		DialogButton = Color3.fromRGB(26, 75, 68),
		DialogButtonBorder = Color3.fromRGB(44, 128, 106),
		DialogBorder = Color3.fromRGB(44, 128, 106),
		DialogInput = Color3.fromRGB(29, 82, 74),
		DialogInputLine = Color3.fromRGB(144, 235, 200),
		Text = Color3.fromRGB(236, 255, 248),
		SubText = Color3.fromRGB(156, 204, 190),
		SearchHighlight = Color3.fromRGB(100, 240, 190),
		Hover = Color3.fromRGB(84, 224, 170),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(25, 66, 53),
		TonalText = Color3.fromRGB(144, 235, 200),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 25,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(156, 255, 216),
			Depth = Color3.fromRGB(14, 44, 42),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 44, 42)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(39, 121, 100)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(60, 184, 148)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(39, 121, 100)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 44, 42)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(44, 128, 106),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(118, 230, 187)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 48, 43)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(44, 128, 106)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(144, 235, 200)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(44, 128, 106)),
			}),
		},
	},
	Citron = {
		Name = "Citron",
		Accent = Color3.fromRGB(190, 230, 70),
		AcrylicMain = Color3.fromRGB(17, 21, 9),
		AcrylicBorder = Color3.fromRGB(104, 128, 38),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(118, 146, 46)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(72, 96, 32)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 54, 22)),
		}),
		AcrylicRotation = 62,
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(150, 186, 56),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(52, 66, 22),
		Element = Color3.fromRGB(46, 58, 20),
		ElementBorder = Color3.fromRGB(104, 128, 38),
		InElementBorder = Color3.fromRGB(72, 92, 28),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(190, 230, 70),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(104, 128, 38),
		DropdownFrame = Color3.fromRGB(44, 56, 19),
		DropdownHolder = Color3.fromRGB(40, 52, 18),
		DropdownBorder = Color3.fromRGB(104, 128, 38),
		DropdownOption = Color3.fromRGB(190, 230, 70),
		Keybind = Color3.fromRGB(46, 58, 20),
		Input = Color3.fromRGB(38, 48, 16),
		InputFocused = Color3.fromRGB(20, 26, 8),
		InputIndicator = Color3.fromRGB(218, 244, 128),
		Dialog = Color3.fromRGB(42, 54, 19),
		DialogHolder = Color3.fromRGB(34, 44, 15),
		DialogHolderLine = Color3.fromRGB(20, 26, 8),
		DialogButton = Color3.fromRGB(50, 64, 22),
		DialogButtonBorder = Color3.fromRGB(104, 128, 38),
		DialogBorder = Color3.fromRGB(104, 128, 38),
		DialogInput = Color3.fromRGB(56, 72, 25),
		DialogInputLine = Color3.fromRGB(218, 244, 128),
		Text = Color3.fromRGB(246, 252, 232),
		SubText = Color3.fromRGB(186, 202, 150),
		SearchHighlight = Color3.fromRGB(214, 244, 96),
		Hover = Color3.fromRGB(190, 230, 70),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(50, 62, 18),
		TonalText = Color3.fromRGB(218, 244, 128),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 24,
			Intensity = 0.4,
			Width = 0.22,
			Breathe = 0.14,
			Sway = 16,
			Highlight = Color3.fromRGB(226, 255, 130),
			Depth = Color3.fromRGB(22, 30, 10),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 30, 10)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(78, 100, 30)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(136, 172, 52)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(78, 100, 30)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 30, 10)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(104, 128, 38),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(176, 214, 72)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 40, 14)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(104, 128, 38)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(226, 255, 130)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(104, 128, 38)),
			}),
		},
	},
	Mocha = {
		Name = "Mocha",
		Accent = Color3.fromRGB(205, 156, 120),
		AcrylicMain = Color3.fromRGB(22, 15, 12),
		AcrylicBorder = Color3.fromRGB(92, 66, 52),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(62, 44, 36)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(40, 28, 23)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 19, 16)),
		}),
		AcrylicRotation = 58,
		AcrylicNoise = 0.92,
		TitleBarLine = Color3.fromRGB(84, 60, 48),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(74, 54, 44),
		Element = Color3.fromRGB(68, 48, 40),
		ElementBorder = Color3.fromRGB(92, 66, 52),
		InElementBorder = Color3.fromRGB(66, 48, 40),
		ElementTransparency = 0.88,
		ToggleSlider = Color3.fromRGB(205, 156, 120),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(110, 80, 64),
		DropdownFrame = Color3.fromRGB(60, 43, 35),
		DropdownHolder = Color3.fromRGB(34, 24, 20),
		DropdownBorder = Color3.fromRGB(92, 66, 52),
		DropdownOption = Color3.fromRGB(205, 156, 120),
		Keybind = Color3.fromRGB(68, 48, 40),
		Input = Color3.fromRGB(52, 37, 30),
		InputFocused = Color3.fromRGB(20, 14, 11),
		InputIndicator = Color3.fromRGB(232, 190, 156),
		Dialog = Color3.fromRGB(40, 29, 24),
		DialogHolder = Color3.fromRGB(30, 21, 17),
		DialogHolderLine = Color3.fromRGB(18, 12, 10),
		DialogButton = Color3.fromRGB(58, 42, 34),
		DialogButtonBorder = Color3.fromRGB(92, 66, 52),
		DialogBorder = Color3.fromRGB(92, 66, 52),
		DialogInput = Color3.fromRGB(66, 48, 40),
		DialogInputLine = Color3.fromRGB(232, 190, 156),
		Text = Color3.fromRGB(250, 240, 232),
		SubText = Color3.fromRGB(186, 160, 142),
		SearchHighlight = Color3.fromRGB(240, 190, 140),
		Hover = Color3.fromRGB(205, 156, 120),
		HoverChange = 0.06,
		HoverTransparency = 0.94,
		PressedTransparency = 0.88,
		TonalBackground = Color3.fromRGB(64, 46, 38),
		TonalText = Color3.fromRGB(232, 190, 156),
		ShineEnabled = true,
		Shine = {
			Speed = 0.5,
			RotationSpeed = 22,
			Intensity = 0.38,
			Width = 0.22,
			Breathe = 0.12,
			Sway = 14,
			Highlight = Color3.fromRGB(240, 200, 166),
			Depth = Color3.fromRGB(24, 16, 13),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 16, 13)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(84, 60, 48)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 102, 80)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(84, 60, 48)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 16, 13)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(92, 66, 52),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(196, 148, 112)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 25, 20)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(92, 66, 52)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(240, 200, 166)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(92, 66, 52)),
			}),
		},
	},
	AMOLED = {
		Name = "AMOLED",
		Accent = Color3.fromRGB(240, 240, 240),
		AcrylicMain = Color3.fromRGB(0, 0, 0),
		AcrylicBorder = Color3.fromRGB(30, 30, 30),
		AcrylicGradient = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(3, 3, 3)),
			ColorSequenceKeypoint.new(0.55, Color3.fromRGB(1, 1, 1)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
		}),
		AcrylicRotation = 55,
		AcrylicNoise = 0.985,
		TitleBarLine = Color3.fromRGB(28, 28, 28),
		TitleBarLineTransparency = 1,
		Tab = Color3.fromRGB(150, 150, 150),
		Element = Color3.fromRGB(200, 200, 200),
		ElementBorder = Color3.fromRGB(24, 24, 24),
		InElementBorder = Color3.fromRGB(36, 36, 36),
		ElementTransparency = 0.965,
		ToggleSlider = Color3.fromRGB(240, 240, 240),
		ToggleToggled = Color3.fromRGB(0, 0, 0),
		SliderRail = Color3.fromRGB(44, 44, 44),
		DropdownFrame = Color3.fromRGB(200, 200, 200),
		DropdownHolder = Color3.fromRGB(4, 4, 4),
		DropdownBorder = Color3.fromRGB(28, 28, 28),
		DropdownOption = Color3.fromRGB(200, 200, 200),
		Keybind = Color3.fromRGB(200, 200, 200),
		Input = Color3.fromRGB(200, 200, 200),
		InputFocused = Color3.fromRGB(0, 0, 0),
		InputIndicator = Color3.fromRGB(240, 240, 240),
		Dialog = Color3.fromRGB(3, 3, 3),
		DialogHolder = Color3.fromRGB(0, 0, 0),
		DialogHolderLine = Color3.fromRGB(18, 18, 18),
		DialogButton = Color3.fromRGB(10, 10, 10),
		DialogButtonBorder = Color3.fromRGB(36, 36, 36),
		DialogBorder = Color3.fromRGB(34, 34, 34),
		DialogInput = Color3.fromRGB(8, 8, 8),
		DialogInputLine = Color3.fromRGB(240, 240, 240),
		Text = Color3.fromRGB(245, 245, 245),
		SubText = Color3.fromRGB(128, 128, 128),
		SearchHighlight = Color3.fromRGB(255, 214, 10),
		Hover = Color3.fromRGB(200, 200, 200),
		HoverChange = 0.06,
		HoverTransparency = 0.965,
		PressedTransparency = 0.93,
		TonalBackground = Color3.fromRGB(14, 14, 14),
		TonalText = Color3.fromRGB(230, 230, 230),
		ShineEnabled = true,
		Shine = {
			Speed = 0.4,
			RotationSpeed = 20,
			Intensity = 0.012,
			Width = 0.2,
			Breathe = 0.1,
			Sway = 12,
			Highlight = Color3.fromRGB(70, 70, 70),
			Depth = Color3.fromRGB(0, 0, 0),
			ColorSequence = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
				ColorSequenceKeypoint.new(0.28, Color3.fromRGB(0, 0, 0)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 0)),
				ColorSequenceKeypoint.new(0.72, Color3.fromRGB(0, 0, 0)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
			}),
		},
		StrokeShine = true,
		StrokeDark = Color3.fromRGB(36, 36, 36),
		ButtonGradient = {
			Background = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 10)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
			}),
			Stroke = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 24)),
				ColorSequenceKeypoint.new(0.5, Color3.fromRGB(70, 70, 70)),
				ColorSequenceKeypoint.new(1, Color3.fromRGB(24, 24, 24)),
			}),
		},
	},
}

local Library = {
	Version = "2.0.0",

	OpenFrames = {},
	Options = {},
	Themes = Themes.Names,

	Window = nil,
	WindowFrame = nil,
	Unloaded = false,

	Theme = "Dark",
	Font = "rbxasset://fonts/families/GothamSSm.json",
	DialogOpen = false,
	UseAcrylic = false,
	Acrylic = false,
	Transparency = true,
	Animated = true,
	Marquee = true,
	BackgroundVisible = true,
	MinimizeKeybind = nil,
	MinimizeKey = Enum.KeyCode.LeftControl,
	ThemeChangedCallbacks = {},
	BackgroundChangedCallbacks = {},
}

Library.MessageLog = {}

local MessageQueue = {}
local MessageBusy = false

local function DeliverMessage(Content, Kind)
	MessageBusy = true

	pcall(function()
		Library:Notify({
			Title = Kind or "Info",
			Content = tostring(Content),
			Duration = 5,
		})
	end)

	MessageBusy = false
end

function Library:Message(Content, Kind)
	table.insert(Library.MessageLog, { Time = os.time(), Kind = Kind or "Info", Content = tostring(Content) })

	if #Library.MessageLog > 200 then
		table.remove(Library.MessageLog, 1)
	end

	if Library.Unloaded or MessageBusy then
		return
	end

	if not Library.NotifyReady then
		table.insert(MessageQueue, { Content, Kind })
		return
	end

	DeliverMessage(Content, Kind)
end

function Library:FlushMessages()
	Library.NotifyReady = true

	local Pending = MessageQueue
	MessageQueue = {}

	for _, Entry in ipairs(Pending) do
		DeliverMessage(Entry[1], Entry[2])
	end
end

local Modules = {}
local Loaded = {}
local Loading = {}

local function Define(Name, Factory)
	assert(typeof(Name) == "string" and typeof(Factory) == "function", "Define expects (string, function)")

	Modules[Name] = Factory
	Loaded[Name] = nil
end

local function Load(Name)
	local Cached = Loaded[Name]

	if Cached ~= nil then
		return Cached
	end

	local Factory = Modules[Name]

	assert(Factory, "Require: unknown module " .. tostring(Name))
	assert(not Loading[Name], "Require: circular dependency on " .. Name)

	Loading[Name] = true

	local Success, Result = pcall(Factory)

	Loading[Name] = nil

	if not Success then
		assert(false, "Require: failed to load " .. Name .. " - " .. tostring(Result))
	end

	Loaded[Name] = Result

	return Result
end

local function Require(...)
	local Count = select("#", ...)

	if Count == 1 then
		return Load((...))
	end

	local Names = { ... }
	local Results = table.create(Count)

	for Index = 1, Count do
		Results[Index] = Load(Names[Index])
	end

	return table.unpack(Results, 1, Count)
end

Library.Define = Define
Library.Require = Require

Define("Flipper.Signal", function()
	local Connection = {}
	Connection.__index = Connection

	function Connection.New(Signal, Handler, IsOnce)
		return setmetatable({
			Signal = Signal,
			Handler = Handler,
			IsOnce = IsOnce,
			Connected = true,
		}, Connection)
	end

	function Connection:Disconnect()
		if not self.Connected then
			return
		end

		self.Connected = false

		local Index = table.find(self.Signal.Connections, self)
		if Index then
			table.remove(self.Signal.Connections, Index)
		end
	end

	Connection.Destroy = Connection.Disconnect

	local Signal = {}
	Signal.__index = Signal

	function Signal.New()
		return setmetatable({
			Connections = {},
			Threads = {},
			Destroyed = false,
		}, Signal)
	end

	function Signal:Connect(Handler)
		assert(typeof(Handler) == "function", "Signal:Connect expects a function")

		local NewConnection = Connection.New(self, Handler, false)
		table.insert(self.Connections, NewConnection)

		return NewConnection
	end

	function Signal:Once(Handler)
		assert(typeof(Handler) == "function", "Signal:Once expects a function")

		local NewConnection = Connection.New(self, Handler, true)
		table.insert(self.Connections, NewConnection)

		return NewConnection
	end

	function Signal:Fire(...)
		if self.Destroyed then
			return
		end

		local Snapshot = table.clone(self.Connections)

		for _, Active in ipairs(Snapshot) do
			if Active.Connected then
				if Active.IsOnce then
					Active:Disconnect()
				end

				local Success, Error = pcall(Active.Handler, ...)
				if not Success then
					warn(`Fluent:Flipper.Signal: Fire handler failed: {Error}`)
				end
			end
		end

		if #self.Threads > 0 then
			local Waiting = self.Threads
			self.Threads = {}

			for _, Thread in ipairs(Waiting) do
				task.spawn(Thread, ...)
			end
		end
	end

	function Signal:Wait()
		table.insert(self.Threads, coroutine.running())
		return coroutine.yield()
	end

	function Signal:GetConnectionCount()
		return #self.Connections
	end

	function Signal:DisconnectAll()
		for Index = #self.Connections, 1, -1 do
			local Active = table.remove(self.Connections, Index)
			Active.Connected = false
		end
	end

	function Signal:Destroy()
		self:DisconnectAll()
		self.Threads = {}
		self.Destroyed = true
	end

	Signal.Connection = Connection

	return Signal
end)

Define("Flipper.Scheduler", function()
	local IsClient = RunService:IsClient()

	local Scheduler = {
		MaxDeltaTime = 0.1,
		DefaultPhase = IsClient and "RenderStepped" or "Heartbeat",
	}

	local Phases = {}

	local function ResolvePhaseName(Name)
		if Name == "RenderStepped" and not IsClient then
			return "Heartbeat"
		end

		if Name == "Stepped" or Name == "Heartbeat" or Name == "RenderStepped" then
			return Name
		end

		return Scheduler.DefaultPhase
	end

	local function Compact(Phase)
		local Index = 1
		local List = Phase.List

		for Position = 1, #List do
			local Motor = List[Position]
			if Motor then
				if Position ~= Index then
					List[Index] = Motor
					Phase.Index[Motor] = Index
				end
				Index = Index + 1
			end
		end

		for Position = #List, Index, -1 do
			List[Position] = nil
		end

		Phase.Dirty = false
	end

	local function Run(Phase, DeltaTime)
		DeltaTime = math.min(DeltaTime, Scheduler.MaxDeltaTime)

		local List = Phase.List
		local Length = #List

		for Position = 1, Length do
			local Motor = List[Position]
			if Motor then
				local Success, Error = pcall(Motor.Step, Motor, DeltaTime * Motor.TimeScale)
				if not Success then
					warn(`Fluent:Flipper.Scheduler: Step failed, motor removed: {Error}`)
					Scheduler.Remove(Motor)
				end
			end
		end

		if Phase.Dirty then
			Compact(Phase)
		end

		if Phase.Count == 0 and Phase.Connection then
			Phase.Connection:Disconnect()
			Phase.Connection = nil
		end
	end

	local function GetPhase(Name)
		local Phase = Phases[Name]
		if not Phase then
			Phase = {
				Name = Name,
				List = {},
				Index = {},
				Count = 0,
				Dirty = false,
				Connection = nil,
			}
			Phases[Name] = Phase
		end

		return Phase
	end

	function Scheduler.Add(Motor)
		local Name = ResolvePhaseName(Motor.PhaseName)
		local Phase = GetPhase(Name)

		if Phase.Index[Motor] then
			return
		end

		table.insert(Phase.List, Motor)
		Phase.Index[Motor] = #Phase.List
		Phase.Count = Phase.Count + 1
		Motor.SchedulerPhase = Phase

		if not Phase.Connection then
			Phase.Connection = RunService[Name]:Connect(function(...)
				local DeltaTime = select(Name == "Stepped" and 2 or 1, ...)
				Run(Phase, DeltaTime)
			end)
		end
	end

	function Scheduler.Remove(Motor)
		local Phase = Motor.SchedulerPhase
		if not Phase then
			return
		end

		local Position = Phase.Index[Motor]
		if not Position then
			return
		end

		Phase.List[Position] = false
		Phase.Index[Motor] = nil
		Phase.Count = Phase.Count - 1
		Phase.Dirty = true
		Motor.SchedulerPhase = nil
	end

	function Scheduler.GetActiveCount()
		local Total = 0
		for _, Phase in pairs(Phases) do
			Total = Total + Phase.Count
		end

		return Total
	end

	function Scheduler.SetDefaultPhase(Name)
		Scheduler.DefaultPhase = ResolvePhaseName(Name)
	end

	return Scheduler
end)

Define("Flipper.BaseMotor", function()
	local Signal, Scheduler = Require("Flipper.Signal", "Flipper.Scheduler")

	local Noop = function() end

	local BaseMotor = {}
	BaseMotor.__index = BaseMotor

	function BaseMotor.New(Options)
		Options = Options or {}

		return setmetatable({
			OnStepSignal = Signal.New(),
			OnStartSignal = Signal.New(),
			OnCompleteSignal = Signal.New(),
			OnPauseSignal = Signal.New(),
			OnResumeSignal = Signal.New(),
			TimeScale = Options.TimeScale or 1,
			PhaseName = Options.Phase or Scheduler.DefaultPhase,
			Running = false,
			Paused = false,
			Destroyed = false,
		}, BaseMotor)
	end

	function BaseMotor:OnStep(Handler)
		return self.OnStepSignal:Connect(Handler)
	end

	function BaseMotor:OnStart(Handler)
		return self.OnStartSignal:Connect(Handler)
	end

	function BaseMotor:OnComplete(Handler)
		return self.OnCompleteSignal:Connect(Handler)
	end

	function BaseMotor:OnPause(Handler)
		return self.OnPauseSignal:Connect(Handler)
	end

	function BaseMotor:OnResume(Handler)
		return self.OnResumeSignal:Connect(Handler)
	end

	function BaseMotor:Start()
		if self.Destroyed or self.Paused or self.Running then
			return
		end

		self.Running = true
		Scheduler.Add(self)
	end

	function BaseMotor:Stop()
		if not self.Running then
			return
		end

		self.Running = false
		Scheduler.Remove(self)
	end

	function BaseMotor:Pause()
		if self.Paused or self.Destroyed then
			return
		end

		self.Paused = true
		self:Stop()
		self.OnPauseSignal:Fire()
	end

	function BaseMotor:Resume()
		if not self.Paused or self.Destroyed then
			return
		end

		self.Paused = false
		self.OnResumeSignal:Fire()

		if not self:IsComplete() then
			self:Start()
		end
	end

	function BaseMotor:IsRunning()
		return self.Running
	end

	function BaseMotor:IsPaused()
		return self.Paused
	end

	function BaseMotor:SetTimeScale(Scale)
		assert(typeof(Scale) == "number" and Scale >= 0, "TimeScale must be a non-negative number")
		self.TimeScale = Scale
	end

	function BaseMotor:SetPhase(Name)
		local WasRunning = self.Running

		self:Stop()
		self.PhaseName = Name or Scheduler.DefaultPhase

		if WasRunning then
			self:Start()
		end
	end

	function BaseMotor:Destroy()
		if self.Destroyed then
			return
		end

		self:Stop()
		self.Destroyed = true
		self.OnStepSignal:Destroy()
		self.OnStartSignal:Destroy()
		self.OnCompleteSignal:Destroy()
		self.OnPauseSignal:Destroy()
		self.OnResumeSignal:Destroy()
	end

	function BaseMotor:Bind(Target, Property)
		assert(typeof(Target) == "Instance", "Bind expects an Instance")

		Target[Property] = self:GetValue()

		return self:OnStep(function(Value)
			Target[Property] = Value
		end)
	end

	function BaseMotor:Wait()
		if self:IsComplete() then
			return
		end

		self.OnCompleteSignal:Wait()
	end

	BaseMotor.Step = Noop
	BaseMotor.GetValue = Noop
	BaseMotor.SetGoal = Noop
	BaseMotor.IsComplete = function()
		return true
	end

	function BaseMotor:__tostring()
		return "Motor"
	end

	return BaseMotor
end)

Define("Flipper.SingleMotor", function()
	local BaseMotor = Require("Flipper.BaseMotor")

	local SingleMotor = setmetatable({}, BaseMotor)
	SingleMotor.__index = SingleMotor

	function SingleMotor.New(InitialValue, UseImplicitConnections, Options)
		assert(typeof(InitialValue) == "number", "InitialValue must be a number")

		local self = setmetatable(BaseMotor.New(Options), SingleMotor)

		self.UseImplicitConnections = UseImplicitConnections ~= false
		self.Goal = nil
		self.State = {
			Complete = true,
			Value = InitialValue,
			Velocity = 0,
		}

		return self
	end

	function SingleMotor:Step(DeltaTime)
		local Current = self.State

		if Current.Complete or not self.Goal then
			return true
		end

		local NewState = self.Goal:Step(Current, DeltaTime)
		self.State = NewState
		self.OnStepSignal:Fire(NewState.Value)

		if self.State ~= NewState then
			return false
		end

		if NewState.Complete then
			if self.UseImplicitConnections then
				self:Stop()
			end

			self.OnCompleteSignal:Fire()
		end

		return NewState.Complete
	end

	function SingleMotor:SetGoal(Goal)
		assert(typeof(Goal) == "table" and Goal.Step, "SetGoal expects a goal object")

		self.Goal = Goal
		self.State = {
			Complete = false,
			Value = self.State.Value,
			Velocity = self.State.Velocity or 0,
		}

		self.OnStartSignal:Fire()

		if self.UseImplicitConnections then
			self:Start()
		end
	end

	function SingleMotor:Snap(Value)
		assert(typeof(Value) == "number", "Snap expects a number")

		self:Stop()
		self.Goal = nil
		self.State = {
			Complete = true,
			Value = Value,
			Velocity = 0,
		}
		self.OnStepSignal:Fire(Value)
	end

	function SingleMotor:GetValue()
		return self.State.Value
	end

	function SingleMotor:GetVelocity()
		return self.State.Velocity or 0
	end

	function SingleMotor:GetGoal()
		return self.Goal
	end

	function SingleMotor:GetTarget()
		if self.Goal and self.Goal.GetTarget then
			return self.Goal:GetTarget()
		end

		return self.State.Value
	end

	function SingleMotor:IsComplete()
		return self.State.Complete
	end

	function SingleMotor:__tostring()
		return "Motor(Single)"
	end

	return SingleMotor
end)

Define("Flipper.Spring", function()
	local VelocityThreshold = 0.001
	local PositionThreshold = 0.001
	local Epsilon = 0.0001

	local Spring = {}
	Spring.__index = Spring

	Spring.Presets = {
		Gentle = { Frequency = 3, DampingRatio = 1 },
		Slow = { Frequency = 1.5, DampingRatio = 1 },
		Snappy = { Frequency = 8, DampingRatio = 1 },
		Stiff = { Frequency = 12, DampingRatio = 1 },
		Bouncy = { Frequency = 5, DampingRatio = 0.5 },
		Wobbly = { Frequency = 4, DampingRatio = 0.3 },
		Fluent = { Frequency = 8, DampingRatio = 1 },
	}

	function Spring.New(TargetValue, Options)
		assert(TargetValue ~= nil, "Missing argument #1: TargetValue")

		Options = Options or {}

		return setmetatable({
			TargetValue = TargetValue,
			Frequency = Options.Frequency or Options.frequency or 4,
			DampingRatio = Options.DampingRatio or Options.dampingRatio or 1,
			Threshold = Options.Threshold or PositionThreshold,
		}, Spring)
	end

	function Spring.FromPreset(Name, TargetValue, Overrides)
		local Preset = assert(Spring.Presets[Name], "Unknown spring preset: " .. tostring(Name))
		local Options = table.clone(Preset)

		for Key, Value in pairs(Overrides or {}) do
			Options[Key] = Value
		end

		return Spring.New(TargetValue, Options)
	end

	function Spring:Step(State, DeltaTime)
		local Damping = self.DampingRatio
		local Frequency = self.Frequency * 2 * math.pi
		local Goal = self.TargetValue
		local Position = State.Value
		local Velocity = State.Velocity or 0

		local Offset = Position - Goal
		local Decay = math.exp(-Damping * Frequency * DeltaTime)

		local NextPosition
		local NextVelocity

		if Damping == 1 then
			NextPosition = (Offset * (1 + Frequency * DeltaTime) + Velocity * DeltaTime) * Decay + Goal
			NextVelocity = (Velocity * (1 - Frequency * DeltaTime) - Offset * (Frequency * Frequency * DeltaTime)) * Decay
		elseif Damping < 1 then
			local Root = math.sqrt(1 - Damping * Damping)
			local Cosine = math.cos(Frequency * Root * DeltaTime)
			local Sine = math.sin(Frequency * Root * DeltaTime)

			local Z
			if Root > Epsilon then
				Z = Sine / Root
			else
				local Angle = DeltaTime * Frequency
				Z = Angle + ((Angle * Angle) * (Root * Root) * (Root * Root) / 20 - Root * Root) * (Angle * Angle * Angle) / 6
			end

			local Y
			if Frequency * Root > Epsilon then
				Y = Sine / (Frequency * Root)
			else
				local Scaled = Frequency * Root
				Y = DeltaTime + ((DeltaTime * DeltaTime) * (Scaled * Scaled) * (Scaled * Scaled) / 20 - Scaled * Scaled) * (DeltaTime * DeltaTime * DeltaTime) / 6
			end

			NextPosition = (Offset * (Cosine + Damping * Z) + Velocity * Y) * Decay + Goal
			NextVelocity = (Velocity * (Cosine - Z * Damping) - Offset * (Z * Frequency)) * Decay
		else
			local Root = math.sqrt(Damping * Damping - 1)

			local FirstRate = -Frequency * (Damping - Root)
			local SecondRate = -Frequency * (Damping + Root)

			local SecondCoefficient = (Velocity - Offset * FirstRate) / (2 * Frequency * Root)
			local FirstCoefficient = Offset - SecondCoefficient

			local FirstTerm = FirstCoefficient * math.exp(FirstRate * DeltaTime)
			local SecondTerm = SecondCoefficient * math.exp(SecondRate * DeltaTime)

			NextPosition = FirstTerm + SecondTerm + Goal
			NextVelocity = FirstTerm * FirstRate + SecondTerm * SecondRate
		end

		local Complete = math.abs(NextVelocity) < VelocityThreshold and math.abs(NextPosition - Goal) < self.Threshold

		return {
			Complete = Complete,
			Value = Complete and Goal or NextPosition,
			Velocity = Complete and 0 or NextVelocity,
		}
	end

	function Spring:GetTarget()
		return self.TargetValue
	end

	return Spring
end)

Define("Flipper.ValueMotor", function()
	local BaseMotor, SingleMotor, Spring = Require("Flipper.BaseMotor", "Flipper.SingleMotor", "Flipper.Spring")

	local ValueMotor = setmetatable({}, BaseMotor)
	ValueMotor.__index = ValueMotor

	local Adapters = {
		number = {
			Count = 1,
			Decompose = function(Value)
				return { Value }
			end,
			Compose = function(Channels)
				return Channels[1]
			end,
		},
		Vector2 = {
			Count = 2,
			Decompose = function(Value)
				return { Value.X, Value.Y }
			end,
			Compose = function(Channels)
				return Vector2.new(Channels[1], Channels[2])
			end,
		},
		Vector3 = {
			Count = 3,
			Decompose = function(Value)
				return { Value.X, Value.Y, Value.Z }
			end,
			Compose = function(Channels)
				return Vector3.new(Channels[1], Channels[2], Channels[3])
			end,
		},
		UDim = {
			Count = 2,
			Decompose = function(Value)
				return { Value.Scale, Value.Offset }
			end,
			Compose = function(Channels)
				return UDim.new(Channels[1], Channels[2])
			end,
		},
		UDim2 = {
			Count = 4,
			Decompose = function(Value)
				return { Value.X.Scale, Value.X.Offset, Value.Y.Scale, Value.Y.Offset }
			end,
			Compose = function(Channels)
				return UDim2.new(Channels[1], Channels[2], Channels[3], Channels[4])
			end,
		},
		Color3 = {
			Count = 3,
			Decompose = function(Value)
				return { Value.R, Value.G, Value.B }
			end,
			Compose = function(Channels)
				return Color3.new(
					math.clamp(Channels[1], 0, 1),
					math.clamp(Channels[2], 0, 1),
					math.clamp(Channels[3], 0, 1)
				)
			end,
		},
		NumberRange = {
			Count = 2,
			Decompose = function(Value)
				return { Value.Min, Value.Max }
			end,
			Compose = function(Channels)
				local Low = math.min(Channels[1], Channels[2])
				local High = math.max(Channels[1], Channels[2])
				return NumberRange.new(Low, High)
			end,
		},
		Rect = {
			Count = 4,
			Decompose = function(Value)
				return { Value.Min.X, Value.Min.Y, Value.Max.X, Value.Max.Y }
			end,
			Compose = function(Channels)
				return Rect.new(Channels[1], Channels[2], Channels[3], Channels[4])
			end,
		},
	}

	function ValueMotor.RegisterAdapter(TypeName, Adapter)
		assert(typeof(TypeName) == "string", "TypeName must be a string")
		assert(typeof(Adapter) == "table" and Adapter.Count and Adapter.Decompose and Adapter.Compose, "Invalid adapter")

		Adapters[TypeName] = Adapter
	end

	function ValueMotor.Supports(Value)
		return Adapters[typeof(Value)] ~= nil
	end

	function ValueMotor.New(InitialValue, UseImplicitConnections, Options)
		local ValueType = typeof(InitialValue)
		local Adapter = assert(Adapters[ValueType], "Unsupported value type: " .. ValueType)

		local self = setmetatable(BaseMotor.New(Options), ValueMotor)

		self.UseImplicitConnections = UseImplicitConnections ~= false
		self.ValueType = ValueType
		self.Adapter = Adapter
		self.Motors = {}
		self.Channels = table.create(Adapter.Count, 0)
		self.Value = InitialValue
		self.Complete = true

		for Index, Channel in ipairs(Adapter.Decompose(InitialValue)) do
			self.Motors[Index] = SingleMotor.New(Channel, false)
			self.Channels[Index] = Channel
		end

		return self
	end

	function ValueMotor:Step(DeltaTime)
		if self.Complete then
			return true
		end

		local AllComplete = true

		for Index, Motor in ipairs(self.Motors) do
			if not Motor:Step(DeltaTime) then
				AllComplete = false
			end

			self.Channels[Index] = Motor:GetValue()
		end

		self.Value = self.Adapter.Compose(self.Channels)
		self.OnStepSignal:Fire(self.Value)

		if AllComplete and not self.Complete then
			if self.UseImplicitConnections then
				self:Stop()
			end

			self.Complete = true
			self.OnCompleteSignal:Fire()
		end

		return AllComplete
	end

	function ValueMotor:SetGoal(Target, GoalSource, Options)
		assert(typeof(Target) == self.ValueType, "Target must be a " .. self.ValueType)

		local Targets = self.Adapter.Decompose(Target)

		for Index, Motor in ipairs(self.Motors) do
			local Goal

			if typeof(GoalSource) == "function" then
				Goal = GoalSource(Targets[Index], Index)
			elseif typeof(GoalSource) == "string" then
				Goal = Spring.FromPreset(GoalSource, Targets[Index], Options)
			elseif typeof(GoalSource) == "table" and GoalSource.New then
				Goal = GoalSource.New(Targets[Index], Options)
			else
				Goal = Spring.FromPreset("Fluent", Targets[Index], Options)
			end

			Motor:SetGoal(Goal)
		end

		self.Complete = false
		self.OnStartSignal:Fire()

		if self.UseImplicitConnections then
			self:Start()
		end
	end

	function ValueMotor:Snap(Value)
		assert(typeof(Value) == self.ValueType, "Value must be a " .. self.ValueType)

		self:Stop()

		for Index, Channel in ipairs(self.Adapter.Decompose(Value)) do
			self.Motors[Index]:Snap(Channel)
			self.Channels[Index] = Channel
		end

		self.Value = Value
		self.Complete = true
		self.OnStepSignal:Fire(Value)
	end

	function ValueMotor:GetValue()
		return self.Value
	end

	function ValueMotor:GetVelocity()
		local Velocities = table.create(self.Adapter.Count, 0)

		for Index, Motor in ipairs(self.Motors) do
			Velocities[Index] = Motor:GetVelocity()
		end

		return Velocities
	end

	function ValueMotor:IsComplete()
		return self.Complete
	end

	function ValueMotor:__tostring()
		return "Motor(Value)"
	end

	return ValueMotor
end)

Define("Flipper.IsMotor", function()
	local function IsMotor(Value)
		local MotorType = tostring(Value):match("^Motor%((.+)%)$")

		if MotorType then
			return true, MotorType
		end

		return false
	end

	return IsMotor
end)

Define("Flipper.GroupMotor", function()
	local BaseMotor, SingleMotor, ValueMotor, IsMotor = Require("Flipper.BaseMotor", "Flipper.SingleMotor", "Flipper.ValueMotor", "Flipper.IsMotor")

	local GroupMotor = setmetatable({}, BaseMotor)
	GroupMotor.__index = GroupMotor

	local function ToMotor(Value)
		if IsMotor(Value) then
			return Value
		end

		local ValueType = typeof(Value)

		if ValueType == "number" then
			return SingleMotor.New(Value, false)
		elseif ValueType == "table" then
			return GroupMotor.New(Value, false)
		elseif ValueMotor.Supports(Value) then
			return ValueMotor.New(Value, false)
		end

		assert(false, string.format("Unable to convert %s to a motor", tostring(Value)))
	end

	function GroupMotor.New(InitialValues, UseImplicitConnections, Options)
		assert(typeof(InitialValues) == "table", "InitialValues must be a table")
		assert(not InitialValues.Step, "InitialValues contains disallowed key \"Step\"")

		local self = setmetatable(BaseMotor.New(Options), GroupMotor)

		self.UseImplicitConnections = UseImplicitConnections ~= false
		self.Complete = true
		self.Motors = {}

		for Key, Value in pairs(InitialValues) do
			self.Motors[Key] = ToMotor(Value)
		end

		return self
	end

	function GroupMotor:Step(DeltaTime)
		if self.Complete then
			return true
		end

		local AllComplete = true

		for _, Motor in pairs(self.Motors) do
			if not Motor:Step(DeltaTime) then
				AllComplete = false
			end
		end

		self.OnStepSignal:Fire(self:GetValue())

		if AllComplete and not self.Complete then
			if self.UseImplicitConnections then
				self:Stop()
			end

			self.Complete = true
			self.OnCompleteSignal:Fire()
		end

		return AllComplete
	end

	function GroupMotor:SetGoal(Goals)
		assert(typeof(Goals) == "table", "SetGoal expects a table of goals")
		assert(not Goals.Step, "Goals contains disallowed key \"Step\"")

		self.Complete = false
		self.OnStartSignal:Fire()

		for Key, Goal in pairs(Goals) do
			local Motor = assert(self.Motors[Key], string.format("Unknown motor for key %s", tostring(Key)))
			Motor:SetGoal(Goal)
		end

		if self.UseImplicitConnections then
			self:Start()
		end
	end

	function GroupMotor:Snap(Values)
		assert(typeof(Values) == "table", "Snap expects a table of values")

		self:Stop()

		for Key, Value in pairs(Values) do
			local Motor = assert(self.Motors[Key], string.format("Unknown motor for key %s", tostring(Key)))
			Motor:Snap(Value)
		end

		self.Complete = true
		self.OnStepSignal:Fire(self:GetValue())
	end

	function GroupMotor:GetMotor(Key)
		return self.Motors[Key]
	end

	function GroupMotor:GetValue()
		local Values = {}

		for Key, Motor in pairs(self.Motors) do
			Values[Key] = Motor:GetValue()
		end

		return Values
	end

	function GroupMotor:IsComplete()
		return self.Complete
	end

	function GroupMotor:__tostring()
		return "Motor(Group)"
	end

	return GroupMotor
end)

Define("Flipper.TimelineMotor", function()
	local BaseMotor = Require("Flipper.BaseMotor")

	local TimelineMotor = setmetatable({}, BaseMotor)
	TimelineMotor.__index = TimelineMotor

	function TimelineMotor.New(Options)
		Options = Options or {}

		local self = setmetatable(BaseMotor.New(Options), TimelineMotor)

		self.MinimumDuration = Options.Duration or 0
		self.Loop = Options.Loop or false
		self.Cues = {}
		self.Elapsed = 0
		self.NextCue = 1
		self.LoopsDone = 0
		self.Complete = true
		self.Sorted = true

		return self
	end

	function TimelineMotor:Cue(At, Callback)
		assert(typeof(At) == "number" and At >= 0, "Cue time must be a non-negative number")
		assert(typeof(Callback) == "function", "Cue callback must be a function")

		table.insert(self.Cues, { At = At, Callback = Callback })
		self.Sorted = false

		return self
	end

	function TimelineMotor:Animate(At, Motor, Goal)
		return self:Cue(At, function()
			Motor:SetGoal(Goal)
		end)
	end

	function TimelineMotor:Stagger(At, Motors, GoalFactory, Interval)
		Interval = Interval or 0.05

		for Index, Motor in ipairs(Motors) do
			self:Cue(At + (Index - 1) * Interval, function()
				Motor:SetGoal(GoalFactory(Motor, Index))
			end)
		end

		return self
	end

	function TimelineMotor:GetDuration()
		local Last = self.Cues[#self.Cues]
		return math.max(self.MinimumDuration, Last and Last.At or 0)
	end

	function TimelineMotor:Sort()
		if self.Sorted then
			return
		end

		table.sort(self.Cues, function(First, Second)
			return First.At < Second.At
		end)

		self.Sorted = true
	end

	function TimelineMotor:Play()
		self:Sort()

		self.Elapsed = 0
		self.NextCue = 1
		self.LoopsDone = 0
		self.Complete = false
		self.Paused = false

		self.OnStartSignal:Fire()
		self:Start()
	end

	function TimelineMotor:Seek(Time)
		self:Sort()

		self.Elapsed = math.clamp(Time, 0, self:GetDuration())
		self.NextCue = #self.Cues + 1

		for Index, Entry in ipairs(self.Cues) do
			if Entry.At > self.Elapsed then
				self.NextCue = Index
				break
			end
		end

		self.OnStepSignal:Fire(self.Elapsed)
	end

	function TimelineMotor:Cancel()
		self:Stop()
		self.Complete = true
	end

	function TimelineMotor:Step(DeltaTime)
		if self.Complete then
			return true
		end

		self.Elapsed = self.Elapsed + DeltaTime

		while self.NextCue <= #self.Cues and self.Cues[self.NextCue].At <= self.Elapsed do
			local Entry = self.Cues[self.NextCue]
			self.NextCue = self.NextCue + 1

			local Success, Error = pcall(Entry.Callback, self.Elapsed)
			if not Success then
				warn(`Fluent:Flipper.TimelineMotor: Step cue failed: {Error}`)
			end
		end

		self.OnStepSignal:Fire(self.Elapsed)

		local Duration = self:GetDuration()

		if self.NextCue > #self.Cues and self.Elapsed >= Duration then
			local ShouldLoop = self.Loop == true or (typeof(self.Loop) == "number" and self.LoopsDone + 1 < self.Loop)

			if ShouldLoop then
				self.LoopsDone = self.LoopsDone + 1
				self.Elapsed = Duration > 0 and self.Elapsed - Duration or 0
				self.NextCue = 1
				return false
			end

			self:Stop()
			self.Complete = true
			self.OnCompleteSignal:Fire()

			return true
		end

		return false
	end

	function TimelineMotor:GetValue()
		return self.Elapsed
	end

	function TimelineMotor:GetProgress()
		local Duration = self:GetDuration()
		return Duration > 0 and math.clamp(self.Elapsed / Duration, 0, 1) or 1
	end

	function TimelineMotor:IsComplete()
		return self.Complete
	end

	function TimelineMotor:__tostring()
		return "Motor(Timeline)"
	end

	return TimelineMotor
end)

Define("Flipper.Instant", function()
	local Instant = {}
	Instant.__index = Instant

	function Instant.New(TargetValue)
		assert(TargetValue ~= nil, "Missing argument #1: TargetValue")

		return setmetatable({
			TargetValue = TargetValue,
		}, Instant)
	end

	function Instant:Step()
		return {
			Complete = true,
			Value = self.TargetValue,
			Velocity = 0,
		}
	end

	function Instant:GetTarget()
		return self.TargetValue
	end

	return Instant
end)

Define("Flipper.Linear", function()
	local Linear = {}
	Linear.__index = Linear

	function Linear.New(TargetValue, Options)
		assert(TargetValue ~= nil, "Missing argument #1: TargetValue")

		Options = Options or {}

		return setmetatable({
			TargetValue = TargetValue,
			Speed = Options.Velocity or Options.Speed or 1,
		}, Linear)
	end

	function Linear:Step(State, DeltaTime)
		local Position = State.Value
		local Goal = self.TargetValue
		local Distance = DeltaTime * self.Speed

		if Distance >= math.abs(Goal - Position) then
			return {
				Complete = true,
				Value = Goal,
				Velocity = 0,
			}
		end

		local Direction = Goal > Position and 1 or -1

		return {
			Complete = false,
			Value = Position + Distance * Direction,
			Velocity = self.Speed * Direction,
		}
	end

	function Linear:GetTarget()
		return self.TargetValue
	end

	return Linear
end)

Define("Flipper.Tween", function()
	local TweenService = game:GetService("TweenService")

	local Tween = {}
	Tween.__index = Tween

	local function ResolveEnum(EnumType, Value, Fallback)
		if typeof(Value) == "EnumItem" then
			return Value
		end

		if typeof(Value) == "string" and EnumType[Value] then
			return EnumType[Value]
		end

		return Fallback
	end

	function Tween.New(TargetValue, Options)
		assert(TargetValue ~= nil, "Missing argument #1: TargetValue")

		Options = Options or {}

		return setmetatable({
			TargetValue = TargetValue,
			Duration = Options.Duration or 0.25,
			EasingStyle = ResolveEnum(Enum.EasingStyle, Options.EasingStyle, Enum.EasingStyle.Quad),
			EasingDirection = ResolveEnum(Enum.EasingDirection, Options.EasingDirection, Enum.EasingDirection.Out),
			Elapsed = 0,
			Origin = nil,
		}, Tween)
	end

	function Tween:Step(State, DeltaTime)
		if self.Origin == nil then
			self.Origin = State.Value
		end

		self.Elapsed = self.Elapsed + DeltaTime

		local Alpha = self.Duration > 0 and math.clamp(self.Elapsed / self.Duration, 0, 1) or 1

		if Alpha >= 1 then
			return {
				Complete = true,
				Value = self.TargetValue,
				Velocity = 0,
			}
		end

		local Eased = TweenService:GetValue(Alpha, self.EasingStyle, self.EasingDirection)
		local Value = self.Origin + (self.TargetValue - self.Origin) * Eased
		local Velocity = DeltaTime > 0 and (Value - State.Value) / DeltaTime or 0

		return {
			Complete = false,
			Value = Value,
			Velocity = Velocity,
		}
	end

	function Tween:GetTarget()
		return self.TargetValue
	end

	return Tween
end)

Define("Flipper.Bezier", function()
	local Bezier = {}
	Bezier.__index = Bezier

	Bezier.Curves = {
		Ease = { 0.25, 0.1, 0.25, 1 },
		EaseIn = { 0.42, 0, 1, 1 },
		EaseOut = { 0, 0, 0.58, 1 },
		EaseInOut = { 0.42, 0, 0.58, 1 },
		Decelerate = { 0.1, 0.9, 0.2, 1 },
		Accelerate = { 0.9, 0.1, 1, 0.2 },
		Overshoot = { 0.34, 1.56, 0.64, 1 },
		Anticipate = { 0.36, 0, 0.66, -0.56 },
	}

	local function BuildCoefficients(First, Second)
		local C = 3 * First
		local B = 3 * (Second - First) - C
		local A = 1 - C - B

		return A, B, C
	end

	local function Sample(A, B, C, Time)
		return ((A * Time + B) * Time + C) * Time
	end

	local function SampleDerivative(A, B, C, Time)
		return (3 * A * Time + 2 * B) * Time + C
	end

	function Bezier.New(TargetValue, Options)
		assert(TargetValue ~= nil, "Missing argument #1: TargetValue")

		Options = Options or {}

		local Curve = Options.Curve or "Ease"
		if typeof(Curve) == "string" then
			Curve = assert(Bezier.Curves[Curve], "Unknown bezier curve: " .. Curve)
		end

		local AX, BX, CX = BuildCoefficients(Curve[1], Curve[3])
		local AY, BY, CY = BuildCoefficients(Curve[2], Curve[4])

		return setmetatable({
			TargetValue = TargetValue,
			Duration = Options.Duration or 0.3,
			Coefficients = { AX, BX, CX, AY, BY, CY },
			Elapsed = 0,
			Origin = nil,
		}, Bezier)
	end

	function Bezier:SolveTime(X)
		local AX, BX, CX = self.Coefficients[1], self.Coefficients[2], self.Coefficients[3]
		local Time = X

		for _ = 1, 8 do
			local Difference = Sample(AX, BX, CX, Time) - X
			if math.abs(Difference) < 1e-5 then
				return Time
			end

			local Slope = SampleDerivative(AX, BX, CX, Time)
			if math.abs(Slope) < 1e-6 then
				break
			end

			Time = Time - Difference / Slope
		end

		local Low = 0
		local High = 1
		Time = X

		for _ = 1, 24 do
			local Value = Sample(AX, BX, CX, Time)
			if math.abs(Value - X) < 1e-5 then
				return Time
			end

			if X > Value then
				Low = Time
			else
				High = Time
			end

			Time = (Low + High) / 2
		end

		return Time
	end

	function Bezier:Ease(Alpha)
		local Time = self:SolveTime(Alpha)
		local AY, BY, CY = self.Coefficients[4], self.Coefficients[5], self.Coefficients[6]

		return Sample(AY, BY, CY, Time)
	end

	function Bezier:Step(State, DeltaTime)
		if self.Origin == nil then
			self.Origin = State.Value
		end

		self.Elapsed = self.Elapsed + DeltaTime

		local Alpha = self.Duration > 0 and math.clamp(self.Elapsed / self.Duration, 0, 1) or 1

		if Alpha >= 1 then
			return {
				Complete = true,
				Value = self.TargetValue,
				Velocity = 0,
			}
		end

		local Value = self.Origin + (self.TargetValue - self.Origin) * self:Ease(Alpha)
		local Velocity = DeltaTime > 0 and (Value - State.Value) / DeltaTime or 0

		return {
			Complete = false,
			Value = Value,
			Velocity = Velocity,
		}
	end

	function Bezier:GetTarget()
		return self.TargetValue
	end

	return Bezier
end)

Define("Flipper.Decay", function()
	local Decay = {}
	Decay.__index = Decay

	function Decay.New(InitialVelocity, Options)
		assert(typeof(InitialVelocity) == "number", "Missing argument #1: InitialVelocity")

		Options = Options or {}

		return setmetatable({
			InitialVelocity = InitialVelocity,
			CurrentVelocity = nil,
			Friction = Options.Friction or 5,
			Threshold = Options.Threshold or 1,
			Minimum = Options.Minimum or Options.Min,
			Maximum = Options.Maximum or Options.Max,
		}, Decay)
	end

	function Decay:Step(State, DeltaTime)
		local Velocity = self.CurrentVelocity or self.InitialVelocity
		local Falloff = math.exp(-self.Friction * DeltaTime)

		local Travel = Velocity * (1 - Falloff) / self.Friction
		local Value = State.Value + Travel
		local NextVelocity = Velocity * Falloff

		local HitBound = false

		if self.Minimum and Value <= self.Minimum then
			Value = self.Minimum
			HitBound = true
		elseif self.Maximum and Value >= self.Maximum then
			Value = self.Maximum
			HitBound = true
		end

		self.CurrentVelocity = NextVelocity

		if HitBound or math.abs(NextVelocity) < self.Threshold then
			return {
				Complete = true,
				Value = Value,
				Velocity = 0,
			}
		end

		return {
			Complete = false,
			Value = Value,
			Velocity = NextVelocity,
		}
	end

	function Decay:GetTarget()
		return nil
	end

	return Decay
end)

Define("Flipper.Delay", function()
	local Delay = {}
	Delay.__index = Delay

	function Delay.New(Seconds, Goal)
		assert(typeof(Seconds) == "number", "Missing argument #1: Seconds")
		assert(typeof(Goal) == "table" and Goal.Step, "Missing argument #2: Goal")

		return setmetatable({
			Remaining = Seconds,
			Goal = Goal,
		}, Delay)
	end

	function Delay:Step(State, DeltaTime)
		if self.Remaining > 0 then
			self.Remaining = self.Remaining - DeltaTime

			if self.Remaining > 0 then
				return {
					Complete = false,
					Value = State.Value,
					Velocity = State.Velocity or 0,
				}
			end

			DeltaTime = -self.Remaining
			self.Remaining = 0
		end

		return self.Goal:Step(State, DeltaTime)
	end

	function Delay:GetTarget()
		return self.Goal.GetTarget and self.Goal:GetTarget() or nil
	end

	return Delay
end)

Define("Flipper.Sequence", function()
	local Sequence = {}
	Sequence.__index = Sequence

	function Sequence.New(Goals)
		assert(typeof(Goals) == "table" and #Goals > 0, "Sequence requires a non-empty list of goals")

		return setmetatable({
			Goals = Goals,
			Index = 1,
		}, Sequence)
	end

	function Sequence:Step(State, DeltaTime)
		local NewState = self.Goals[self.Index]:Step(State, DeltaTime)

		if NewState.Complete and self.Index < #self.Goals then
			self.Index = self.Index + 1
			NewState.Complete = false
		end

		return NewState
	end

	function Sequence:GetTarget()
		local Last = self.Goals[#self.Goals]
		return Last.GetTarget and Last:GetTarget() or nil
	end

	return Sequence
end)

Define("Flipper.Loop", function()
	local BaseMotor, Spring = Require("Flipper.BaseMotor", "Flipper.Spring")

	local Loop = setmetatable({}, BaseMotor)
	Loop.__index = Loop

	function Loop.New(Options)
		Options = Options or {}

		local self = setmetatable(BaseMotor.New(Options), Loop)

		self.Period = Options.Period or 1
		self.Acceleration = Options.Acceleration or 3
		self.SettleFrequency = Options.SettleFrequency or 1.2
		self.EnvelopeFrequency = Options.EnvelopeFrequency or 2.2
		self.Factor = 0
		self.TargetFactor = 0
		self.TargetEnvelope = 0
		self.EnvelopeState = { Complete = true, Value = 0, Velocity = 0 }
		self.EnvelopeGoal = Spring.New(0, { Frequency = self.EnvelopeFrequency, DampingRatio = 1, Threshold = 0.0005 })
		self.Settling = false
		self.Settled = true
		self.Tracks = {}
		self.Order = {}

		if Options.Speed then
			self:AddTrack("Main", Options.Speed, self.Period)
		end

		return self
	end

	function Loop:AddTrack(Name, Rate, Period)
		assert(typeof(Name) == "string", "AddTrack expects a track name")

		local Track = self.Tracks[Name]

		if Track then
			Track.Rate = Rate or Track.Rate
			Track.Period = Period or Track.Period

			return self
		end

		Track = {
			Name = Name,
			Rate = Rate or 1,
			Period = Period or self.Period,
			Position = 0,
			State = nil,
			Goal = nil,
			Done = true,
		}

		self.Tracks[Name] = Track
		table.insert(self.Order, Track)

		return self
	end

	function Loop:SetRate(Name, Rate)
		local Track = self.Tracks[Name]

		if Track and typeof(Rate) == "number" then
			Track.Rate = Rate
		end
	end

	function Loop:GetPhase(Name)
		local Track = Name and self.Tracks[Name] or self.Order[1]

		return Track and Track.Position or 0
	end

	function Loop:GetAlpha(Name)
		local Track = Name and self.Tracks[Name] or self.Order[1]

		return Track and Track.Position / Track.Period or 0
	end

	function Loop:GetValue()
		return self:GetPhase()
	end

	function Loop:GetEnvelope()
		return self.EnvelopeState.Value
	end

	function Loop:GetFactor()
		return self.Factor
	end

	function Loop:IsSettling()
		return self.Settling
	end

	function Loop:IsComplete()
		return self.Settled
	end

	function Loop:SetEnvelopeTarget(Target)
		self.TargetEnvelope = Target
		self.EnvelopeGoal = Spring.New(Target, {
			Frequency = self.EnvelopeFrequency,
			DampingRatio = 1,
			Threshold = 0.0005,
		})
	end

	function Loop:Play(Instant)
		if self.Destroyed then
			return
		end

		if not self.Settled and not self.Settling and self.TargetEnvelope == 1 and not Instant then
			return
		end

		local First = self.Order[1]

		if self.Settling and First and First.State and First.Rate ~= 0 then
			self.Factor = math.clamp(First.State.Velocity / First.Rate, 0, 1)
		end

		self.Settling = false
		self.Settled = false
		self.TargetFactor = 1

		self:SetEnvelopeTarget(1)

		if Instant then
			self.Factor = 1
			self.EnvelopeState = { Complete = true, Value = 1, Velocity = 0 }
		end

		self:Start()
	end

	function Loop:Settle()
		if self.Destroyed or self.Settling or self.Settled then
			return
		end

		self.Settling = true
		self.TargetFactor = 0

		self:SetEnvelopeTarget(0)

		for _, Track in ipairs(self.Order) do
			local Remaining = Track.Period - Track.Position

			if Remaining < Track.Period * 0.15 then
				Remaining = Remaining + Track.Period
			end

			Track.State = {
				Complete = false,
				Value = Track.Position,
				Velocity = Track.Rate * self.Factor,
			}
			Track.Goal = Spring.New(Track.Position + Remaining, {
				Frequency = self.SettleFrequency,
				DampingRatio = 1,
				Threshold = Track.Period * 0.0005,
			})
			Track.Done = false
		end

		self:Start()
	end

	function Loop:Reset()
		for _, Track in ipairs(self.Order) do
			Track.Position = 0
			Track.Done = true
		end

		self.Factor = 0
		self.Settling = false
		self.Settled = true
		self.TargetFactor = 0
		self.TargetEnvelope = 0
		self.EnvelopeState = { Complete = true, Value = 0, Velocity = 0 }

		self:Stop()
		self.OnStepSignal:Fire(self:GetValue(), 0)
	end

	function Loop:Step(DeltaTime)
		local Envelope = self.EnvelopeGoal:Step(self.EnvelopeState, DeltaTime)

		self.EnvelopeState = Envelope

		if self.Settling then
			local AllDone = true

			for _, Track in ipairs(self.Order) do
				if not Track.Done then
					local Next = Track.Goal:Step(Track.State, DeltaTime)

					Track.State = Next

					if Next.Complete then
						Track.Done = true
						Track.Position = 0
					else
						Track.Position = Next.Value % Track.Period
						AllDone = false
					end
				end
			end

			if AllDone and Envelope.Complete then
				self.Settling = false
				self.Settled = true
				self.Factor = 0

				self:Stop()
				self.OnStepSignal:Fire(self:GetValue(), DeltaTime)
				self.OnCompleteSignal:Fire()

				return true
			end
		else
			local Blend = 1 - math.exp(-self.Acceleration * DeltaTime)

			self.Factor = self.Factor + (self.TargetFactor - self.Factor) * Blend

			for _, Track in ipairs(self.Order) do
				Track.Position = (Track.Position + Track.Rate * self.Factor * DeltaTime) % Track.Period
			end
		end

		self.OnStepSignal:Fire(self:GetValue(), DeltaTime)

		return false
	end

	function Loop:__tostring()
		return "Motor(Loop)"
	end

	return Loop
end)

Define("Flipper.Fader", function()
	local SingleMotor, Spring = Require("Flipper.SingleMotor", "Flipper.Spring")

	local Fader = setmetatable({}, SingleMotor)
	Fader.__index = Fader

	function Fader.New(InitialValue, Options)
		Options = Options or {}

		local self = setmetatable(SingleMotor.New(InitialValue or 0, true, Options), Fader)

		self.Minimum = Options.Minimum or 0
		self.Maximum = Options.Maximum or 1
		self.Frequency = Options.Frequency or 2.2
		self.DampingRatio = Options.DampingRatio or 1
		self.Target = math.clamp(InitialValue or 0, self.Minimum, self.Maximum)

		return self
	end

	function Fader:SetTarget(Value, Overrides)
		assert(typeof(Value) == "number", "SetTarget expects a number")

		Overrides = Overrides or {}

		local Minimum = self.Minimum
		local Maximum = self.Maximum

		Value = math.clamp(Value, Minimum, Maximum)
		self.Target = Value

		local Goal = Spring.New(Value, {
			Frequency = Overrides.Frequency or self.Frequency,
			DampingRatio = Overrides.DampingRatio or self.DampingRatio,
			Threshold = Overrides.Threshold or 0.001,
		})

		local Inner = Goal.Step

		Goal.Step = function(Self, State, DeltaTime)
			local Next = Inner(Self, State, DeltaTime)

			if Next.Value < Minimum then
				Next.Value = Minimum
				Next.Velocity = 0
			elseif Next.Value > Maximum then
				Next.Value = Maximum
				Next.Velocity = 0
			end

			return Next
		end

		self:SetGoal(Goal)
	end

	function Fader:Toggle(State, Overrides)
		self:SetTarget(State and self.Maximum or self.Minimum, Overrides)
	end

	function Fader:GetProgress()
		local Range = self.Maximum - self.Minimum

		if Range <= 0 then
			return 0
		end

		return (self.State.Value - self.Minimum) / Range
	end

	function Fader:__tostring()
		return "Motor(Fader)"
	end

	return Fader
end)

Define("Flipper.Stagger", function()
	local Signal, ValueMotor, Spring, Delay = Require("Flipper.Signal", "Flipper.ValueMotor", "Flipper.Spring", "Flipper.Delay")

	local Stagger = {}

	local Orders = {
		Forward = function(Index)
			return Index - 1
		end,
		Reverse = function(Index, Count)
			return Count - Index
		end,
		Center = function(Index, Count)
			return math.abs(Index - (Count + 1) / 2)
		end,
		Edges = function(Index, Count)
			return (Count - 1) / 2 - math.abs(Index - (Count + 1) / 2)
		end,
	}

	Stagger.Orders = Orders

	function Stagger.Run(Targets, Property, Value, Options)
		assert(typeof(Targets) == "table", "Run expects a list of instances")
		assert(typeof(Property) == "string", "Run expects a property name")

		Options = Options or {}

		local Interval = Options.Interval or 0.04
		local MaxDelay = Options.MaxDelay or 0.6
		local Resolver = Orders[Options.Order] or Orders.Forward
		local GoalSource = Options.GoalSource or "Fluent"
		local Count = #Targets

		local Handle = {
			Motors = {},
			Pending = 0,
			Cancelled = false,
			OnCompleteSignal = Signal.New(),
		}

		local function Finish(Motor, Binding)
			Binding:Disconnect()
			Motor:Destroy()

			Handle.Pending = Handle.Pending - 1

			if Handle.Pending <= 0 then
				Handle.OnCompleteSignal:Fire()
			end
		end

		for Index, Target in ipairs(Targets) do
			if typeof(Target) == "Instance" then
				local Offset = math.min(Resolver(Index, Count) * Interval, MaxDelay)
				local Goal = Value

				if typeof(Value) == "function" then
					Goal = Value(Target, Index)
				end

				if Options.From ~= nil then
					Target[Property] = Options.From
				end

				local Motor = ValueMotor.New(Target[Property], true)
				local Binding = Motor:Bind(Target, Property)

				Handle.Pending = Handle.Pending + 1
				table.insert(Handle.Motors, Motor)

				Motor:OnComplete(function()
					Finish(Motor, Binding)
				end)

				Motor:SetGoal(Goal, function(TargetValue)
					local Inner

					if typeof(GoalSource) == "string" then
						Inner = Spring.FromPreset(GoalSource, TargetValue, Options.GoalOptions)
					elseif typeof(GoalSource) == "table" and GoalSource.New then
						Inner = GoalSource.New(TargetValue, Options.GoalOptions)
					else
						Inner = GoalSource(TargetValue)
					end

					return Delay.New(Offset, Inner)
				end)
			end
		end

		function Handle:Cancel()
			if self.Cancelled then
				return
			end

			self.Cancelled = true

			for _, Motor in ipairs(self.Motors) do
				Motor:Stop()
			end

			self.OnCompleteSignal:Fire()
		end

		function Handle:Wait()
			if self.Pending <= 0 or self.Cancelled then
				return
			end

			self.OnCompleteSignal:Wait()
		end

		function Handle:IsComplete()
			return self.Pending <= 0 or self.Cancelled
		end

		if Handle.Pending == 0 then
			Handle.OnCompleteSignal:Fire()
		end

		return Handle
	end

	return Stagger
end)

Define("Flipper.Rig", function()
	local Signal, ValueMotor = Require("Flipper.Signal", "Flipper.ValueMotor")

	local Rig = {}
	Rig.__index = Rig

	local function Resolve(Entry)
		if typeof(Entry) == "table" then
			return Entry.Value, Entry.Goal, Entry.Options
		end

		return Entry
	end

	function Rig.New(Target, States, Options)
		assert(typeof(Target) == "Instance", "Rig.New expects an Instance")
		assert(typeof(States) == "table", "Rig.New expects a state table")

		Options = Options or {}

		local self = setmetatable({
			Target = Target,
			States = States,
			Current = nil,
			Motors = {},
			GoalSource = Options.GoalSource or "Fluent",
			GoalOptions = Options.GoalOptions,
			Changed = Signal.New(),
			Destroyed = false,
		}, Rig)

		Target.Destroying:Once(function()
			self:Destroy()
		end)

		if Options.Initial and States[Options.Initial] then
			self:Snap(Options.Initial)
		end

		return self
	end

	function Rig:GetMotor(Property)
		local Cached = self.Motors[Property]

		if Cached then
			return Cached.Motor
		end

		local Motor = ValueMotor.New(self.Target[Property], true)

		self.Motors[Property] = {
			Motor = Motor,
			Binding = Motor:Bind(self.Target, Property),
		}

		return Motor
	end

	function Rig:Set(Name, GoalSource, GoalOptions)
		if self.Destroyed then
			return
		end

		local State = assert(self.States[Name], "Unknown rig state: " .. tostring(Name))

		if self.Current == Name then
			return
		end

		self.Current = Name

		for Property, Entry in pairs(State) do
			local Value, Goal, Options = Resolve(Entry)

			self:GetMotor(Property):SetGoal(
				Value,
				Goal or GoalSource or self.GoalSource,
				Options or GoalOptions or self.GoalOptions
			)
		end

		self.Changed:Fire(Name)
	end

	function Rig:Snap(Name)
		if self.Destroyed then
			return
		end

		local State = assert(self.States[Name], "Unknown rig state: " .. tostring(Name))

		self.Current = Name

		for Property, Entry in pairs(State) do
			local Value = Resolve(Entry)

			self:GetMotor(Property):Snap(Value)
		end

		self.Changed:Fire(Name)
	end

	function Rig:Get()
		return self.Current
	end

	function Rig:IsComplete()
		for _, Cached in pairs(self.Motors) do
			if not Cached.Motor:IsComplete() then
				return false
			end
		end

		return true
	end

	function Rig:Wait()
		for _, Cached in pairs(self.Motors) do
			Cached.Motor:Wait()
		end
	end

	function Rig:Destroy()
		if self.Destroyed then
			return
		end

		self.Destroyed = true

		for _, Cached in pairs(self.Motors) do
			Cached.Binding:Disconnect()
			Cached.Motor:Destroy()
		end

		table.clear(self.Motors)
		self.Changed:Destroy()
	end

	return Rig
end)

Define("Flipper", function()
	local Flipper = {}

	for _, Name in ipairs({
		"Signal",
		"Scheduler",
		"BaseMotor",
		"SingleMotor",
		"GroupMotor",
		"ValueMotor",
		"TimelineMotor",
		"Instant",
		"Linear",
		"Spring",
		"Tween",
		"Bezier",
		"Decay",
		"Delay",
		"Sequence",
		"Loop",
		"Fader",
		"Stagger",
		"Rig",
		"IsMotor",
	}) do
		Flipper[Name] = Require("Flipper." .. Name)
	end

	local Signal = Flipper.Signal
	local IsMotor = Flipper.IsMotor
	local ValueMotor = Flipper.ValueMotor

	local Classes = {
		Flipper.BaseMotor,
		Flipper.SingleMotor,
		Flipper.GroupMotor,
		Flipper.ValueMotor,
		Flipper.TimelineMotor,
		Flipper.Instant,
		Flipper.Linear,
		Flipper.Spring,
		Flipper.Tween,
		Flipper.Bezier,
		Flipper.Decay,
		Flipper.Delay,
		Flipper.Sequence,
		Flipper.Loop,
		Flipper.Fader,
		Flipper.Rig,
		Flipper.Signal,
	}

	local LegacyAliases = {
		New = "new",
		Step = "step",
		SetGoal = "setGoal",
		GetValue = "getValue",
		OnStep = "onStep",
		OnStart = "onStart",
		OnComplete = "onComplete",
		Start = "start",
		Stop = "stop",
		Destroy = "destroy",
		Connect = "connect",
		Fire = "fire",
		Wait = "wait",
		Disconnect = "disconnect",
	}

	local MotorCache = setmetatable({}, { __mode = "k" })

	function Flipper.EnableLegacyApi()
		for _, Class in ipairs(Classes) do
			for Pascal, Camel in pairs(LegacyAliases) do
				if rawget(Class, Pascal) then
					Class[Camel] = Class[Pascal]
				end
			end
		end

		Signal.Connection.disconnect = Signal.Connection.Disconnect
		Flipper.isMotor = IsMotor

		return Flipper
	end

	function Flipper.Animate(Target, Property, Value, GoalSource, Options)
		assert(typeof(Target) == "Instance", "Animate expects an Instance")

		local Properties = MotorCache[Target]

		if not Properties then
			Properties = {}
			MotorCache[Target] = Properties

			Target.Destroying:Once(function()
				for _, CachedMotor in pairs(Properties) do
					CachedMotor.Motor:Destroy()
					CachedMotor.Binding:Disconnect()
				end

				MotorCache[Target] = nil
			end)
		end

		local Cached = Properties[Property]

		if not Cached then
			local Motor = ValueMotor.New(Target[Property], true)
			Cached = {
				Motor = Motor,
				Binding = Motor:Bind(Target, Property),
			}
			Properties[Property] = Cached
		end

		Cached.Motor:SetGoal(Value, GoalSource, Options)

		return Cached.Motor
	end

	function Flipper.Snap(Target, Property, Value)
		local Properties = MotorCache[Target]
		local Cached = Properties and Properties[Property]

		if Cached then
			Cached.Motor:Snap(Value)
		else
			Target[Property] = Value
		end
	end

	return Flipper
end)

local Flipper = Require("Flipper")

Define("Creator", function()
	local Flipper = Require("Flipper")

	local Creator
	local Scope = {}
	Scope.__index = Scope

	function Scope.New()
		return setmetatable({
			Items = {},
			Destroyed = false,
		}, Scope)
	end

	local function DestroyItem(Item)
		local ItemType = typeof(Item)

		if ItemType == "RBXScriptConnection" then
			Item:Disconnect()
		elseif ItemType == "Instance" then
			Item:Destroy()
		elseif ItemType == "function" then
			pcall(Item)
		elseif ItemType == "thread" then
			pcall(task.cancel, Item)
		elseif ItemType == "table" then
			if typeof(Item.Destroy) == "function" then
				pcall(Item.Destroy, Item)
			elseif typeof(Item.Disconnect) == "function" then
				pcall(Item.Disconnect, Item)
			end
		end
	end

	function Scope:Add(Item)
		if self.Destroyed then
			DestroyItem(Item)
			return Item
		end

		table.insert(self.Items, Item)

		return Item
	end

	function Scope:Connect(Event, Handler)
		return self:Add(Event:Connect(Handler))
	end

	function Scope:Spawn(Function, ...)
		return self:Add(task.spawn(Function, ...))
	end

	function Scope:Remove(Item)
		local Index = table.find(self.Items, Item)

		if Index then
			table.remove(self.Items, Index)
		end

		DestroyItem(Item)
	end

	function Scope:Child()
		return self:Add(Scope.New())
	end

	function Scope:Clear()
		for Index = #self.Items, 1, -1 do
			local Item = table.remove(self.Items, Index)
			DestroyItem(Item)
		end
	end

	function Scope:Destroy()
		self:Clear()
		self.Destroyed = true
	end

	local State = {}
	State.__index = State

	function State.New(Initial)
		return setmetatable({
			Value = Initial,
			Changed = Flipper.Signal.New(),
		}, State)
	end

	function State:Get()
		return self.Value
	end

	function State:Set(Value)
		if self.Value == Value then
			return
		end

		local Previous = self.Value
		self.Value = Value
		self.Changed:Fire(Value, Previous)
	end

	function State:Update(Function)
		self:Set(Function(self.Value))
	end

	function State:Subscribe(Handler, CallNow)
		if CallNow then
			Handler(self.Value, nil)
		end

		return self.Changed:Connect(Handler)
	end

	function State:Bind(Target, Property, Transform)
		local function Apply(Value)
			Target[Property] = Transform and Transform(Value) or Value
		end

		Apply(self.Value)

		return self.Changed:Connect(Apply)
	end

	function State:Map(Transform)
		local Derived = State.New(Transform(self.Value))

		Derived.Source = self.Changed:Connect(function(Value)
			Derived:Set(Transform(Value))
		end)

		return Derived
	end

	function State:Destroy()
		if self.Source then
			self.Source:Disconnect()
		end

		self.Changed:Destroy()
	end

	local Guard = {
		Locks = {},
		Priorities = { Low = 1, Normal = 2, High = 3, Modal = 4 },
	}

	local Lock = {}
	Lock.__index = Lock

	local PointerTypes = {
		[Enum.UserInputType.MouseButton1] = true,
		[Enum.UserInputType.MouseButton2] = true,
		[Enum.UserInputType.MouseButton3] = true,
		[Enum.UserInputType.MouseMovement] = true,
		[Enum.UserInputType.Touch] = true,
	}

	function Guard.ChannelOf(Input)
		local Type = Input.UserInputType

		if PointerTypes[Type] then
			return "Pointer"
		elseif Type == Enum.UserInputType.Keyboard then
			return "Keyboard"
		elseif Type == Enum.UserInputType.MouseWheel then
			return "Wheel"
		end

		return "Other"
	end

	local function ResolvePriority(Value)
		if typeof(Value) == "number" then
			return Value
		end

		return Guard.Priorities[Value] or Guard.Priorities.Normal
	end

	function Lock:Release(Reason)
		if self.IsRelease then
			return
		end

		self.IsRelease = true
		self.Reason = Reason or "Released"

		if Guard.Locks[self.Channel] == self then
			Guard.Locks[self.Channel] = nil
		end

		for _, Connection in ipairs(self.Connections) do
			Connection:Disconnect()
		end

		table.clear(self.Connections)

		for _, Callback in ipairs(self.Callbacks) do
			pcall(Callback, self.Reason)
		end

		table.clear(self.Callbacks)
	end

	function Lock:OnRelease(Callback)
		if self.IsRelease then
			pcall(Callback, self.Reason)
		else
			table.insert(self.Callbacks, Callback)
		end

		return self
	end

	function Lock:Connect(Event, Callback)
		local Connection = Event:Connect(Callback)

		if self.IsRelease then
			Connection:Disconnect()
		else
			table.insert(self.Connections, Connection)
		end

		return Connection
	end

	function Lock:Owns(Input)
		return not self.IsRelease and (self.Input == nil or self.Input == Input)
	end

	function Guard.Acquire(Owner, Options)
		Options = Options or {}

		local Channel = Options.Channel or "Pointer"
		local Priority = ResolvePriority(Options.Priority)
		local Current = Guard.Locks[Channel]

		if Current and not Current.IsRelease then
			if Current.Owner == Owner then
				return Current
			end

			if Priority <= Current.Priority then
				return nil
			end

			Current:Release("Preempted")
		end

		local NewLock = setmetatable({
			Owner = Owner,
			Channel = Channel,
			Priority = Priority,
			Input = Options.Input,
			IsRelease = false,
			Reason = nil,
			Connections = {},
			Callbacks = {},
		}, Lock)

		Guard.Locks[Channel] = NewLock

		return NewLock
	end

	function Guard.Release(Owner, Channel)
		for Name, Held in pairs(Guard.Locks) do
			if Held.Owner == Owner and (Channel == nil or Channel == Name) then
				Held:Release("Released")
			end
		end
	end

	function Guard.ReleaseAll(Reason)
		for _, Held in pairs(table.clone(Guard.Locks)) do
			Held:Release(Reason or "Destroyed")
		end
	end

	function Guard.Current(Channel)
		local Held = Guard.Locks[Channel or "Pointer"]

		if Held and not Held.IsRelease then
			return Held
		end

		return nil
	end

	function Guard.IsBusy(Owner, Channel)
		local Held = Guard.Current(Channel)

		return Held ~= nil and Held.Owner ~= Owner
	end

	function Guard.IsReleased(Held)
		return Held == nil or Held.IsRelease
	end

	function Guard.Typing()
		return UserInputService:GetFocusedTextBox() ~= nil
	end

	function Guard.Allows(Input, Owner)
		return not Guard.IsBusy(Owner, Guard.ChannelOf(Input))
	end

	function Guard.Bind(Event, Callback, Options)
		Options = Options or {}

		return Creator.AddSignal(Event, function(Input, Processed)
			if not Guard.Allows(Input, Options.Owner) then
				return
			end

			if Guard.ChannelOf(Input) == "Keyboard" and not Options.AllowTyping and Guard.Typing() then
				return
			end

			Callback(Input, Processed)
		end)
	end

	function Guard.Drag(Target, Handlers)
		local Owner = Handlers.Owner or Target

		return Creator.AddSignal(Target.InputBegan, function(Input)
			local Type = Input.UserInputType

			if Type ~= Enum.UserInputType.MouseButton1 and Type ~= Enum.UserInputType.Touch then
				return
			end

			if Handlers.Filter and not Handlers.Filter(Input) then
				return
			end

			local Held = Guard.Acquire(Owner, {
				Channel = "Pointer",
				Priority = Handlers.Priority,
				Input = Input,
			})

			if not Held then
				return
			end

			local IsTouch = Type == Enum.UserInputType.Touch
			local Frozen = {}

			for _, Scroller in ipairs(Handlers.Freeze or {}) do
				if typeof(Scroller) == "Instance" and Scroller:IsA("ScrollingFrame") and Scroller.ScrollingEnabled then
					Scroller.ScrollingEnabled = false
					table.insert(Frozen, Scroller)
				end
			end

			Held:OnRelease(function(Reason)
				for _, Scroller in ipairs(Frozen) do
					Scroller.ScrollingEnabled = true
				end

				if Handlers.Ended then
					Handlers.Ended(Reason)
				end
			end)

			Held:Connect(UserInputService.InputChanged, function(Changed)
				if IsTouch then
					if Changed == Input then
						Handlers.Update(Vector2.new(Changed.Position.X, Changed.Position.Y))
					end
				elseif Changed.UserInputType == Enum.UserInputType.MouseMovement then
					Handlers.Update(Vector2.new(Changed.Position.X, Changed.Position.Y))
				end
			end)

			Held:Connect(UserInputService.InputEnded, function(Ended)
				if Ended == Input or (not IsTouch and Ended.UserInputType == Type) then
					Held:Release("Ended")
				end
			end)

			Held:Connect(UserInputService.WindowFocusReleased, function()
				Held:Release("FocusLost")
			end)

			Held:Connect(Target.Destroying, function()
				Held:Release("Destroyed")
			end)

			if Handlers.Began then
				Handlers.Began(Vector2.new(Input.Position.X, Input.Position.Y))
			end

			Handlers.Update(Vector2.new(Input.Position.X, Input.Position.Y))
		end)
	end

	function Guard.Slider(Target, Handlers)
		local Owner = Handlers.Owner or Target

		return Creator.AddSignal(Target.InputBegan, function(Input)
			local Type = Input.UserInputType

			if Type ~= Enum.UserInputType.MouseButton1 and Type ~= Enum.UserInputType.Touch then
				return
			end

			if Guard.Current() or (Handlers.Filter and not Handlers.Filter(Input)) then
				return
			end

			local Held = Guard.Acquire(Owner, {
				Channel = "Pointer",
				Priority = Handlers.Priority,
				Input = Input,
			})

			if not Held then
				return
			end

			local IsTouch = Type == Enum.UserInputType.Touch
			local Threshold = IsTouch and (Handlers.TouchThreshold or 7) or (Handlers.MouseThreshold or 3)
			local Origin = Vector2.new(Input.Position.X, Input.Position.Y)
			local IsVertical = Handlers.Axis == "Y"
			local Anchor = nil
			local Frozen = {}

			Held:OnRelease(function(Reason)
				for _, Scroller in ipairs(Frozen) do
					Scroller.ScrollingEnabled = true
				end

				if Handlers.Ended then
					Handlers.Ended(Reason)
				end
			end)

			Held:Connect(UserInputService.InputChanged, function(Changed)
				if IsTouch then
					if Changed ~= Input then
						return
					end
				elseif Changed.UserInputType ~= Enum.UserInputType.MouseMovement then
					return
				end

				local Position = Vector2.new(Changed.Position.X, Changed.Position.Y)

				if not Anchor then
					local Travel = Position - Origin
					local Along = math.abs(IsVertical and Travel.Y or Travel.X)
					local Across = math.abs(IsVertical and Travel.X or Travel.Y)

					if IsTouch and not IsVertical and Across >= Threshold and Across > Along then
						Held:Release("Scrolled")
						return
					end

					if Along < Threshold or (IsTouch and Along < Across) then
						return
					end

					Anchor = IsVertical and Position.Y or Position.X

					for _, Scroller in ipairs(Handlers.Freeze or {}) do
						if typeof(Scroller) == "Instance" and Scroller:IsA("ScrollingFrame") and Scroller.ScrollingEnabled then
							Scroller.ScrollingEnabled = false
							table.insert(Frozen, Scroller)
						end
					end

					if Handlers.Began then
						Handlers.Began()
					end
				end

				Handlers.Update((IsVertical and Position.Y or Position.X) - Anchor)
			end)

			Held:Connect(UserInputService.InputEnded, function(Ended)
				if Ended == Input or (not IsTouch and Ended.UserInputType == Type) then
					Held:Release("Ended")
				end
			end)

			Held:Connect(UserInputService.WindowFocusReleased, function()
				Held:Release("FocusLost")
			end)

			Held:Connect(Target.Destroying, function()
				Held:Release("Destroyed")
			end)

			if Handlers.Pressed then
				Handlers.Pressed()
			end
		end)
	end

	local GradientAnimator = {
		Entries = {},
		Connection = nil,
		Theme = nil,
		Root = nil,
		Active = nil,
		Params = nil,
		Paint = nil,
		Band = nil,
		BandBlend = -1,
		BandWidth = -1,
		Blend = 0,
		Raw = 0,
		Target = 0,
		FadeSpeed = 2.4,
		Resetting = false,
		Loop = nil,
		Binding = nil,
		Animated = false,
		Tuning = {
			Speed = 1,
			Rotation = 1,
			Glow = 1,
			Pulse = 1,
			Motion = 1,
		},
		Ready = false,
		Samples = 19,
		StaticRotation = 55,
		Tracks = {
			Flow = 0.16,
			Wave = 0.09,
			Sweep = 0.2,
			Counter = 0.13,
			Sway = 0.0715,
			Breath = 0.2228,
		},
	}

	local function Sample(Sequence, Time)
		local Keys = Sequence.Keypoints

		if Time <= Keys[1].Time then
			return Keys[1].Value
		end

		for Index = 2, #Keys do
			local Next = Keys[Index]

			if Time <= Next.Time then
				local Previous = Keys[Index - 1]
				local Alpha = (Time - Previous.Time) / math.max(Next.Time - Previous.Time, 1e-6)

				return Previous.Value:Lerp(Next.Value, Alpha)
			end
		end

		return Keys[#Keys].Value
	end

	local function Smooth(Alpha)
		return Alpha * Alpha * (3 - 2 * Alpha)
	end

	local function PingPong(Value)
		return 0.5 - 0.5 * math.cos(Value * math.pi * 2)
	end

	local function Bump(Distance, Width)
		local Ratio = Distance / Width

		return math.exp(-Ratio * Ratio)
	end

	local function Resolve(Theme)
		local Shine = Theme.Shine or {}
		local Enabled = Theme.ShineEnabled == true
		local Static = Theme.AcrylicGradient
		local Palette = Enabled and Shine.ColorSequence or Static
		local Mid = Sample(Palette, 0.5)

		return {
			Static = Static,
			Palette = Palette,
			Enabled = Enabled,
			Speed = (Shine.Speed or 0.5) * GradientAnimator.Tuning.Speed,
			Rotation = (Shine.RotationSpeed or 25) * GradientAnimator.Tuning.Rotation,
			Base = Theme.AcrylicRotation or GradientAnimator.StaticRotation,
			Highlight = Shine.Highlight or Mid:Lerp(Color3.new(1, 1, 1), 0.3),
			Depth = Shine.Depth or Sample(Palette, 0),
			Intensity = Enabled and math.min((Shine.Intensity or 0.4) * GradientAnimator.Tuning.Glow, 1) or 0,
			Width = math.max(Shine.Width or 0.22, 0.05),
			Breathe = Enabled and (Shine.Breathe or 0.12) * GradientAnimator.Tuning.Pulse or 0,
			SwayAngle = (Shine.Sway or 16) * GradientAnimator.Tuning.Motion,
			Stroke = Enabled and Theme.StrokeShine == true,
			StrokeColor = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Accent),
				ColorSequenceKeypoint.new(0.5, Shine.Highlight or Mid:Lerp(Color3.new(1, 1, 1), 0.3)),
				ColorSequenceKeypoint.new(1, Theme.Accent),
			}),
		}
	end

	local function Compose()
		local Params = GradientAnimator.Params
		local Loop = GradientAnimator.Loop
		local Blend = GradientAnimator.Blend

		if Blend <= 0 or not Loop then
			return Params.Static
		end

		local Flow = Loop:GetAlpha("Flow")
		local Wave = Loop:GetAlpha("Wave")
		local Primary = -0.3 + PingPong(Loop:GetAlpha("Sweep")) * 1.6
		local Secondary = 1.3 - PingPong(Loop:GetAlpha("Counter")) * 1.6
		local Breath = PingPong(Loop:GetAlpha("Breath"))
		local Points = {}

		for Index = 0, GradientAnimator.Samples do
			local Time = Index / GradientAnimator.Samples
			local Lead = Sample(Params.Palette, PingPong(Time * 0.5 - Flow))
			local Trail = Sample(Params.Palette, PingPong(Time * 0.8 + Wave))
			local Color = Lead:Lerp(Trail, 0.35)

			Color = Color:Lerp(Params.Depth, Breath * Params.Breathe)

			local Lift = math.min(
				Bump(Time - Primary, Params.Width) + Bump(Time - Secondary, Params.Width * 1.4) * 0.45,
				1
			)

			Color = Color:Lerp(Params.Highlight, Lift * Params.Intensity)

			Points[Index + 1] = ColorSequenceKeypoint.new(Time, Sample(Params.Static, Time):Lerp(Color, Blend))
		end

		return ColorSequence.new(Points)
	end

	local function Glint(Blend, Width)
		local Points = {}
		local Count = 16

		for Index = 0, Count do
			local Time = Index / Count
			local Offset = (Time - 0.5) / Width
			local Core = math.exp(-Offset * Offset)
			local Halo = math.exp(-Offset * Offset / 9)
			local Strength = math.clamp((Core * 0.9 + Halo * 0.1) * Blend, 0, 1)

			if Index == 0 or Index == Count then
				Strength = 0
			end

			Points[Index + 1] = NumberSequenceKeypoint.new(Time, 1 - Strength)
		end

		return NumberSequence.new(Points)
	end

	local function Discard()
		for _, Entry in ipairs(GradientAnimator.Entries) do
			if Entry.Kind == "Stroke" and Entry.Object.Parent then
				Entry.Object:Destroy()
			end
		end

		table.clear(GradientAnimator.Entries)
	end

	local Render

	local function Stop()
		if GradientAnimator.Binding then
			GradientAnimator.Binding:Disconnect()
			GradientAnimator.Binding = nil
		end

		if GradientAnimator.Loop then
			GradientAnimator.Loop:Destroy()
			GradientAnimator.Loop = nil
		end
	end

	function GradientAnimator.Clear()
		Stop()
		Discard()

		GradientAnimator.Theme = nil
		GradientAnimator.Root = nil
		GradientAnimator.Params = nil
		GradientAnimator.Paint = nil
		GradientAnimator.Band = nil
		GradientAnimator.BandBlend = -1
		GradientAnimator.BandWidth = -1
		GradientAnimator.Blend = 0
		GradientAnimator.Ready = false
	end

	function Render()
		local Params = GradientAnimator.Params
		local Loop = GradientAnimator.Loop

		if not Params then
			return
		end

		local Blend = GradientAnimator.Blend

		GradientAnimator.Paint = Compose()

		if GradientAnimator.BandBlend ~= Blend or GradientAnimator.BandWidth ~= Params.Width then
			GradientAnimator.BandBlend = Blend
			GradientAnimator.BandWidth = Params.Width
			GradientAnimator.Band = Glint(Blend, math.max(Params.Width * 0.7, 0.1))
		end

		local Sway = Loop and Loop:GetAlpha("Sway") or 0
		local Spin = Loop and Loop:GetAlpha("Spin") * 360 or 0
		local Angle = Params.Base
			+ (math.sin(Sway * math.pi * 4) * Params.SwayAngle + math.sin(Sway * math.pi * 2 + 1.3) * Params.SwayAngle * 0.5)
				* Blend

		for _, Entry in ipairs(GradientAnimator.Entries) do
			if Entry.Kind == "Paint" then
				Entry.Object.Color = GradientAnimator.Paint
				Entry.Object.Rotation = Angle
				Entry.Object.Offset = Vector2.zero
			else
				Entry.Gradient.Transparency = GradientAnimator.Band
				Entry.Gradient.Rotation = Spin
			end
		end
	end

	local function Step(_, DeltaTime)
		local Theme = GradientAnimator.Theme
		local Root = GradientAnimator.Root
		local Params = GradientAnimator.Params

		if not Theme or not Root or not Root.Parent or not Params then
			GradientAnimator.Clear()
			return
		end

		if GradientAnimator.Resetting then
			Render()
			return
		end

		if GradientAnimator.Active and not GradientAnimator.Active() then
			return
		end

		DeltaTime = math.min(DeltaTime or 0, 1 / 20)

		local Direction = GradientAnimator.Target > GradientAnimator.Blend and 1 or -1
		local Raw = math.clamp(GradientAnimator.Raw + Direction * DeltaTime * GradientAnimator.FadeSpeed, 0, 1)

		if (Direction == 1 and Raw > GradientAnimator.Target) or (Direction == -1 and Raw < GradientAnimator.Target) then
			Raw = GradientAnimator.Target
		end

		GradientAnimator.Raw = Raw
		GradientAnimator.Blend = Smooth(Raw)

		Render()

		if GradientAnimator.Target == 0 and Raw == 0 then
			GradientAnimator.Resetting = true
			GradientAnimator.Loop:Reset()
			GradientAnimator.Resetting = false
		end
	end

	local function Tune()
		local Loop = GradientAnimator.Loop
		local Params = GradientAnimator.Params

		if not Loop or not Params then
			return
		end

		for Name, Rate in pairs(GradientAnimator.Tracks) do
			Loop:SetRate(Name, Rate * Params.Speed)
		end

		Loop:SetRate("Spin", Params.Rotation * 2 / 360)
	end

	local function Start()
		if GradientAnimator.Loop then
			return
		end

		local Loop = Flipper.Loop.New({
			Period = 1,
			Acceleration = 2.4,
			SettleFrequency = 1.4,
			EnvelopeFrequency = 2.2,
		})

		for Name, Rate in pairs(GradientAnimator.Tracks) do
			Loop:AddTrack(Name, Rate, 1)
		end

		Loop:AddTrack("Spin", 0, 1)

		GradientAnimator.Loop = Loop
		GradientAnimator.Binding = Loop:OnStep(Step)

		Tune()
	end

	function GradientAnimator.Apply(Theme, Root, Options)
		Options = Options or {}

		local Animated = Options.Animated == true

		Discard()

		GradientAnimator.Theme = Theme
		GradientAnimator.Root = Root
		GradientAnimator.Active = Options.Active

		if not Theme or not Root then
			GradientAnimator.Params = nil
			Stop()
			return
		end

		local Params = Resolve(Theme)

		GradientAnimator.Params = Params
		GradientAnimator.BandBlend = -1

		Start()
		Tune()

		local Loop = GradientAnimator.Loop

		if not GradientAnimator.Ready then
			GradientAnimator.Ready = true
			GradientAnimator.Animated = Animated
			GradientAnimator.Raw = Animated and 1 or 0
			GradientAnimator.Blend = Smooth(GradientAnimator.Raw)
			GradientAnimator.Target = GradientAnimator.Raw

			if Animated then
				Loop:Play(true)
			end
		elseif Animated ~= GradientAnimator.Animated then
			GradientAnimator.SetAnimated(Animated)
		end

		for _, Object in ipairs(Root:GetDescendants()) do
			if Object:IsA("UIGradient") then
				local Data = Creator.Objects[Object]

				if Data and Data.Properties.Color == "AcrylicGradient" then
					table.insert(GradientAnimator.Entries, {
						Kind = "Paint",
						Object = Object,
					})
				end
			elseif Object:IsA("UIStroke") and Object.Name ~= "StrokeShine" and Params.Stroke then
				local Overlay = Instance.new("UIStroke")

				Overlay.Name = "StrokeShine"
				Overlay.Color = Color3.new(1, 1, 1)
				Overlay.Thickness = 1.5
				Overlay.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				Overlay.Parent = Object.Parent

				local Created = Instance.new("UIGradient")

				Created.Color = Params.StrokeColor
				Created.Parent = Overlay

				table.insert(GradientAnimator.Entries, {
					Kind = "Stroke",
					Object = Overlay,
					Gradient = Created,
				})
			end
		end

		Render()
	end

	function GradientAnimator.SetAnimated(Value)
		Value = Value == true

		GradientAnimator.Animated = Value

		local Loop = GradientAnimator.Loop

		if not Loop or not GradientAnimator.Theme then
			return
		end

		GradientAnimator.Target = Value and 1 or 0

		if Value and not Loop:IsRunning() then
			Loop:Play(true)
		end
	end

	function GradientAnimator.SetTuning(Key, Value)
		if GradientAnimator.Tuning[Key] == nil or type(Value) ~= "number" then
			return
		end

		GradientAnimator.Tuning[Key] = math.max(Value, 0)

		if GradientAnimator.Theme then
			GradientAnimator.Params = Resolve(GradientAnimator.Theme)
			GradientAnimator.BandBlend = -1

			Tune()
			Render()
		end
	end

	function GradientAnimator.IsAnimated()
		return GradientAnimator.Animated
	end

	local function ThemeColor(Theme, Key, Default)
		local Value = Creator.GetThemeProperty(Key, Theme)

		if typeof(Value) == "Color3" then
			return Value
		end

		if typeof(Value) == "ColorSequence" then
			return Value.Keypoints[1].Value
		end

		if typeof(Value) == "table" and typeof(Value.Color) == "ColorSequence" then
			return Value.Color.Keypoints[1].Value
		end

		return Default
	end

	local function IsDarkTheme(Theme)
		local Text = ThemeColor(Theme, "Text", Color3.new(1, 1, 1))

		return Text.R * 0.299 + Text.G * 0.587 + Text.B * 0.114 > 0.5
	end

	local function Tonal(Color, Theme)
		return Color:Lerp(ThemeColor(Theme, "AcrylicMain", Color3.fromRGB(40, 40, 40)), 0.78)
	end

	local function Readable(Color, Theme)
		return Color:Lerp(IsDarkTheme(Theme) and Color3.new(1, 1, 1) or Color3.new(0, 0, 0), 0.35)
	end

	local function OnColor(Theme, Key)
		local Color = ThemeColor(Theme, Key, Color3.new(1, 1, 1))
		local Brightness = Color.R * 0.299 + Color.G * 0.587 + Color.B * 0.114

		return Brightness > 0.6 and Color3.fromRGB(18, 18, 20) or Color3.new(1, 1, 1)
	end

	local function SoftColor(Theme, Key)
		return ThemeColor(Theme, Key, Color3.new(1, 1, 1)):Lerp(ThemeColor(Theme, "Text", Color3.new(1, 1, 1)), 0.45)
	end

	local DangerColor = Color3.fromRGB(209, 52, 56)
	local SuccessColor = Color3.fromRGB(34, 150, 78)
	local WarningColor = Color3.fromRGB(245, 176, 48)

	Creator = {
		Font = "rbxassetid://12187365364",
		FallbackFont = "rbxasset://fonts/families/GothamSSm.json",
		CanDraggable = true,
		UIScale = 1,
		AutoRichText = true,
		Library = nil,

		Theme = nil,
		Themes = {},
		ThemeFallbacks = {
			SearchHighlight = "Accent",
			Solid = 0,
			Clear = 1,
			Hover = "Text",
			HoverTransparency = 0.94,
			HoverAccent = "Accent",
			HoverAccentTransparency = 0.88,
			Pressed = "Text",
			PressedTransparency = 0.88,
			PressedAccent = "Accent",
			PressedAccentTransparency = 0.78,
			ShadowTransparency = 0.1,
			Selected = "Text",
			SelectedTransparency = 0.9,
			SelectedAccent = "Accent",
			SelectedAccentTransparency = 0.84,
			DangerPressedTransparency = 0.15,
			RowHoverTransparency = 0.91,
			RowPressedTransparency = 0.88,
			Divider = "Text",
			DividerTransparency = 0.92,
			TitleBarLineTransparency = 0.5,
			OnText = function(Theme)
				return OnColor(Theme, "Text")
			end,
			OnAccent = function(Theme)
				return OnColor(Theme, "Accent")
			end,
			OnDangerBackground = function(Theme)
				return OnColor(Theme, "DangerBackground")
			end,
			OnSuccessBackground = function(Theme)
				return OnColor(Theme, "SuccessBackground")
			end,
			OnWarningBackground = function(Theme)
				return OnColor(Theme, "WarningBackground")
			end,
			AccentSoft = function(Theme)
				return SoftColor(Theme, "Accent")
			end,
			DangerBackgroundSoft = function(Theme)
				return SoftColor(Theme, "DangerBackground")
			end,
			SuccessBackgroundSoft = function(Theme)
				return SoftColor(Theme, "SuccessBackground")
			end,
			WarningBackgroundSoft = function(Theme)
				return SoftColor(Theme, "WarningBackground")
			end,
			TonalBackground = function(Theme)
				return Tonal(ThemeColor(Theme, "Accent", Color3.fromRGB(96, 205, 255)), Theme)
			end,
			TonalText = function(Theme)
				return Readable(ThemeColor(Theme, "Accent", Color3.fromRGB(96, 205, 255)), Theme)
			end,
			DangerBackground = DangerColor,
			DangerText = Color3.new(1, 1, 1),
			DangerTonalBackground = function(Theme)
				return Tonal(DangerColor, Theme)
			end,
			DangerTonalText = function(Theme)
				return Readable(DangerColor, Theme)
			end,
			SuccessBackground = SuccessColor,
			SuccessText = Color3.new(1, 1, 1),
			SuccessTonalBackground = function(Theme)
				return Tonal(SuccessColor, Theme)
			end,
			SuccessTonalText = function(Theme)
				return Readable(SuccessColor, Theme)
			end,
			WarningBackground = WarningColor,
			WarningText = Color3.fromRGB(30, 22, 0),
			WarningTonalBackground = function(Theme)
				return Tonal(WarningColor, Theme)
			end,
			WarningTonalText = function(Theme)
				return Readable(WarningColor, Theme)
			end,
		},
		NoInherit = {
			TitleBarLineTransparency = true,
		},
		ThemeChangeCallbacks = {},
		ThemeChangeCount = 0,
		Objects = setmetatable({}, { __mode = "k" }),
		FontObjects = setmetatable({}, { __mode = "k" }),
		TransparencyMotors = {},
		ZLayers = { Base = 0, Window = 100, Dropdown = 1000, Dialog = 2000, Notification = 3000, Tooltip = 4000 },
		OnError = nil,
		FastFlags = {},
		FastFlagEntries = {},

		Scope = Scope,
		State = State,
		Guard = Guard,
		GradientAnimator = GradientAnimator,
		Flipper = Flipper,

		Colors = {
			Red = "#e53935",
			Orange = "#f57c00",
			Green = "#43a047",
			Blue = "#039be5",
			White = "#ffffff",
			Grey = "#484848",
		},

		DefaultProperties = {
			ScreenGui = {
				ResetOnSpawn = false,
				ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
			},
			Frame = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
			},
			ScrollingFrame = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				ScrollBarImageColor3 = Color3.new(0, 0, 0),
			},
			TextLabel = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				AutoLocalize = false,
				RichText = true,
				Text = "",
				TextColor3 = Color3.new(0, 0, 0),
				BackgroundTransparency = 1,
				TextSize = 14,
			},
			TextButton = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				AutoLocalize = false,
				AutoButtonColor = false,
				RichText = true,
				Text = "",
				TextColor3 = Color3.new(0, 0, 0),
				TextSize = 14,
			},
			TextBox = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				AutoLocalize = false,
				ClearTextOnFocus = false,
				Text = "",
				TextColor3 = Color3.new(0, 0, 0),
				TextSize = 14,
			},
			ImageLabel = {
				BackgroundTransparency = 1,
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
			},
			ImageButton = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				AutoButtonColor = false,
			},
			ViewportFrame = {
				BackgroundTransparency = 1,
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
				Ambient = Color3.fromRGB(200, 200, 200),
				LightColor = Color3.fromRGB(140, 140, 140),
				LightDirection = Vector3.new(-1, -1, -1),
			},
			CanvasGroup = {
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderColor3 = Color3.new(0, 0, 0),
				BorderSizePixel = 0,
			},
		},
	}

	Creator.Maid = Scope.New()

	local TextClasses = { TextLabel = true, TextButton = true, TextBox = true }

	local function LibraryOption(Name)
		local Owner = Creator.Library
		return Owner and Owner[Name]
	end

	local ColorTextNames: { [string]: string } = {
		black = "#000000",
		dark_blue = "#0000AA",
		dark_green = "#00AA00",
		dark_aqua = "#00AAAA",
		dark_red = "#AA0000",
		dark_purple = "#AA00AA",
		gold = "#FFAA00",
		gray = "#AAAAAA",
		grey = "#AAAAAA",
		dark_gray = "#555555",
		dark_grey = "#555555",
		blue = "#5555FF",
		green = "#55FF55",
		aqua = "#55FFFF",
		cyan = "#55FFFF",
		red = "#FF5555",
		light_purple = "#FF55FF",
		magenta = "#FF55FF",
		yellow = "#FFFF55",
		white = "#FFFFFF",
		orange = "#FFAA00",
		pink = "#FF55FF",
		lime = "#55FF55",
		brown = "#AA5500",
	}

	local ColorTextStyles: { [string]: string } = {
		bold = "b",
		italic = "i",
		underline = "u",
		underlined = "u",
		strikethrough = "s",
		strike = "s",
	}

	local function ColorTextParse(Text: string?): Color3?
		if not Text then
			return nil
		end
		Text = string.lower((string.gsub(Text, "^%s*(.-)%s*$", "%1")))
		local Named = ColorTextNames[Text]
		if Named then
			Text = Named
		end
		local Hex = string.match(Text, "^#?(%x%x%x%x%x%x)$")
		if not Hex then
			local Short = string.match(Text, "^#(%x%x%x)$")
			if Short then
				Hex = (string.gsub(Short, ".", "%0%0"))
			end
		end
		if not Hex then
			return nil
		end
		return Color3.fromRGB(
			tonumber(string.sub(Hex, 1, 2), 16) :: number,
			tonumber(string.sub(Hex, 3, 4), 16) :: number,
			tonumber(string.sub(Hex, 5, 6), 16) :: number
		)
	end

	local function ColorTextHex(Color: Color3): string
		return string.format(
			"#%02X%02X%02X",
			math.floor(Color.R * 255 + 0.5),
			math.floor(Color.G * 255 + 0.5),
			math.floor(Color.B * 255 + 0.5)
		)
	end

	local function ColorTextSample(Colors: { Color3 }, Alpha: number): Color3
		local Count = #Colors
		if Count == 1 then
			return Colors[1]
		end
		local Scaled = math.clamp(Alpha, 0, 1) * (Count - 1)
		local Index = math.min(math.floor(Scaled), Count - 2)
		return Colors[Index + 1]:Lerp(Colors[Index + 2], Scaled - Index)
	end

	local function MiniTokenize(Text: string)
		local Tokens = {}
		local Cursor = 1
		local Found = false
		while true do
			local Start, Finish, Closing, Body = string.find(Text, "<(/?)([^<>]*)>", Cursor)
			if not Start then
				break
			end
			if Start > Cursor then
				table.insert(Tokens, { Kind = "Text", Value = string.sub(Text, Cursor, Start - 1) })
			end

			local Raw = string.sub(Text, Start, Finish)
			local Lower = string.lower(Body)
			local Name, Args = string.match(Lower, "^([^:]+):?(.*)$")
			local Token = { Kind = "Raw", Value = Raw }

			if Name and not string.find(Body, "[\"=]") then
				Name = (string.gsub(Name, "^%s*(.-)%s*$", "%1"))
				if Closing == "" and (Name == "br" or Name == "nl" or Name == "newline") then
					Token = { Kind = "Break" }
				elseif Name == "reset" or Name == "obfuscated" or Name == "gradient" or ColorTextStyles[Name] then
					Token = { Kind = "Tag", Name = Name, Args = Args, Closing = Closing == "/", Raw = Raw }
				elseif Name == "color" or Name == "colour" or Name == "c" then
					Token = { Kind = "Tag", Name = "color", Args = Args, Closing = Closing == "/", Raw = Raw }
				elseif ColorTextNames[Name] or string.match(Name, "^#%x%x%x%x%x%x$") or string.match(Name, "^#%x%x%x$") then
					Token = { Kind = "Tag", Name = "color", Args = Name, Closing = Closing == "/", Raw = Raw }
				end
			end

			if Token.Kind == "Tag" then
				Found = true
			end
			table.insert(Tokens, Token)
			Cursor = Finish + 1
		end
		if Cursor <= #Text then
			table.insert(Tokens, { Kind = "Text", Value = string.sub(Text, Cursor) })
		end
		return Tokens, Found
	end

	local ColorTextSyntax = {
		Order = { "MiniMessage", "BBCode", "ANSI", "Bukkit", "IRC" },
		Names = {
			minimessage = "MiniMessage",
			mini = "MiniMessage",
			bbcode = "BBCode",
			ansi = "ANSI",
			bukkit = "Bukkit",
			legacy = "Bukkit",
			spigot = "Bukkit",
			minecraft = "Bukkit",
			irc = "IRC",
			mirc = "IRC",
		},
		Aliases = {
			b = "bold",
			strong = "bold",
			i = "italic",
			em = "italic",
			u = "underline",
			s = "strikethrough",
			strike = "strikethrough",
			del = "strikethrough",
			color = "color",
			colour = "color",
			c = "color",
			gradient = "gradient",
			br = "break",
			reset = "reset",
		},
		Tags = {
			b = true,
			i = true,
			u = true,
			s = true,
			br = true,
			font = true,
			stroke = true,
			uppercase = true,
			smallcaps = true,
			mark = true,
			sc = true,
			uc = true,
		},
		Escapes = { "\\x1[bB]%[", "\\u001[bB]%[", "\\033%[", "\\e%[" },
		Levels = { 0, 95, 135, 175, 215, 255 },
		Palettes = {
			Ansi = {
				"#000000",
				"#CD3131",
				"#0DBC79",
				"#E5E510",
				"#2472C8",
				"#BC3FBC",
				"#11A8CD",
				"#E5E5E5",
				"#666666",
				"#F14C4C",
				"#23D18B",
				"#F5F543",
				"#3B8EEA",
				"#D670D6",
				"#29B8DB",
				"#FFFFFF",
			},
			Irc = {
				"#FFFFFF",
				"#000000",
				"#00007F",
				"#009300",
				"#FF0000",
				"#7F0000",
				"#9C009C",
				"#FC7F00",
				"#FFFF00",
				"#00FC00",
				"#009393",
				"#00FFFF",
				"#0000FC",
				"#FF00FF",
				"#7F7F7F",
				"#D2D2D2",
			},
			Bukkit = {
				["0"] = "#000000",
				["1"] = "#0000AA",
				["2"] = "#00AA00",
				["3"] = "#00AAAA",
				["4"] = "#AA0000",
				["5"] = "#AA00AA",
				["6"] = "#FFAA00",
				["7"] = "#AAAAAA",
				["8"] = "#555555",
				["9"] = "#5555FF",
				a = "#55FF55",
				b = "#55FFFF",
				c = "#FF5555",
				d = "#FF55FF",
				e = "#FFFF55",
				f = "#FFFFFF",
			},
		},
		Formats = {
			l = "bold",
			m = "strikethrough",
			n = "underline",
			o = "italic",
			r = "reset",
			k = "obfuscated",
		},
	}

	ColorTextSyntax.MiniMessage = MiniTokenize

	function ColorTextSyntax.Escape(Text: string): string
		Text = string.gsub(Text, "<(/?)(%a+)([^<>]*)>", function(Closing, Name, Rest)
			if ColorTextSyntax.Tags[string.lower(Name)] then
				return "\1" .. Closing .. Name .. Rest .. "\4"
			end
			return nil
		end)
		Text = string.gsub(Text, "&(#?%w+;)", "\5%1")
		Text = string.gsub(Text, "&", "&amp;")
		Text = string.gsub(Text, "<", "&lt;")
		Text = string.gsub(Text, ">", "&gt;")
		Text = string.gsub(Text, "\5", "&")
		Text = string.gsub(Text, "\1", "<")
		Text = string.gsub(Text, "\4", ">")
		return Text
	end

	function ColorTextSyntax.Text(Tokens, Value: string)
		if Value ~= "" then
			table.insert(Tokens, { Kind = "Text", Value = ColorTextSyntax.Escape(Value) })
		end
	end

	function ColorTextSyntax.Tag(Tokens, Name: string, Args: string?, Closing: boolean?)
		table.insert(Tokens, { Kind = "Tag", Name = Name, Args = Args or "", Closing = Closing == true, Raw = "" })
	end

	function ColorTextSyntax.Apply(Tokens, State, Key: string, Value: any)
		if State[Key] == Value then
			return
		end
		if State[Key] then
			ColorTextSyntax.Tag(Tokens, Key, nil, true)
		end
		State[Key] = Value
		if Value then
			ColorTextSyntax.Tag(Tokens, Key, if Key == "color" then Value else nil, false)
		end
	end

	function ColorTextSyntax.Reset(Tokens, State)
		if next(State) == nil then
			return
		end
		ColorTextSyntax.Tag(Tokens, "reset")
		table.clear(State)
	end

	function ColorTextSyntax.Color256(Index: number): string
		Index = math.clamp(math.floor(Index), 0, 255)
		local Palette = ColorTextSyntax.Palettes.Ansi
		if Index < 16 then
			return Palette[Index + 1]
		end
		if Index < 232 then
			local Cube = Index - 16
			local Levels = ColorTextSyntax.Levels
			return string.format(
				"#%02X%02X%02X",
				Levels[math.floor(Cube / 36) + 1],
				Levels[math.floor(Cube / 6) % 6 + 1],
				Levels[Cube % 6 + 1]
			)
		end
		local Gray = 8 + (Index - 232) * 10
		return string.format("#%02X%02X%02X", Gray, Gray, Gray)
	end

	function ColorTextSyntax.Graphic(Tokens, State, Arguments: string)
		local Codes = {}
		for Part in string.gmatch(Arguments .. ";", "([^;:]*)[;:]") do
			table.insert(Codes, tonumber(Part) or 0)
		end

		local Palette = ColorTextSyntax.Palettes.Ansi
		local Index = 1
		while Index <= #Codes do
			local Code = Codes[Index]
			if Code == 0 then
				ColorTextSyntax.Reset(Tokens, State)
			elseif Code == 1 then
				ColorTextSyntax.Apply(Tokens, State, "bold", true)
			elseif Code == 3 then
				ColorTextSyntax.Apply(Tokens, State, "italic", true)
			elseif Code == 4 then
				ColorTextSyntax.Apply(Tokens, State, "underline", true)
			elseif Code == 9 then
				ColorTextSyntax.Apply(Tokens, State, "strikethrough", true)
			elseif Code == 22 then
				ColorTextSyntax.Apply(Tokens, State, "bold", nil)
			elseif Code == 23 then
				ColorTextSyntax.Apply(Tokens, State, "italic", nil)
			elseif Code == 24 then
				ColorTextSyntax.Apply(Tokens, State, "underline", nil)
			elseif Code == 29 then
				ColorTextSyntax.Apply(Tokens, State, "strikethrough", nil)
			elseif Code >= 30 and Code <= 37 then
				ColorTextSyntax.Apply(Tokens, State, "color", Palette[Code - 29])
			elseif Code == 39 then
				ColorTextSyntax.Apply(Tokens, State, "color", nil)
			elseif Code >= 90 and Code <= 97 then
				ColorTextSyntax.Apply(Tokens, State, "color", Palette[Code - 81])
			elseif Code == 38 or Code == 48 then
				local Mode = Codes[Index + 1]
				local Color
				if Mode == 5 then
					Color = ColorTextSyntax.Color256(Codes[Index + 2] or 0)
					Index += 2
				elseif Mode == 2 then
					Color = string.format(
						"#%02X%02X%02X",
						math.clamp(Codes[Index + 2] or 0, 0, 255),
						math.clamp(Codes[Index + 3] or 0, 0, 255),
						math.clamp(Codes[Index + 4] or 0, 0, 255)
					)
					Index += 4
				end
				if Color and Code == 38 then
					ColorTextSyntax.Apply(Tokens, State, "color", Color)
				end
			end
			Index += 1
		end
	end

	function ColorTextSyntax.BBCode(Text: string)
		local Tokens = {}
		if not string.find(Text, "[", 1, true) then
			return Tokens, false
		end

		local Lower = string.lower(Text)
		local Open = {}
		local Mark = 1
		local Search = 1
		local Found = false

		while true do
			local Start, Finish, Closing, Name, Equals, Argument = string.find(Text, "%[(/?)(%a+)(=?)([^%[%]]*)%]", Search)
			if not Start then
				break
			end

			Name = string.lower(Name)
			Argument = string.gsub(string.match(Argument, "^%s*(.-)%s*$"), "^[\"'](.*)[\"']$", "%1")

			local Tag = ColorTextSyntax.Aliases[Name]
			local Valid = false
			if Tag and not (Equals == "" and Argument ~= "") then
				local Closer = string.find(Lower, "[/" .. Name .. "]", Finish + 1, true) ~= nil
				if Closing == "/" then
					Valid = (Open[Tag] or 0) > 0
				elseif Tag == "color" then
					Valid = ColorTextParse(Argument) ~= nil
				elseif Tag == "gradient" then
					Valid = Argument ~= "" and Closer
				elseif Tag == "break" or Tag == "reset" then
					Valid = Equals == ""
				else
					Valid = Equals == "" and Closer
				end
			end

			if Valid then
				Found = true
				ColorTextSyntax.Text(Tokens, string.sub(Text, Mark, Start - 1))
				if Closing == "/" then
					Open[Tag] -= 1
					ColorTextSyntax.Tag(Tokens, Tag, nil, true)
				elseif Tag == "break" then
					table.insert(Tokens, { Kind = "Break" })
				elseif Tag == "reset" then
					table.clear(Open)
					ColorTextSyntax.Tag(Tokens, "reset")
				else
					Open[Tag] = (Open[Tag] or 0) + 1
					ColorTextSyntax.Tag(Tokens, Tag, (string.gsub(Argument, "[,;]", ":")), false)
				end
				Mark = Finish + 1
			end
			Search = Finish + 1
		end

		ColorTextSyntax.Text(Tokens, string.sub(Text, Mark))
		return Tokens, Found
	end

	function ColorTextSyntax.ANSI(Text: string)
		local Tokens = {}
		if not string.find(Text, "\27", 1, true) and not string.find(Text, "\\", 1, true) then
			return Tokens, false
		end

		for _, Literal in ColorTextSyntax.Escapes do
			Text = string.gsub(Text, Literal, "\27[")
		end

		local State = {}
		local Mark = 1
		local Search = 1
		local Found = false

		while true do
			local Start, Finish, Arguments, Final = string.find(Text, "\27%[([%d;:?]*)(%a)", Search)
			if not Start then
				break
			end
			Found = true
			ColorTextSyntax.Text(Tokens, string.sub(Text, Mark, Start - 1))
			if Final == "m" then
				ColorTextSyntax.Graphic(Tokens, State, Arguments)
			end
			Mark = Finish + 1
			Search = Finish + 1
		end

		ColorTextSyntax.Text(Tokens, string.sub(Text, Mark))
		return Tokens, Found
	end

	function ColorTextSyntax.Bukkit(Text: string, Ampersand: boolean?)
		local Tokens = {}
		if not string.find(Text, "\194\167", 1, true) and not (Ampersand and string.find(Text, "&", 1, true)) then
			return Tokens, false
		end

		local Palette = ColorTextSyntax.Palettes.Bukkit
		local State = {}
		local Length = #Text
		local Mark = 1
		local Index = 1
		local Found = false

		while Index <= Length do
			local Width = 0
			if string.sub(Text, Index, Index + 1) == "\194\167" then
				Width = 2
			elseif Ampersand and string.byte(Text, Index) == 38 and not string.find(Text, "^&#?%w+;", Index) then
				Width = 1
			end

			local Consumed = 0
			local Color
			local Action

			if Width > 0 then
				local Marker = string.sub(Text, Index, Index + Width - 1)
				local Code = string.lower(string.sub(Text, Index + Width, Index + Width))
				if Code == "#" then
					local Digits = string.match(Text, "^%x%x%x%x%x%x", Index + Width + 1)
					if Digits then
						Color = "#" .. string.upper(Digits)
						Consumed = Width + 7
					end
				elseif Code == "x" then
					local Cursor = Index + Width + 1
					local Digits = ""
					for _ = 1, 6 do
						local Digit = string.match(string.sub(Text, Cursor + Width, Cursor + Width), "^%x$")
						if string.sub(Text, Cursor, Cursor + Width - 1) ~= Marker or not Digit then
							Digits = nil
							break
						end
						Digits ..= Digit
						Cursor += Width + 1
					end
					if Digits then
						Color = "#" .. string.upper(Digits)
						Consumed = Cursor - Index
					end
				elseif Palette[Code] then
					Color = Palette[Code]
					Consumed = Width + 1
				elseif ColorTextSyntax.Formats[Code] then
					Action = ColorTextSyntax.Formats[Code]
					Consumed = Width + 1
				end
			end

			if Consumed > 0 then
				Found = true
				ColorTextSyntax.Text(Tokens, string.sub(Text, Mark, Index - 1))
				if Color then
					ColorTextSyntax.Reset(Tokens, State)
					ColorTextSyntax.Apply(Tokens, State, "color", Color)
				elseif Action == "reset" then
					ColorTextSyntax.Reset(Tokens, State)
				elseif Action ~= "obfuscated" then
					ColorTextSyntax.Apply(Tokens, State, Action, true)
				end
				Index += Consumed
				Mark = Index
			else
				Index += 1
			end
		end

		ColorTextSyntax.Text(Tokens, string.sub(Text, Mark))
		return Tokens, Found
	end

	function ColorTextSyntax.IRC(Text: string)
		local Tokens = {}
		if not string.find(Text, "[\2\3\15\22\29\30\31]") then
			return Tokens, false
		end

		local Palette = ColorTextSyntax.Palettes.Irc
		local Toggles = { [2] = "bold", [29] = "italic", [31] = "underline", [30] = "strikethrough" }
		local State = {}
		local Mark = 1
		local Search = 1

		while true do
			local Start, Finish = string.find(Text, "[\2\3\15\22\29\30\31]", Search)
			if not Start then
				break
			end

			ColorTextSyntax.Text(Tokens, string.sub(Text, Mark, Start - 1))

			local Code = string.byte(Text, Start)
			if Code == 3 then
				local Digits = string.match(Text, "^%d%d?", Finish + 1)
				if Digits then
					Finish += #Digits
					ColorTextSyntax.Apply(Tokens, State, "color", Palette[tonumber(Digits) + 1])
					local Back = string.match(Text, "^,%d%d?", Finish + 1)
					if Back then
						Finish += #Back
					end
				else
					ColorTextSyntax.Apply(Tokens, State, "color", nil)
				end
			elseif Toggles[Code] then
				ColorTextSyntax.Apply(Tokens, State, Toggles[Code], if State[Toggles[Code]] then nil else true)
			elseif Code == 15 then
				ColorTextSyntax.Reset(Tokens, State)
			end

			Mark = Finish + 1
			Search = Finish + 1
		end

		ColorTextSyntax.Text(Tokens, string.sub(Text, Mark))
		return Tokens, true
	end

	function ColorTextSyntax.Candidate(Text: any, Format: string?): boolean
		if type(Text) ~= "string" then
			return false
		end
		if Format or LibraryOption("LegacyAmpersand") == true then
			return true
		end
		return string.find(Text, "[<%[\27\194\2\3\15\22\29\30\31\\]") ~= nil
	end

	function ColorTextSyntax.Tokenize(Text: string, Format: string?)
		if Format then
			local Name = ColorTextSyntax.Names[string.lower(Format)]
			local Tokenizer = Name and ColorTextSyntax[Name]
			if not Tokenizer then
				return {}, false
			end
			return Tokenizer(Text, true)
		end

		local Enabled = LibraryOption("ColorFormats")
		for _, Name in ColorTextSyntax.Order do
			if not Enabled or Enabled[Name] ~= false then
				local Tokens, Found = ColorTextSyntax[Name](Text, LibraryOption("LegacyAmpersand") == true)
				if Found then
					return Tokens, true
				end
			end
		end
		return {}, false
	end

	Creator.ColorFormats = ColorTextSyntax.Order

	function Creator.HasColorText(Text: any, Format: string?): boolean
		if not ColorTextSyntax.Candidate(Text, Format) then
			return false
		end
		local _, Found = ColorTextSyntax.Tokenize(Text, Format)
		return Found
	end

	function Creator.ColorText(Text: any, Format: string?): any
		if not ColorTextSyntax.Candidate(Text, Format) then
			return Text
		end

		local Tokens, Found = ColorTextSyntax.Tokenize(Text, Format)
		if not Found then
			return Text
		end

		local Out = {}
		local Open = {}
		local Paints = {}

		local function OpenTag(Group: string, Opening: string)
			table.insert(Out, Opening)
			table.insert(Open, { Group = Group, Opening = Opening })
		end

		local function CloseGroup(Group: string)
			local Position
			for Index = #Open, 1, -1 do
				if Open[Index].Group == Group then
					Position = Index
					break
				end
			end
			if not Position then
				return
			end
			local Reopen = {}
			for Index = #Open, Position, -1 do
				table.insert(Out, "</" .. Open[Index].Group .. ">")
				if Index > Position then
					table.insert(Reopen, 1, Open[Index])
				end
				table.remove(Open, Index)
			end
			for _, Entry in Reopen do
				OpenTag(Entry.Group, Entry.Opening)
			end
		end

		local function CloseAll()
			for Index = #Open, 1, -1 do
				table.insert(Out, "</" .. Open[Index].Group .. ">")
			end
			table.clear(Open)
		end

		local function CountVisible(From: number): number
			local Depth = 1
			local Total = 0
			for Index = From, #Tokens do
				local Token = Tokens[Index]
				if Token.Kind == "Tag" and Token.Name == "gradient" then
					Depth += if Token.Closing then -1 else 1
					if Depth == 0 then
						break
					end
				elseif Token.Kind == "Text" then
					Total += utf8.len(Token.Value) or #Token.Value
				end
			end
			return Total
		end

		for Index, Token in Tokens do
			local Kind = Token.Kind
			if Kind == "Text" then
				local Paint = Paints[#Paints]
				if Paint then
					for _, Code in utf8.codes(Token.Value) do
						local Character = utf8.char(Code)
						local Alpha = if Paint.Total > 1 then Paint.Index / (Paint.Total - 1) else 0
						Paint.Index += 1
						table.insert(
							Out,
							'<font color="' .. ColorTextHex(ColorTextSample(Paint.Colors, Alpha)) .. '">' .. Character .. "</font>"
						)
					end
				else
					table.insert(Out, Token.Value)
				end
			elseif Kind == "Break" then
				table.insert(Out, "\n")
			elseif Kind == "Raw" then
				table.insert(Out, Token.Value)
			else
				local Name = Token.Name
				if Name == "reset" then
					CloseAll()
					table.clear(Paints)
				elseif Name == "obfuscated" then
				elseif Name == "gradient" then
					if Token.Closing then
						table.remove(Paints)
					else
						local Colors = {}
						for Part in string.gmatch(Token.Args, "[^:]+") do
							local Color = ColorTextParse(Part)
							if Color then
								table.insert(Colors, Color)
							end
						end
						if #Colors == 0 then
							table.insert(Colors, Color3.new(1, 1, 1))
						end
						table.insert(Paints, { Colors = Colors, Total = CountVisible(Index + 1), Index = 0 })
					end
				elseif Name == "color" then
					if Token.Closing then
						CloseGroup("font")
					else
						local Color = ColorTextParse(Token.Args)
						if Color then
							OpenTag("font", '<font color="' .. ColorTextHex(Color) .. '">')
						end
					end
				else
					local Group = ColorTextStyles[Name]
					if Token.Closing then
						CloseGroup(Group)
					else
						OpenTag(Group, "<" .. Group .. ">")
					end
				end
			end
		end

		CloseAll()
		return table.concat(Out)
	end

	function Creator.SetColorText(Object: any, Text: any, Format: string?)
		if type(Text) == "string" and LibraryOption("ColorText") ~= false and Creator.HasColorText(Text, Format) then
			Object.RichText = true
			Object.Text = Creator.ColorText(Text, Format)
			return
		end
		Object.Text = Text
	end

	function Creator.SampleColorSequence(Sequence: ColorSequence, Time: number): Color3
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

	function Creator.SampleNumberSequence(Sequence: NumberSequence, Time: number): number
		local Keypoints = Sequence.Keypoints
		Time = math.clamp(Time, 0, 1)
		for Index = 1, #Keypoints - 1 do
			local From, To = Keypoints[Index], Keypoints[Index + 1]
			if Time <= To.Time then
				local Span = To.Time - From.Time
				if Span <= 0 then
					return To.Value
				end
				return From.Value + (To.Value - From.Value) * ((Time - From.Time) / Span)
			end
		end
		return Keypoints[#Keypoints].Value
	end

	function Creator.ToColorSequence(Value: any): ColorSequence?
		local Kind = typeof(Value)
		if Kind == "ColorSequence" then
			return Value
		end
		if Kind == "Color3" then
			return ColorSequence.new(Value)
		end
		if Kind == "string" then
			local Color = ColorTextParse(Value)
			if Color then
				return ColorSequence.new(Color)
			end
			local Colors = {}
			for Part in string.gmatch(Value, "[^:,%s]+") do
				local Parsed = ColorTextParse(Part)
				if Parsed then
					table.insert(Colors, Parsed)
				end
			end
			Value = Colors
			Kind = "table"
		end
		if Kind ~= "table" or #Value == 0 then
			return nil
		end

		local Entries = {}
		for Index, Entry in Value do
			local Color = Entry
			local Time = nil
			if type(Entry) == "table" then
				Color = Entry.Color or Entry.Value or Entry[2]
				Time = Entry.Time or Entry.T or Entry[1]
			end
			if type(Color) == "string" then
				Color = ColorTextParse(Color)
			end
			if typeof(Color) == "Color3" then
				table.insert(Entries, { Time = Time, Color = Color, Index = Index })
			end
		end

		local Count = #Entries
		if Count == 0 then
			return nil
		end
		if Count == 1 then
			return ColorSequence.new(Entries[1].Color)
		end

		local Keypoints = {}
		local Last = -1
		for Index, Entry in Entries do
			local Time = if type(Entry.Time) == "number" then Entry.Time else (Index - 1) / (Count - 1)
			Time = math.clamp(Time, 0, 1)
			if Index == 1 then
				Time = 0
			elseif Index == Count then
				Time = 1
			end
			Time = math.max(Time, Last)
			Last = Time
			table.insert(Keypoints, ColorSequenceKeypoint.new(Time, Entry.Color))
		end
		return ColorSequence.new(Keypoints)
	end

	function Creator.ShiftHue(Color, Degrees)
		if not Degrees or Degrees == 0 then
			return Color
		end
		local Hue, Saturation, Value = Color:ToHSV()
		return Color3.fromHSV((Hue + Degrees / 360) % 1, Saturation, Value)
	end

	local function GetFastFlagEntry(Name: string)
		local Entry = Creator.FastFlagEntries[Name]
		if not Entry then
			Entry = { List = {}, Waiters = {}, Depth = 0, Dirty = false }
			Creator.FastFlagEntries[Name] = Entry
		end
		return Entry
	end

	local function CompactFastFlagList(List)
		local Write = 0
		for Read = 1, #List do
			local Observer = List[Read]
			if Observer then
				Write += 1
				List[Write] = Observer
			end
		end
		for Index = #List, Write + 1, -1 do
			List[Index] = nil
		end
	end

	local function RunFastFlagObserver(Observer, Value, Name)
		local Success, Error = pcall(Observer, Value, Name)
		if not Success then
			warn(`Fluent:FastFlags: ObserveFastFlag observer for {Name} failed: {Error}`)
		end
	end

	function Creator.DefineFastFlagsUsage(Definitions: { [any]: any }): number
		assert(type(Definitions) == "table", "DefineFastFlagsUsage - Expected a table of flags")

		local Count = 0
		for Key, Value in next, Definitions do
			local Name, Default = Key, Value
			if type(Key) == "number" then
				Name, Default = Value, false
			end
			assert(type(Name) == "string" and Name ~= "", "DefineFastFlagsUsage - Expected a flag name")

			GetFastFlagEntry(Name)
			if Creator.FastFlags[Name] == nil then
				Creator.FastFlags[Name] = Default
			end
			Count += 1
		end

		return Count
	end

	function Creator.GetFastFlag(Name: string): any
		return Creator.FastFlags[Name]
	end

	function Creator.IsFastFlagDefined(Name: string): boolean
		return Creator.FastFlags[Name] ~= nil
	end

	function Creator.SetFastFlag(Name: string, Value: any)
		assert(type(Name) == "string" and Name ~= "", "SetFastFlag - Expected a flag name")

		local Flags = Creator.FastFlags
		local Entry = GetFastFlagEntry(Name)
		if Flags[Name] == Value then
			return
		end
		Flags[Name] = Value

		local List = Entry.List
		Entry.Depth += 1
		for Index = 1, #List do
			local Observer = List[Index]
			if Observer then
				RunFastFlagObserver(Observer, Value, Name)
			end
		end
		Entry.Depth -= 1

		if Entry.Dirty and Entry.Depth == 0 then
			Entry.Dirty = false
			CompactFastFlagList(List)
		end

		if Value and #Entry.Waiters > 0 then
			local Waiters = Entry.Waiters
			Entry.Waiters = {}
			for _, Thread in Waiters do
				task.spawn(Thread, Value)
			end
		end
	end

	function Creator.ObserveFastFlag(Name: string, Callback: (Value: any, Name: string) -> (), Immediate: boolean?): () -> ()
		assert(type(Name) == "string" and Name ~= "", "ObserveFastFlag - Expected a flag name")
		assert(type(Callback) == "function", "ObserveFastFlag - Expected a callback")

		local Entry = GetFastFlagEntry(Name)
		if Creator.FastFlags[Name] == nil then
			Creator.FastFlags[Name] = false
		end
		table.insert(Entry.List, Callback)

		if Immediate then
			RunFastFlagObserver(Callback, Creator.FastFlags[Name], Name)
		end

		local Active = true
		return function()
			if not Active then
				return
			end
			Active = false

			local Index = table.find(Entry.List, Callback)
			if not Index then
				return
			end
			if Entry.Depth > 0 then
				Entry.List[Index] = false
				Entry.Dirty = true
			else
				table.remove(Entry.List, Index)
			end
		end
	end

	function Creator.WaitForFastFlag(Name: string, Timeout: number?): any
		assert(type(Name) == "string" and Name ~= "", "WaitForFastFlag - Expected a flag name")

		local Current = Creator.FastFlags[Name]
		if Current then
			return Current
		end
		if Current == nil then
			Creator.FastFlags[Name] = false
		end

		local Entry = GetFastFlagEntry(Name)
		local Thread = coroutine.running()
		table.insert(Entry.Waiters, Thread)

		local Timer
		if Timeout then
			Timer = task.delay(Timeout, function()
				local Index = table.find(Entry.Waiters, Thread)
				if Index then
					table.remove(Entry.Waiters, Index)
					task.spawn(Thread, nil)
				end
			end)
		end

		local Result = coroutine.yield()
		if Timer then
			pcall(task.cancel, Timer)
		end
		return Result
	end

	function Creator.ClearFastFlags()
		table.clear(Creator.FastFlags)
		table.clear(Creator.FastFlagEntries)
	end

	function Creator.SafeCallback(Function, ...)
		if typeof(Function) ~= "function" then
			return
		end

		local Results = table.pack(pcall(Function, ...))

		if not Results[1] then
			local Message = tostring(Results[2])

			if Creator.OnError then
				Creator.OnError(Message)
			elseif Creator.Library and Creator.Library.Window and Creator.Library.Window.Debug then
				warn(`Fluent:Creator: {Message}`)
			end

			return nil
		end

		return table.unpack(Results, 2, Results.n)
	end

	function Creator.Debounce(Function, Delay)
		local Token = 0

		return function(...)
			Token = Token + 1

			local Current = Token
			local Arguments = table.pack(...)

			task.delay(Delay, function()
				if Current == Token then
					Function(table.unpack(Arguments, 1, Arguments.n))
				end
			end)
		end
	end

	function Creator.Throttle(Function, Interval)
		local Last = 0

		return function(...)
			local Now = os.clock()

			if Now - Last >= Interval then
				Last = Now
				return Function(...)
			end
		end
	end

	function Creator.AddSignal(Event, Function)
		return Creator.Maid:Connect(Event, Function)
	end

	function Creator.RemoveSignal(Connection)
		Creator.Maid:Remove(Connection)
	end

	function Creator.DisconnectAll()
		Guard.ReleaseAll()
		GradientAnimator.Clear()
		Creator.Maid:Clear()

		for Index = #Creator.TransparencyMotors, 1, -1 do
			local Motor = table.remove(Creator.TransparencyMotors, Index)
			Motor:Destroy()
		end
	end

	function Creator.NewScope()
		return Scope.New()
	end

	function Creator.NewState(Initial)
		return State.New(Initial)
	end

	local function ResolveThemeValue(Value, Theme, Depth)
		local ValueType = typeof(Value)

		if ValueType == "string" then
			if string.sub(Value, 1, 1) == "#" then
				return Color3.fromHex(Value)
			end

			if Depth > 8 then
				return nil
			end

			return Creator.GetThemeProperty(Value, Theme, Depth + 1)
		elseif ValueType == "function" then
			if Depth > 8 then
				return nil
			end

			return ResolveThemeValue(Value(Theme), Theme, Depth + 1)
		end

		return Value
	end

	function Creator.GetThemeProperty(Property, Theme, Depth)
		Theme = Theme or Creator.Theme
		Depth = Depth or 0

		if not Theme then
			return nil
		end

		local Current = Theme
		local Hops = 0

		while Current and Hops < 8 do
			local Value = Current[Property]

			if Value ~= nil and (Hops == 0 or not Creator.NoInherit[Property]) then
				local Resolved = ResolveThemeValue(Value, Theme, Depth)
				if Resolved ~= nil then
					return Resolved
				end
			end

			Current = typeof(Current.Extends) == "string" and Creator.Themes[Current.Extends] or nil
			Hops = Hops + 1
		end

		local Fallback = Creator.ThemeFallbacks[Property]
		if Fallback ~= nil then
			local Resolved = ResolveThemeValue(Fallback, Theme, Depth + 1)
			if Resolved ~= nil then
				return Resolved
			end
		end

		return nil
	end

	function Creator.RegisterTheme(Name, Definition)
		assert(typeof(Name) == "string" and typeof(Definition) == "table", "RegisterTheme expects (string, table)")

		Definition.Name = Definition.Name or Name
		Creator.Themes[Name] = Definition

		if not Creator.Theme then
			Creator.Theme = Definition
		end

		return Definition
	end

	function Creator.ImportThemes(Source)
		for _, Name in ipairs(Source.Names or {}) do
			if typeof(Source[Name]) == "table" then
				Creator.RegisterTheme(Name, Source[Name])
			end
		end
	end

	function Creator.GetThemeNames()
		local Names = {}

		for Name in pairs(Creator.Themes) do
			table.insert(Names, Name)
		end

		table.sort(Names)

		return Names
	end

	local function IsGradient(Value)
		return typeof(Value) == "table" and Value.Color ~= nil and Value.Transparency ~= nil
	end

	local function NormalizePaint(Value)
		if typeof(Value) == "ColorSequence" then
			return { Color = Value, Transparency = NumberSequence.new(0) }
		end

		return Value
	end

	local function ApplyThemeData(Data, IsTween, IsTweenTarget, Duration, Style, Direction)
		local Object = Data.Object

		for Property, Key in pairs(Data.Properties or {}) do
			local Raw = Creator.GetThemeProperty(Key, Creator.Theme)
			local Value = NormalizePaint(Raw)
			local Existing = Object:FindFirstChild("LibraryGradient")

			if typeof(Raw) == "ColorSequence" and Object:IsA("UIGradient") then
				Object[Property] = Raw
			elseif IsGradient(Value) then
				Object[Property] = Color3.new(1, 1, 1)

				if not Existing then
					Existing = Instance.new("UIGradient")
					Existing.Name = "LibraryGradient"
					Existing.Parent = Object
				end

				Existing.Color = Value.Color
				Existing.Transparency = Value.Transparency

				for GradientProperty, GradientValue in pairs(Value) do
					if GradientProperty ~= "Color" and GradientProperty ~= "Transparency" then
						pcall(function()
							Existing[GradientProperty] = GradientValue
						end)
					end
				end
			elseif Value ~= nil then
				if Existing and typeof(Value) == "Color3" then
					Existing:Destroy()
				end

				local Animatable = typeof(Value) == "Color3" or typeof(Value) == "number"

				if Animatable and IsTweenTarget then
					Creator.Tween(
						Object,
						Duration or 0.2,
						{ [Property] = Value },
						Style or Enum.EasingStyle.Quint,
						Direction or Enum.EasingDirection.Out
					):Play()
				elseif Animatable and IsTween then
					Creator.Tween(Object, 0.08, { [Property] = Value }):Play()
				else
					Object[Property] = Value
				end
			elseif Existing then
				Existing:Destroy()
			end
		end
	end

	function Creator.UpdateTheme(TargetObject, IsTween, IsTweenTarget, Duration, Style, Direction)
		if TargetObject then
			local Data = Creator.Objects[TargetObject]
			if Data then
				ApplyThemeData(Data, IsTween, IsTweenTarget, Duration, Style, Direction)
			end
		else
			for _, Data in pairs(Creator.Objects) do
				ApplyThemeData(Data, IsTween, IsTweenTarget, Duration, Style, Direction)
			end
		end

		if not TargetObject then
			local Transparency = Creator.GetThemeProperty("ElementTransparency")

			if typeof(Transparency) == "number" then
				for _, Motor in ipairs(Creator.TransparencyMotors) do
					Motor:SetGoal(Flipper.Instant.New(Transparency))
				end
			end
		end
	end

	function Creator.SetTheme(Theme, Animate)
		if typeof(Theme) == "string" then
			Theme = assert(Creator.Themes[Theme], "Unknown theme: " .. Theme)
		end

		local Previous = Creator.Theme
		Creator.Theme = Theme
		Creator.UpdateTheme(nil, Animate == true)

		for _, Callback in pairs(Creator.ThemeChangeCallbacks) do
			Creator.SafeCallback(Callback, Theme, Previous)
		end
	end

	function Creator.AddThemeObject(Object, Properties, SkipUpdate)
		local Existing = Creator.Objects[Object]

		if Existing then
			for Property, Key in pairs(Properties) do
				Existing.Properties[Property] = Key
			end
		else
			Creator.Objects[Object] = { Object = Object, Properties = table.clone(Properties) }
		end

		if not SkipUpdate then
			Creator.UpdateTheme(Object, false)
		end

		return Object
	end

	function Creator.OverrideTag(Object, Properties)
		if Creator.Objects[Object] then
			Creator.Objects[Object].Properties = table.clone(Properties)
			Creator.UpdateTheme(Object, false)
		else
			Creator.AddThemeObject(Object, Properties)
		end
	end

	function Creator.SetThemeTag(Object, ThemeTag, Duration, Style, Direction)
		Creator.AddThemeObject(Object, ThemeTag, true)
		Creator.UpdateTheme(Object, false, true, Duration, Style, Direction)
	end

	function Creator.OnThemeChange(Callback)
		if typeof(Callback) ~= "function" then
			return
		end

		Creator.ThemeChangeCount = Creator.ThemeChangeCount + 1

		local Id = Creator.ThemeChangeCount
		Creator.ThemeChangeCallbacks[Id] = Callback

		return {
			Disconnect = function()
				Creator.ThemeChangeCallbacks[Id] = nil
			end,
		}
	end

	function Creator.ResolveFont(Value, Weight, Style)
		if typeof(Value) == "Font" then
			return Value
		end

		Weight = Weight or Enum.FontWeight.Regular
		Style = Style or Enum.FontStyle.Normal

		if typeof(Value) == "EnumItem" then
			return Font.fromEnum(Value)
		end

		if typeof(Value) == "string" then
			if string.find(Value, "rbxasset", 1, true) or string.find(Value, ".json", 1, true) then
				return Font.new(Value, Weight, Style)
			end

			local Success, EnumFont = pcall(function()
				return Enum.Font[Value]
			end)

			if Success and EnumFont then
				return Font.fromEnum(EnumFont)
			end
		end

		return Font.new(Creator.FallbackFont, Weight, Style)
	end

	function Creator.AddFontObject(Object)
		Creator.FontObjects[Object] = true
		Creator.UpdateFont(Creator.Font, Object)
	end

	function Creator.UpdateFont(FontValue, TargetObject)
		local Resolved = Creator.ResolveFont(FontValue)

		local function Apply(Object)
			local Current = Object.FontFace
			Object.FontFace = Font.new(Resolved.Family, Current.Weight, Current.Style)
		end

		if TargetObject then
			Apply(TargetObject)
			return
		end

		Creator.Font = FontValue

		for Object in pairs(Creator.FontObjects) do
			Apply(Object)
		end
	end

	function Creator.SetText(Object, Text)
		if Creator.AutoRichText and Object.RichText then
			Text = Creator.ColorText(Text)
		end

		Object.Text = Text
	end

	function Creator.ResolveZIndex(Value, Layer)
		if typeof(Value) ~= "number" then
			return Value
		end

		local Offset = Layer and Creator.ZLayers[Layer]

		return Offset and (Offset + Value) or Value
	end

	function Creator.New(ClassName, Properties, Children)
		local Object = Instance.new(ClassName)
		Properties = Properties or {}

		for Key, Value in next, Creator.DefaultProperties[ClassName] or {} do
			Object[Key] = Value
		end

		if TextClasses[ClassName] and Properties.FontFace == nil and Properties.Font == nil then
			Object.FontFace = Creator.ResolveFont(Creator.Font)
			Creator.FontObjects[Object] = true
		end

		local PendingText
		local PendingParent

		for Key, Value in next, Properties do
			if Key == "Text" then
				PendingText = Value
			elseif Key == "Parent" then
				PendingParent = Value
			elseif Key == "ZIndex" then
				Object.ZIndex = Creator.ResolveZIndex(Value, Properties.ZLayer)
			elseif Key == "Font" then
				Object.FontFace = Creator.ResolveFont(Value, Properties.FontWeight)
			elseif Key ~= "ThemeTag" and Key ~= "ZLayer" and Key ~= "FontWeight" and Key ~= "Name" then
				Object[Key] = Value
			end
		end

		if PendingText ~= nil then
			if typeof(PendingText) == "string" then
				Creator.SetText(Object, PendingText)
			else
				Object.Text = PendingText
			end
		end

		for _, Child in next, Children or {} do
			Child.Parent = Object
		end

		if Properties.ThemeTag then
			Creator.AddThemeObject(Object, Properties.ThemeTag)
		end

		if Properties.FontFace then
			Creator.FontObjects[Object] = true
		end

		if PendingParent ~= nil then
			Object.Parent = PendingParent
		end

		return Object
	end

	local New = Creator.New

	function Creator.Tween(Object, Time, Properties, ...)
		return TweenService:Create(Object, TweenInfo.new(Time, ...), Properties)
	end

	function Creator.SpringMotor(Initial, Target, Property, IgnoreDialogCheck, ResetOnThemeChange)
		local Motor = Flipper.SingleMotor.New(Initial)

		Motor:OnStep(function(Value)
			Target[Property] = Value
		end)

		if ResetOnThemeChange then
			table.insert(Creator.TransparencyMotors, Motor)
		end

		Target.Destroying:Once(function()
			local Index = table.find(Creator.TransparencyMotors, Motor)
			if Index then
				table.remove(Creator.TransparencyMotors, Index)
			end

			Motor:Destroy()
		end)

		local function SetValue(Value, Ignore)
			if not IgnoreDialogCheck and not Ignore and Property == "BackgroundTransparency" then
				if Creator.Library and Creator.Library.DialogOpen then
					return
				end
			end

			Motor:SetGoal(Flipper.Spring.New(Value, { Frequency = 8 }))
		end

		return Motor, SetValue
	end

	function Creator.Animate(Target, Property, Value, GoalSource, Options)
		return Flipper.Animate(Target, Property, Value, GoalSource, Options)
	end

	function Creator.Snap(Target, Property, Value)
		Flipper.Snap(Target, Property, Value)
	end

	function Creator.Stagger(Objects, Property, Value, Interval, GoalSource, Options)
		local Timeline = Flipper.TimelineMotor.New()

		for Index, Object in ipairs(Objects) do
			Timeline:Cue((Index - 1) * (Interval or 0.04), function()
				Flipper.Animate(Object, Property, Value, GoalSource, Options)
			end)
		end

		Timeline:Play()

		return Timeline
	end

	function Creator.Gradient(Stops, Properties)
		local ColorKeys = {}
		local TransparencyKeys = {}

		for Key, Stop in next, Stops do
			local Position = Stop.Position or tonumber(Key)

			if Position then
				Position = math.clamp(Position / 100, 0, 1)

				local Color = Stop.Color
				if typeof(Color) == "string" then
					Color = Color3.fromHex(Color)
				end

				table.insert(ColorKeys, ColorSequenceKeypoint.new(Position, Color))
				table.insert(TransparencyKeys, NumberSequenceKeypoint.new(Position, Stop.Transparency or 0))
			end
		end

		assert(#ColorKeys >= 2, "Gradient requires at least 2 keypoints")

		local function ByTime(First, Second)
			return First.Time < Second.Time
		end

		table.sort(ColorKeys, ByTime)
		table.sort(TransparencyKeys, ByTime)

		local Data = {
			Color = ColorSequence.new(ColorKeys),
			Transparency = NumberSequence.new(TransparencyKeys),
		}

		for Key, Value in pairs(Properties or {}) do
			Data[Key] = Value
		end

		return Data
	end

	function Creator.Color3ToHSB(Color)
		local Red, Green, Blue = Color.R, Color.G, Color.B
		local Maximum = math.max(Red, Green, Blue)
		local Minimum = math.min(Red, Green, Blue)
		local Delta = Maximum - Minimum

		local Hue = 0

		if Delta ~= 0 then
			if Maximum == Red then
				Hue = (Green - Blue) / Delta % 6
			elseif Maximum == Green then
				Hue = (Blue - Red) / Delta + 2
			else
				Hue = (Red - Green) / Delta + 4
			end

			Hue = Hue * 60
		end

		return {
			h = math.floor(Hue + 0.5),
			s = Maximum == 0 and 0 or Delta / Maximum,
			b = Maximum,
		}
	end

	function Creator.GetPerceivedBrightness(Color)
		return 0.299 * Color.R + 0.587 * Color.G + 0.114 * Color.B
	end

	function Creator.GetTextColorForHSB(Color, Contrast)
		local Hue = Creator.Color3ToHSB(Color).h

		if Creator.GetPerceivedBrightness(Color) > (Contrast or 0.5) then
			return Color3.fromHSV(Hue / 360, 0, 0.05)
		end

		return Color3.fromHSV(Hue / 360, 0, 0.98)
	end

	function Creator.GetAverageColor(Gradient)
		local Red, Green, Blue = 0, 0, 0
		local Keypoints = Gradient.Color.Keypoints

		for _, Keypoint in ipairs(Keypoints) do
			Red = Red + Keypoint.Value.R
			Green = Green + Keypoint.Value.G
			Blue = Blue + Keypoint.Value.B
		end

		return Color3.new(Red / #Keypoints, Green / #Keypoints, Blue / #Keypoints)
	end

	function Creator.Mix(First, Second, Alpha)
		return First:Lerp(Second, math.clamp(Alpha, 0, 1))
	end

	function Creator.Lighten(Color, Amount)
		return Color:Lerp(Color3.new(1, 1, 1), math.clamp(Amount, 0, 1))
	end

	function Creator.Darken(Color, Amount)
		return Color:Lerp(Color3.new(0, 0, 0), math.clamp(Amount, 0, 1))
	end

	function Creator.ToHex(Color)
		return "#" .. Color:ToHex()
	end

	function Creator.FromHex(Hex)
		return Color3.fromHex(Hex)
	end

	local ImageToBackground = {
		ImageColor3 = "BackgroundColor3",
		ImageTransparency = "BackgroundTransparency",
	}

	local StyleKeys = {
		BackgroundColor3 = true,
		BackgroundTransparency = true,
		ImageColor3 = true,
		ImageTransparency = true,
		ThemeTag = true,
	}

	local function ParseShape(ShapeType)
		local Name, Suffix = string.match(ShapeType or "Squircle", "^(%a+)(.*)$")
		Name = Name or "Squircle"

		local Corners = {}
		for Corner in string.gmatch(Suffix or "", "%-(%u%u)") do
			Corners[Corner] = true
		end

		local IsHorizontal = string.sub(Name, -1) == "H" and Name ~= "H"
		local IsSquare = Name == "Square"

		if IsHorizontal then
			if Corners.TL and Corners.TR and not Corners.BL and not Corners.BR then
				Corners = { TL = true, BL = true }
			elseif Corners.BL and Corners.BR and not Corners.TL and not Corners.TR then
				Corners = { TR = true, BR = true }
			end
		end

		return IsSquare, Corners
	end

	function Creator.NewRoundFrame(Radius, ShapeType, Properties, Children, IsButton)
		Properties = Properties or {}

		local IsSquare, Corners = ParseShape(ShapeType)
		local ClassName = IsButton and "TextButton" or "Frame"
		local Count = (Corners.TL and 1 or 0) + (Corners.TR and 1 or 0) + (Corners.BL and 1 or 0) + (Corners.BR and 1 or 0)
		local Rounded = Radius or 0

		if IsSquare then
			Rounded = 0
		end

		local FlatTop = Count == 2 and Corners.BL and Corners.BR
		local FlatBottom = Count == 2 and Corners.TL and Corners.TR
		local FlatLeft = Count == 2 and Corners.TR and Corners.BR
		local FlatRight = Count == 2 and Corners.TL and Corners.BL
		local IsPartial = Rounded > 0 and (FlatTop or FlatBottom or FlatLeft or FlatRight)

		local RootProperties = {}
		local FillProperties = {}

		for Key, Value in pairs(Properties) do
			if StyleKeys[Key] then
				if Key == "ThemeTag" then
					local Mapped = {}
					for TagProperty, TagKey in pairs(Value) do
						Mapped[ImageToBackground[TagProperty] or TagProperty] = TagKey
					end

					FillProperties.ThemeTag = Mapped
				else
					FillProperties[ImageToBackground[Key] or Key] = Value
				end
			else
				RootProperties[Key] = Value
			end
		end

		if not IsPartial then
			for Key, Value in pairs(FillProperties) do
				RootProperties[Key] = Value
			end

			local Object = New(ClassName, RootProperties, {
				New("UICorner", { CornerRadius = UDim.new(0, Rounded) }),
			})

			for _, Child in ipairs(Children or {}) do
				Child.Parent = Object
			end

			return Object, Object
		end

		RootProperties.BackgroundTransparency = 1
		RootProperties.ClipsDescendants = true

		local Root = New(ClassName, RootProperties)

		local OffsetX = FlatLeft and -Rounded or 0
		local OffsetY = FlatTop and -Rounded or 0
		local ExtendX = (FlatLeft or FlatRight) and Rounded or 0
		local ExtendY = (FlatTop or FlatBottom) and Rounded or 0

		FillProperties.Name = "Fill"
		FillProperties.Position = UDim2.fromOffset(OffsetX, OffsetY)
		FillProperties.Size = UDim2.new(1, ExtendX, 1, ExtendY)
		FillProperties.ZIndex = 0
		FillProperties.Parent = Root

		local Fill = New("Frame", FillProperties, {
			New("UICorner", { CornerRadius = UDim.new(0, Rounded) }),
		})

		for _, Child in ipairs(Children or {}) do
			Child.Parent = Root
		end

		return Root, Fill
	end

	local ActiveDrag = nil

	local function IsPointerStart(Input)
		return Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch
	end

	function Creator.SetDraggable(Can)
		Creator.CanDraggable = Can
	end

	function Creator.Drag(MainFrame, DragFrames, OnDrag, Options)
		Options = Options or {}

		local Token = {}
		local Handles = typeof(DragFrames) == "table" and DragFrames or { MainFrame }
		local Module = { CanDraggable = true }
		local DragScope = Creator.Maid:Child()

		local Dragging = false
		local ActiveInput
		local StartPosition
		local StartFramePosition

		local function Update(Input)
			local Delta = (Input.Position - StartPosition) / math.max(Creator.UIScale, 0.01)

			local Goal = UDim2.new(
				StartFramePosition.X.Scale,
				StartFramePosition.X.Offset + Delta.X,
				StartFramePosition.Y.Scale,
				StartFramePosition.Y.Offset + Delta.Y
			)

			if Options.Smooth and Options.Smooth > 0 then
				Creator.Tween(MainFrame, Options.Smooth, { Position = Goal }):Play()
			else
				MainFrame.Position = Goal
			end
		end

		for _, Handle in ipairs(Handles) do
			DragScope:Connect(Handle.InputBegan, function(Input)
				if not Module.CanDraggable or not Creator.CanDraggable or Dragging then
					return
				end

				if not IsPointerStart(Input) or (ActiveDrag and ActiveDrag ~= Token) then
					return
				end

				ActiveDrag = Token
				Dragging = true
				ActiveInput = Input
				StartPosition = Input.Position
				StartFramePosition = MainFrame.Position

				if OnDrag then
					OnDrag(true, Handle)
				end
			end)
		end

		DragScope:Connect(UserInputService.InputChanged, function(Input)
			if not Dragging or ActiveDrag ~= Token or not Module.CanDraggable then
				return
			end

			local MouseMoved = ActiveInput.UserInputType == Enum.UserInputType.MouseButton1
				and Input.UserInputType == Enum.UserInputType.MouseMovement
			local TouchMoved = ActiveInput.UserInputType == Enum.UserInputType.Touch and Input == ActiveInput

			if MouseMoved or TouchMoved then
				Update(Input)
			end
		end)

		DragScope:Connect(UserInputService.InputEnded, function(Input)
			if not Dragging or ActiveDrag ~= Token then
				return
			end

			local MouseReleased = ActiveInput.UserInputType == Enum.UserInputType.MouseButton1
				and Input.UserInputType == Enum.UserInputType.MouseButton1

			if Input == ActiveInput or MouseReleased then
				ActiveDrag = nil
				Dragging = false
				ActiveInput = nil

				if OnDrag then
					OnDrag(false, nil)
				end
			end
		end)

		function Module:Set(Value)
			Module.CanDraggable = Value
		end

		function Module:Destroy()
			if ActiveDrag == Token then
				ActiveDrag = nil
			end

			DragScope:Destroy()
		end

		return Module
	end

	function Creator.Resize(Target, Handle, Options)
		Options = Options or {}

		local Minimum = Options.Min or Vector2.new(200, 150)
		local Maximum = Options.Max or Vector2.new(math.huge, math.huge)
		local ResizeScope = Creator.Maid:Child()
		local Resizing = false
		local ActiveInput
		local StartPosition
		local StartSize

		ResizeScope:Connect(Handle.InputBegan, function(Input)
			if IsPointerStart(Input) and not Resizing then
				Resizing = true
				ActiveInput = Input
				StartPosition = Input.Position
				StartSize = Vector2.new(Target.AbsoluteSize.X, Target.AbsoluteSize.Y) / math.max(Creator.UIScale, 0.01)

				if Options.OnResize then
					Options.OnResize(true, StartSize)
				end
			end
		end)

		ResizeScope:Connect(UserInputService.InputChanged, function(Input)
			if not Resizing then
				return
			end

			local MouseMoved = ActiveInput.UserInputType == Enum.UserInputType.MouseButton1
				and Input.UserInputType == Enum.UserInputType.MouseMovement
			local TouchMoved = ActiveInput.UserInputType == Enum.UserInputType.Touch and Input == ActiveInput

			if MouseMoved or TouchMoved then
				local Delta = (Input.Position - StartPosition) / math.max(Creator.UIScale, 0.01)
				local Width = math.clamp(StartSize.X + Delta.X, Minimum.X, Maximum.X)
				local Height = math.clamp(StartSize.Y + Delta.Y, Minimum.Y, Maximum.Y)

				Target.Size = UDim2.fromOffset(Width, Height)

				if Options.OnResize then
					Options.OnResize(true, Vector2.new(Width, Height))
				end
			end
		end)

		ResizeScope:Connect(UserInputService.InputEnded, function(Input)
			if Resizing and (Input == ActiveInput or Input.UserInputType == Enum.UserInputType.MouseButton1) then
				Resizing = false
				ActiveInput = nil

				if Options.OnResize then
					Options.OnResize(false, Vector2.new(Target.AbsoluteSize.X, Target.AbsoluteSize.Y))
				end
			end
		end)

		return ResizeScope
	end

	function Creator.Ripple(Button, Options)
		Options = Options or {}

		local Container = Options.Container or Button
		local Color = Options.Color or Color3.new(1, 1, 1)
		local Transparency = Options.Transparency or 0.85
		local Duration = Options.Duration or 0.5

		Container.ClipsDescendants = true

		return Creator.Maid:Connect(Button.InputBegan, function(Input)
			if not IsPointerStart(Input) then
				return
			end

			local Origin = Vector2.new(Input.Position.X, Input.Position.Y) - Container.AbsolutePosition
			local Diameter = math.max(Container.AbsoluteSize.X, Container.AbsoluteSize.Y) * 2.4

			local Circle = New("Frame", {
				Name = "Ripple",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(Origin.X, Origin.Y),
				Size = UDim2.fromOffset(0, 0),
				BackgroundColor3 = Color,
				BackgroundTransparency = Transparency,
				ZIndex = Container.ZIndex + 5,
				Parent = Container,
			}, {
				New("UICorner", { CornerRadius = UDim.new(1, 0) }),
			})

			local Animation = Creator.Tween(Circle, Duration, {
				Size = UDim2.fromOffset(Diameter, Diameter),
				BackgroundTransparency = 1,
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

			Animation.Completed:Once(function()
				Circle:Destroy()
			end)

			Animation:Play()
		end)
	end

	function Creator.Shadow(Parent, Options)
		Options = Options or {}

		local Spread = Options.Spread or 24

		return New("ImageLabel", {
			Name = "Shadow",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, Options.OffsetY or 4),
			Size = UDim2.new(1, Spread * 2, 1, Spread * 2),
			Image = Options.Image or "rbxassetid://6014261993",
			ImageColor3 = Options.Color or Color3.new(0, 0, 0),
			ImageTransparency = Options.Transparency or 0.55,
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(49, 49, 450, 450),
			ZIndex = Options.ZIndex or 0,
			ThemeTag = Options.ThemeTag,
			Parent = Parent,
		})
	end

	function Creator.Marquee(Label, Options)
		Options = Options or {}

		local Speed = Options.Speed or 35
		local Pause = Options.Pause or 2
		local Handle = { Active = true }

		local Container = New("Frame", {
			Name = "MarqueeContainer",
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Size = Label.Size,
			Position = Label.Position,
			AnchorPoint = Label.AnchorPoint,
			LayoutOrder = Label.LayoutOrder,
			ZIndex = Label.ZIndex,
			Visible = Label.Visible,
			Parent = Label.Parent,
		})

		Label.TextWrapped = false
		Label.AutomaticSize = Enum.AutomaticSize.X
		Label.AnchorPoint = Vector2.zero
		Label.Position = UDim2.fromScale(0, 0)
		Label.Size = UDim2.fromScale(0, 1)
		Label.Parent = Container

		Handle.Container = Container

		Handle.Thread = task.spawn(function()
			while Handle.Active and Label.Parent do
				local Overflow = Label.AbsoluteSize.X - Container.AbsoluteSize.X

				if Overflow > 1 then
					Label.Position = UDim2.fromScale(0, 0)
					task.wait(Pause)

					local Forward = Creator.Tween(
						Label,
						Overflow / Speed,
						{ Position = UDim2.fromOffset(-Overflow - 4, 0) },
						Enum.EasingStyle.Linear
					)
					Forward:Play()
					Forward.Completed:Wait()

					task.wait(Pause)

					Creator.Tween(Label, 0.4, { Position = UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Quad):Play()
					task.wait(0.9)
				else
					Label.Position = UDim2.fromScale(0, 0)
					task.wait(1)
				end
			end
		end)

		function Handle:Stop()
			Handle.Active = false
			pcall(task.cancel, Handle.Thread)
		end

		Creator.Maid:Add(Handle)
		Handle.Destroy = Handle.Stop

		return Handle
	end

	function Creator.Init(Library, Options)
		Options = Options or {}

		Creator.Library = Library

		if Library and typeof(Library.UIScale) == "number" then
			Creator.UIScale = Library.UIScale
		end

		if Options.Theme then
			Creator.SetTheme(Options.Theme)
		end

		if Options.Font then
			Creator.UpdateFont(Options.Font)
		end

		return Creator
	end

	return Creator
end)

local Creator = Require("Creator")

Creator.ImportThemes(Themes)

for _, Name in ipairs(Themes.Names) do
	if Name ~= "Dark" then
		Themes[Name].Extends = "Dark"
	end
end

Creator.SetTheme(Library.Theme)
Creator.Init(Library)

local Guard = Creator.Guard
Library.Guard = Guard

local HoverGate = {}
Library.HoverGate = HoverGate

do
	local GuiService = cloneref(game:GetService("GuiService"))
	local Tracked = {}
	local Count = 0
	local Poll = nil
	local Cache = {}

	local function Blocks(Item)
		if not Item:IsA("GuiObject") or not Item.Visible then
			return false
		end

		if Item:IsA("GuiButton") or Item:IsA("TextBox") or Item:IsA("ScrollingFrame") or Item.Active then
			return true
		end

		if Item.BackgroundTransparency < 1 then
			return true
		end

		if Item:IsA("ImageLabel") and Item.Image ~= "" and Item.ImageTransparency < 1 then
			return true
		end

		return Item:IsA("TextLabel") and Item.Text ~= "" and Item.TextTransparency < 1
	end

	local function Sample(Container)
		local Now = os.clock()
		local Cached = Cache[Container]

		if Cached and Now - Cached.Time < 0.008 then
			return Cached.Lists
		end

		local Location = UserInputService:GetMouseLocation()
		local Inset = GuiService:GetGuiInset()
		local Lists = {}

		for Index, Point in ipairs({ Location, Location - Inset }) do
			local Success, List = pcall(Container.GetGuiObjectsAtPosition, Container, Point.X, Point.Y)

			Lists[Index] = Success and List or {}
		end

		Cache[Container] = { Time = Now, Lists = Lists }

		return Lists
	end

	function HoverGate.Covered(Object)
		if typeof(Object) ~= "Instance" or not Object.Parent then
			return false
		end

		local Container = Object:FindFirstAncestorWhichIsA("BasePlayerGui")

		if not Container then
			return false
		end

		for _, List in ipairs(Sample(Container)) do
			local Blocked = false

			for _, Item in ipairs(List) do
				if Item == Object or Item:IsDescendantOf(Object) then
					return Blocked
				end

				if not Blocked and not Object:IsDescendantOf(Item) and Blocks(Item) then
					Blocked = true
				end
			end
		end

		return false
	end

	local function Refresh(Entry)
		local Want = Entry.Inside and not HoverGate.Covered(Entry.Object)

		if Want == Entry.Hot then
			return
		end

		Entry.Hot = Want

		local Handler = Want and Entry.OnEnter or Entry.OnLeave

		if Handler then
			Handler()
		end
	end

	local function Track(Entry)
		if Tracked[Entry] then
			return
		end

		Tracked[Entry] = true
		Count += 1

		if not Poll then
			Poll = RunService.Heartbeat:Connect(function()
				for Item in pairs(table.clone(Tracked)) do
					Refresh(Item)
				end
			end)
		end
	end

	local function Untrack(Entry)
		if not Tracked[Entry] then
			return
		end

		Tracked[Entry] = nil
		Count -= 1

		if Count <= 0 and Poll then
			Poll:Disconnect()
			Poll = nil
			table.clear(Cache)
		end
	end

	function HoverGate.Bind(Object, OnEnter, OnLeave)
		local Entry = {
			Object = Object,
			OnEnter = OnEnter,
			OnLeave = OnLeave,
			Inside = false,
			Hot = false,
		}

		Creator.AddSignal(Object.MouseEnter, function()
			Entry.Inside = true
			Track(Entry)
			Refresh(Entry)
		end)

		Creator.AddSignal(Object.MouseLeave, function()
			Entry.Inside = false
			Refresh(Entry)
			Untrack(Entry)
		end)

		Creator.AddSignal(Object.Destroying, function()
			Untrack(Entry)
		end)

		return Entry
	end
end

local New = Creator.New

local GUI = New("ScreenGui", {
	Name = "Interface",
	DisplayOrder = 999999,
	IgnoreGuiInset = true,
	Parent = IsStudio and LocalPlayer.PlayerGui or CoreGui,
})
ProtectGui(GUI)

Library.GUI = GUI
Library.Flipper = Flipper
Library.Creator = Creator

function Library:SafeCallback(Function, ...)
	if not Function then
		return
	end

	local Success, Result = pcall(Function, ...)

	if not Success then
		local Message = tostring(Result)
		local _, Position = Message:find(":%d+: ")

		warn(`Fluent:SafeCallback: Callback failed: {Position and Message:sub(Position + 1) or Message}`)
	end
end

function Library:Round(Number, Factor)
	if Factor == 0 then
		return math.floor(Number)
	end

	Number = tostring(Number)

	return Number:find("%.") and tonumber(Number:sub(1, Number:find("%.") + Factor)) or Number
end

function Library:GetThemeValue(Tag)
	return Creator.GetThemeProperty(Tag)
end

function Library:GetThemeProperty(Tag)
	return Creator.GetThemeProperty(Tag)
end

function Library:OnThemeChanged(Callback)
	table.insert(Library.ThemeChangedCallbacks, Callback)
end

local GradientAnimator = Creator.GradientAnimator

local BackgroundImage
local LastBackgroundTheme

local function PickBackground(Theme)
	local Pool = Theme.Backgrounds

	if typeof(Pool) ~= "table" or #Pool == 0 then
		return
	end

	local Candidates = {}

	for _, Id in ipairs(Pool) do
		if Id ~= Theme.Background then
			table.insert(Candidates, Id)
		end
	end

	if #Candidates == 0 then
		Candidates = Pool
	end

	Theme.Background = Candidates[math.random(1, #Candidates)]
end

local function ApplyBackground(Theme)
	local Window = Library.Window
	local Frame = Window and Window.AcrylicPaint and Window.AcrylicPaint.Frame

	if not Frame then
		return
	end

	if Theme and Theme.Name ~= LastBackgroundTheme then
		if LastBackgroundTheme ~= nil then
			PickBackground(Theme)
		end

		LastBackgroundTheme = Theme.Name
	end

	local Image = BackgroundImage
	local Value = Theme and Theme.Background ~= nil and tostring(Theme.Background) or ""

	if Value == "" or not Library.BackgroundVisible then
		if Image then
			Image:Destroy()
			BackgroundImage = nil
		end

		return
	end

	if not Image or not Image.Parent then
		Image = New("ImageLabel", {
			Name = "ThemeBackground",
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 0,
			Parent = Frame,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
		})

		BackgroundImage = Image
	end

	if Image.Image ~= Value then
		Image.Image = Value
	end

	Image.ImageTransparency = Library.BackgroundTransparencyAmount or Theme.BackgroundTransparency or 0
	Image.ImageRectOffset = Theme.BackgroundImagesRectPosition or Vector2.zero
	Image.ImageRectSize = Theme.BackgroundImagesRectSize or Vector2.zero
end

local function RefreshThemeEffects()
	local Theme = Themes[Library.Theme]
	local Window = Library.Window

	if not Theme or not Window or not Window.AcrylicPaint then
		return
	end

	local Steps = {
		function()
			ApplyBackground(Theme)
		end,
		function()
			GradientAnimator.Apply(Theme, Window.AcrylicPaint.Frame, {
				Animated = Library.Animated,
				Active = function()
					return not Window.Minimized
				end,
			})
		end,
		function()
			Library.ShineEnabled = Theme.ShineEnabled == true

			if Theme.ButtonGradient then
				getgenv().ButtonGradients = Theme.ButtonGradient
				Library.ButtonGradients = Theme.ButtonGradient
			end
		end,
	}

	for _, Step in ipairs(Steps) do
		local Success, Error = pcall(Step)

		if not Success then
			warn(`Fluent:Theme: Change callback failed: {Error}`)
		end
	end
end

Creator.OnThemeChange(RefreshThemeEffects)

function Library:ToggleAnimated(Value)
	Library.Animated = Value == true
	GradientAnimator.SetAnimated(Library.Animated)
end

local function NotifyBackground()
	for _, Callback in ipairs(Library.BackgroundChangedCallbacks) do
		Library:SafeCallback(Callback, Library:HasBackground())
	end
end

function Library:ToggleBackground(Value)
	Library.BackgroundVisible = Value
	ApplyBackground(Themes[Library.Theme])
	NotifyBackground()
end

function Library:HasBackground()
	local Theme = Themes[Library.Theme]

	return Library.BackgroundVisible ~= false
		and Theme ~= nil
		and Theme.Background ~= nil
		and tostring(Theme.Background) ~= ""
end

function Library:OnBackgroundChanged(Callback)
	table.insert(Library.BackgroundChangedCallbacks, Callback)
end

function Library:GetThemeBackgroundTransparency()
	local Theme = Themes[Library.Theme]

	return Theme and Theme.BackgroundTransparency or 0
end

function Library:GetBackgroundTransparency()
	return Library.BackgroundTransparencyAmount or Library:GetThemeBackgroundTransparency()
end

function Library:SetBackgroundTransparency(Amount)
	if Amount == nil then
		Library.BackgroundTransparencyAmount = nil
	else
		Library.BackgroundTransparencyAmount = math.clamp(tonumber(Amount) or 0, 0, 1)
	end

	if BackgroundImage and BackgroundImage.Parent then
		BackgroundImage.ImageTransparency = Library:GetBackgroundTransparency()
	end
end

Define("IconService", function()
	local Signal = Require("Flipper.Signal")

	local IconService = {
		BaseUrl = "https://raw.githubusercontent.com/Majorise/Icons/refs/heads/main/",
		CacheFolder = "Majorise/IconCache",
		CacheLifetime = 604800,
		RetryDelay = 15,
		UseDiskCache = true,
		AsyncLoading = false,
		IconsType = "lucide",
		New = nil,
		IconThemeTag = nil,
		Packs = {},
		Failed = {},
		PackLoaded = Signal.New(),
	}

	local Registry = {
		lucide = "Lucide.lua",
		solar = "Solar.lua",
		craft = "Craft.lua",
		geist = "Geist.lua",
		sfsymbols = "Sfsymbols.lua",
		gravity = "Gravity.lua",
		hero = "Hero.lua",
		feather = "Feather.lua",
		bootstrap = "Bootstrap.lua",
		phosphor = "Phosphor.lua",
		tabler = "Tabler.lua",
		pixelart = "PixelArt.lua",
		prime = "Prime.lua",
		remix = "Remix.lua",
		googlematerial = "Material.lua",
		["fluent.filled"] = "Fluent-Filled.lua",
		["fluent.outlined"] = "Fluent-Outlined.lua",
		["majestic.line"] = "Majestic-Line.lua",
		["majestic.solid"] = "Majestic-Solid.lua",
	}

	local Aliases = {
		gmi = "googlematerial",
		google = "googlematerial",
		googlematerialicons = "googlematerial",
		fluent = "fluent.filled",
		fluentfilled = "fluent.filled",
		fluentoutlined = "fluent.outlined",
		majestic = "majestic.line",
		pixelarts = "pixelart",
		pixelartsicons = "pixelart",
		primeicons = "prime",
		["prime-icons"] = "prime",
		heroicons = "hero",
		sf = "sfsymbols",
		sfsymbol = "sfsymbols",
		phosphoricons = "phosphor",
		remixicon = "remix",
	}

	local LucideRenames = {
		["home"] = "house",
		["alert-triangle"] = "triangle-alert",
		["alert-circle"] = "circle-alert",
		["alert-octagon"] = "octagon-alert",
		["check-circle"] = "circle-check-big",
		["check-circle-2"] = "circle-check",
		["x-circle"] = "circle-x",
		["help-circle"] = "circle-question-mark",
		["plus-circle"] = "circle-plus",
		["minus-circle"] = "circle-minus",
		["play-circle"] = "circle-play",
		["pause-circle"] = "circle-pause",
		["stop-circle"] = "circle-stop",
		["check-square"] = "square-check-big",
		["x-square"] = "square-x",
		["plus-square"] = "square-plus",
		["minus-square"] = "square-minus",
		["unlock"] = "lock-open",
		["filter"] = "funnel",
		["edit"] = "square-pen",
		["edit-2"] = "pen",
		["edit-3"] = "pen-line",
		["more-horizontal"] = "ellipsis",
		["more-vertical"] = "ellipsis-vertical",
		["loader-2"] = "loader-circle",
		["bar-chart"] = "chart-no-axes-column-increasing",
		["bar-chart-2"] = "chart-no-axes-column",
		["bar-chart-3"] = "chart-column",
		["pie-chart"] = "chart-pie",
		["line-chart"] = "chart-line",
		["sliders"] = "sliders-vertical",
		["grid"] = "grid-3x3",
		["layout"] = "panels-top-left",
		["user-circle"] = "circle-user",
		["user-circle-2"] = "circle-user-round",
		["arrow-up-circle"] = "circle-arrow-up",
		["arrow-down-circle"] = "circle-arrow-down",
		["arrow-left-circle"] = "circle-arrow-left",
		["arrow-right-circle"] = "circle-arrow-right",
		["wand-2"] = "wand-sparkles",
		["stars"] = "sparkles",
	}

	local MaterialStyles = {
		default = { Name = "Default", Scales = 4 },
		outlined = { Name = "Outlined", Scales = 2 },
		round = { Name = "Round", Scales = 2 },
		sharp = { Name = "Sharp", Scales = 2 },
		twotone = { Name = "Twotone", Scales = 2 },
	}

	local MaterialSizes = { [18] = true, [24] = true, [36] = true, [48] = true }

	local WatchedClasses = { ImageLabel = true, ImageButton = true }

	local function GetRequestFunction()
		return (syn and syn.request) or http_request or request or (http and http.request) or (fluxus and fluxus.request)
	end

	local function Fetch(Url)
		local Success, Body = pcall(function()
			return game:HttpGet(Url, true)
		end)

		if Success and typeof(Body) == "string" and #Body > 0 then
			return Body
		end

		local RequestFunction = GetRequestFunction()
		if RequestFunction then
			local RequestSuccess, Response = pcall(RequestFunction, { Url = Url, Method = "GET" })
			if RequestSuccess and typeof(Response) == "table" and Response.Body and (Response.StatusCode or 200) == 200 then
				return Response.Body
			end
		end

		local ServiceSuccess, ServiceBody = pcall(function()
			return HttpService:GetAsync(Url)
		end)

		if ServiceSuccess and typeof(ServiceBody) == "string" and #ServiceBody > 0 then
			return ServiceBody
		end

		return nil
	end

	local function CanUseDisk()
		return IconService.UseDiskCache
			and typeof(isfile) == "function"
			and typeof(readfile) == "function"
			and typeof(writefile) == "function"
			and typeof(makefolder) == "function"
			and typeof(isfolder) == "function"
	end

	local function EnsureFolder(Path)
		local Built = ""

		for Segment in string.gmatch(Path, "[^/]+") do
			Built = Built == "" and Segment or (Built .. "/" .. Segment)

			if not isfolder(Built) then
				makefolder(Built)
			end
		end
	end

	local function GetCachePath(Key)
		return IconService.CacheFolder .. "/" .. string.gsub(Key, "[^%w%.%-_]", "_") .. ".lua"
	end

	local function ReadDisk(Key)
		if not CanUseDisk() then
			return nil, false
		end

		local Path = GetCachePath(Key)
		if not isfile(Path) then
			return nil, false
		end

		local Success, Content = pcall(readfile, Path)
		if not Success or typeof(Content) ~= "string" then
			return nil, false
		end

		local Stamp, Body = string.match(Content, "^%-%-STAMP:(%d+)\n(.*)$")
		if not Stamp then
			return nil, false
		end

		local Fresh = os.time() - tonumber(Stamp) < IconService.CacheLifetime

		return Body, Fresh
	end

	local function WriteDisk(Key, Body)
		if not CanUseDisk() then
			return
		end

		pcall(function()
			EnsureFolder(IconService.CacheFolder)
			writefile(GetCachePath(Key), "--STAMP:" .. os.time() .. "\n" .. Body)
		end)
	end

	local function Execute(Body)
		local Loader = loadstring
		if typeof(Loader) ~= "function" then
			return nil
		end

		local CompileSuccess, Chunk = pcall(Loader, Body)
		if not CompileSuccess or typeof(Chunk) ~= "function" then
			return nil
		end

		local RunSuccess, Result = pcall(Chunk)
		if not RunSuccess or typeof(Result) ~= "table" then
			return nil
		end

		return Result
	end

	local function NormalizeAsset(Value)
		if typeof(Value) == "number" then
			return "rbxassetid://" .. tostring(Value)
		end

		if typeof(Value) == "string" and string.match(Value, "^%d+$") then
			return "rbxassetid://" .. Value
		end

		return Value
	end

	local function NormalizeKey(Name)
		return (string.gsub(string.lower(Name), "[%s%-_%.]", ""))
	end

	local function IsAssetString(Value)
		return string.find(Value, "^rbxassetid://") ~= nil
			or string.find(Value, "^rbxasset://") ~= nil
			or string.find(Value, "^rbxthumb://") ~= nil
			or string.find(Value, "^https?://") ~= nil
			or string.match(Value, "^%d+$") ~= nil
	end

	local function DetectKind(Raw)
		if typeof(Raw.Icons) == "table" then
			return "Sheet"
		end

		for _, Value in pairs(Raw) do
			local ValueType = typeof(Value)

			if ValueType == "table" then
				return "Direct"
			end

			return "Flat"
		end

		return "Flat"
	end

	local function GetSource(Pack)
		if Pack.Kind == "Sheet" then
			return Pack.Raw.Icons
		end

		return Pack.Raw
	end

	local function BuildData(Pack, Name, Source)
		local Entry = Source[Name]
		if Entry == nil then
			return nil
		end

		local Image
		local Offset = Vector2.zero
		local Size = Vector2.zero
		local Parts

		if Pack.Kind == "Flat" then
			Image = NormalizeAsset(Entry)
		else
			local Sheets = Pack.Kind == "Sheet" and Pack.Raw.Spritesheets or nil
			local Reference = Entry.Image

			if Sheets then
				Image = Sheets[Reference] or Sheets[tostring(Reference)] or Reference
			else
				Image = Reference
			end

			Image = NormalizeAsset(Image)
			Offset = Entry.ImageRectOffset or Entry.ImageRectPosition or Vector2.zero
			Size = Entry.ImageRectSize or Vector2.zero
			Parts = Entry.Parts
		end

		if typeof(Image) ~= "string" then
			return nil
		end

		return {
			Image = Image,
			ImageRectOffset = Offset,
			ImageRectPosition = Offset,
			ImageRectSize = Size,
			Parts = Parts,
			IsFlat = Pack.Kind == "Flat",
			Pack = Pack.Key,
			Name = Name,
		}
	end

	local function BuildIndex(Pack)
		if Pack.Index then
			return Pack.Index
		end

		local Index = {}

		for Name in pairs(GetSource(Pack)) do
			if typeof(Name) == "string" then
				local Normalized = NormalizeKey(Name)
				if not Index[Normalized] then
					Index[Normalized] = Name
				end
			end
		end

		Pack.Index = Index

		return Index
	end

	local function LookupInPack(Pack, Name)
		local Cached = Pack.Cache[Name]
		if Cached then
			return Cached
		end

		local Source = GetSource(Pack)
		local Data = BuildData(Pack, Name, Source)

		if not Data then
			local RealName = BuildIndex(Pack)[NormalizeKey(Name)]
			if RealName then
				Data = BuildData(Pack, RealName, Source)
			end
		end

		if not Data and Pack.Key == "lucide" then
			local Renamed = LucideRenames[string.lower(Name)]

			if Renamed then
				Data = BuildData(Pack, Renamed, Source)
			end
		end

		if Data then
			Pack.Cache[Name] = Data
		end

		return Data
	end

	local function CreatePack(Key, Raw)
		local Pack = {
			Key = Key,
			Raw = Raw,
			Cache = {},
			Index = nil,
			Names = nil,
		}

		Pack.Kind = DetectKind(Raw)

		return Pack
	end

	local function ResolveMaterial(Parts)
		local StyleKey = Parts[2] or "default"
		local Size = tonumber(Parts[3]) or 24
		local Scale = tonumber(Parts[4]) or 1

		local Style = MaterialStyles[StyleKey]
		if not Style or not MaterialSizes[Size] or Scale < 1 or Scale > Style.Scales then
			return nil
		end

		local Key = string.format("material.%s.%d.%d", StyleKey, Size, Scale)
		local Path = string.format("Material/%s%dPart%d.lua", Style.Name, Size, Scale)

		return Key, Path
	end

	local function ResolvePackKey(PackName)
		if typeof(PackName) ~= "string" then
			return nil
		end

		local Lowered = string.lower(PackName)

		if Registry[Lowered] then
			return Lowered
		end

		if Aliases[Lowered] then
			return Aliases[Lowered]
		end

		local Parts = string.split(Lowered, ".")

		if Parts[1] == "material" then
			local Key, Path = ResolveMaterial(Parts)
			if Key and not Registry[Key] then
				Registry[Key] = Path
			end

			return Key
		end

		return nil
	end

	function IconService.LoadPack(Key)
		local ResolvedKey = ResolvePackKey(Key)
		if not ResolvedKey then
			return nil
		end

		local Existing = IconService.Packs[ResolvedKey]
		if Existing then
			return Existing
		end

		local FailedAt = IconService.Failed[ResolvedKey]
		if FailedAt and os.clock() - FailedAt < IconService.RetryDelay then
			return nil
		end

		local Path = Registry[ResolvedKey]
		if typeof(Path) ~= "string" then
			return nil
		end

		local Raw
		local DiskBody, Fresh = ReadDisk(ResolvedKey)

		if DiskBody and Fresh then
			Raw = Execute(DiskBody)
		end

		if not Raw then
			local Body = Fetch(IconService.BaseUrl .. Path)

			if Body then
				Raw = Execute(Body)

				if Raw then
					WriteDisk(ResolvedKey, Body)
				end
			end

			if not Raw and DiskBody then
				Raw = Execute(DiskBody)
			end
		end

		if not Raw then
			IconService.Failed[ResolvedKey] = os.clock()
			warn(`Fluent:IconService: Pack failed to load: {ResolvedKey}`)

			return nil
		end

		local Pack = CreatePack(ResolvedKey, Raw)
		IconService.Packs[ResolvedKey] = Pack
		IconService.Failed[ResolvedKey] = nil
		IconService.PackLoaded:Fire(ResolvedKey)

		return Pack
	end

	function IconService.Preload(PackName, Callback)
		task.spawn(function()
			local Pack = IconService.LoadPack(PackName)

			if Callback then
				Callback(Pack ~= nil, Pack and Pack.Key or PackName)
			end
		end)
	end

	function IconService.PreloadAll(PackNames, Callback)
		local List = PackNames or IconService.GetPackList()
		local Remaining = #List

		if Remaining == 0 then
			if Callback then
				Callback()
			end

			return
		end

		for _, PackName in ipairs(List) do
			IconService.Preload(PackName, function()
				Remaining = Remaining - 1

				if Remaining == 0 and Callback then
					Callback()
				end
			end)
		end
	end

	function IconService.IsLoaded(PackName)
		local Key = ResolvePackKey(PackName)
		return Key ~= nil and IconService.Packs[Key] ~= nil
	end

	function IconService.GetPackList()
		local List = {}

		for Key, Path in pairs(Registry) do
			if not string.find(Key, "^material%.") then
				table.insert(List, Key)
			end
		end

		table.insert(List, "material")
		table.sort(List)

		return List
	end

	function IconService.GetLoadedPacks()
		local List = {}

		for Key in pairs(IconService.Packs) do
			table.insert(List, Key)
		end

		table.sort(List)

		return List
	end

	function IconService.RegisterPack(Key, Path)
		assert(typeof(Key) == "string" and typeof(Path) == "string", "RegisterPack expects (string, string)")

		Registry[string.lower(Key)] = Path
		IconService.Failed[string.lower(Key)] = nil
	end

	function IconService.RegisterVariantPack(Name, Variants, DefaultVariant)
		assert(typeof(Name) == "string" and typeof(Variants) == "table", "RegisterVariantPack expects (string, table)")

		local Base = string.lower(Name)

		for Variant, Path in pairs(Variants) do
			Registry[Base .. "." .. string.lower(Variant)] = Path
		end

		if DefaultVariant then
			Aliases[Base] = Base .. "." .. string.lower(DefaultVariant)
		end
	end

	function IconService.RegisterAlias(Alias, Key)
		Aliases[string.lower(Alias)] = string.lower(Key)
	end

	function IconService.AddIcons(PackName, IconsData)
		assert(typeof(PackName) == "string" and typeof(IconsData) == "table", "AddIcons expects (string, table)")

		local Key = string.lower(PackName)
		local Pack = IconService.Packs[Key]

		if not Pack then
			Pack = CreatePack(Key, {})
			Pack.Kind = "Direct"
			IconService.Packs[Key] = Pack
			Registry[Key] = Registry[Key] or true
		end

		for Name, Value in pairs(IconsData) do
			local ValueType = typeof(Value)

			if ValueType == "number" or (ValueType == "string" and IsAssetString(Value)) then
				Pack.Raw[Name] = {
					Image = NormalizeAsset(Value),
					ImageRectOffset = Vector2.zero,
					ImageRectSize = Vector2.zero,
				}
			elseif ValueType == "table" and Value.Image and Value.ImageRectSize and (Value.ImageRectPosition or Value.ImageRectOffset) then
				Pack.Raw[Name] = {
					Image = NormalizeAsset(Value.Image),
					ImageRectOffset = Value.ImageRectOffset or Value.ImageRectPosition,
					ImageRectSize = Value.ImageRectSize,
					Parts = Value.Parts,
				}
			else
				warn(`Fluent:IconService: AddIcons skipped invalid icon: {Name}`)
			end
		end

		Pack.Cache = {}
		Pack.Index = nil
		Pack.Names = nil

		return Pack
	end

	function IconService.SetIconsType(IconType)
		IconService.IconsType = IconType
	end

	function IconService.SetDefaultPack(IconType)
		IconService.IconsType = IconType
	end

	function IconService.GetDefaultPack()
		return IconService.IconsType
	end

	function IconService.Init(New, IconThemeTag)
		IconService.New = New
		IconService.IconThemeTag = IconThemeTag

		return IconService
	end

	local function Split(Input)
		local ColonIndex = string.find(Input, ":", 1, true)

		if ColonIndex then
			return string.sub(Input, 1, ColonIndex - 1), string.sub(Input, ColonIndex + 1)
		end

		if string.find(Input, "/", 1, true) then
			local Segments = string.split(Input, "/")

			if #Segments >= 3 then
				local VariantKey = ResolvePackKey(Segments[1] .. "." .. Segments[2])
				if VariantKey then
					return VariantKey, table.concat(Segments, "/", 3)
				end
			end

			if #Segments >= 2 and ResolvePackKey(Segments[1]) then
				return Segments[1], table.concat(Segments, "/", 2)
			end
		end

		return nil, Input
	end

	function IconService.Resolve(Input, PackHint)
		local InputType = typeof(Input)

		if InputType == "number" then
			return {
				Image = NormalizeAsset(Input),
				ImageRectOffset = Vector2.zero,
				ImageRectPosition = Vector2.zero,
				ImageRectSize = Vector2.zero,
				IsFlat = true,
				IsAsset = true,
			}
		end

		if InputType ~= "string" or Input == "" then
			return nil
		end

		if IsAssetString(Input) then
			return {
				Image = NormalizeAsset(Input),
				ImageRectOffset = Vector2.zero,
				ImageRectPosition = Vector2.zero,
				ImageRectSize = Vector2.zero,
				IsFlat = true,
				IsAsset = true,
			}
		end

		local PackName, Name = Split(Input)
		local Pack = IconService.LoadPack(PackName or PackHint or IconService.IconsType)

		if not Pack then
			return nil
		end

		return LookupInPack(Pack, Name)
	end

	function IconService.HasIcon(Input, PackHint)
		return IconService.Resolve(Input, PackHint) ~= nil
	end

	function IconService.Icon(Icon, Type, DefaultFormat)
		local Data = IconService.Resolve(Icon, Type)
		if not Data then
			return nil
		end

		if DefaultFormat == false and Data.IsFlat then
			return Data.Image
		end

		return { Data.Image, Data }
	end

	function IconService.Icon2(Icon, Type)
		return IconService.Icon(Icon, Type, true)
	end

	function IconService.GetIcon(Icon, Type)
		local Data = IconService.Resolve(Icon, Type)
		if not Data then
			return nil
		end

		return Data.Image, Data.ImageRectOffset, Data.ImageRectSize
	end

	function IconService.GetNames(PackName)
		local Pack = IconService.LoadPack(PackName or IconService.IconsType)
		if not Pack then
			return {}
		end

		if not Pack.Names then
			local Names = {}

			for Name in pairs(GetSource(Pack)) do
				if typeof(Name) == "string" then
					table.insert(Names, Name)
				end
			end

			table.sort(Names)
			Pack.Names = Names
		end

		return Pack.Names
	end

	function IconService.Search(Query, Options)
		Options = Options or {}

		local Needle = string.lower(Query or "")
		local Limit = Options.Limit or 50
		local PackList = Options.Packs or { Options.Pack or IconService.IconsType }
		local Results = {}

		for _, PackName in ipairs(PackList) do
			local Pack = IconService.LoadPack(PackName)

			if Pack then
				for _, Name in ipairs(IconService.GetNames(Pack.Key)) do
					local Lowered = string.lower(Name)
					local Position = string.find(Lowered, Needle, 1, true)

					if Position then
						table.insert(Results, {
							Name = Name,
							Pack = Pack.Key,
							Input = Pack.Key .. ":" .. Name,
							Score = (Position == 1 and 0 or 1000) + #Name,
						})
					end
				end
			end
		end

		table.sort(Results, function(First, Second)
			if First.Score ~= Second.Score then
				return First.Score < Second.Score
			end

			return First.Input < Second.Input
		end)

		for Index = #Results, Limit + 1, -1 do
			Results[Index] = nil
		end

		return Results
	end

	local function CreateLabel(Properties)
		if IconService.New then
			return IconService.New("ImageLabel", Properties)
		end

		local Label = Instance.new("ImageLabel")

		for Key, Value in pairs(Properties) do
			if Key ~= "ThemeTag" and Key ~= "Parent" then
				Label[Key] = Value
			end
		end

		Label.Parent = Properties.Parent

		return Label
	end

	local function ApplyData(Label, Data, PartStyler)
		Label.Image = Data.Image
		Label.ImageRectOffset = Data.ImageRectOffset
		Label.ImageRectSize = Data.ImageRectSize

		for _, Child in ipairs(Label:GetChildren()) do
			if Child:GetAttribute("IconPart") then
				Child:Destroy()
			end
		end

		if not Data.Parts then
			return
		end

		for Index, PartName in ipairs(Data.Parts) do
			local PartData = IconService.Resolve(PartName, Data.Pack)

			if PartData then
				local Style = PartStyler and PartStyler(Index + 1) or { ImageColor3 = Label.ImageColor3 }

				local Properties = {
					Name = "IconPart",
					Size = UDim2.fromScale(1, 1),
					BackgroundTransparency = 1,
					Image = PartData.Image,
					ImageRectOffset = PartData.ImageRectOffset,
					ImageRectSize = PartData.ImageRectSize,
					Parent = Label,
				}

				for Key, Value in pairs(Style) do
					Properties[Key] = Value
				end

				local Part = CreateLabel(Properties)
				Part:SetAttribute("IconPart", true)
			end
		end
	end

	local PngSignature = "\137PNG\r\n\26\n"

	local function IsPng(Bytes)
		return typeof(Bytes) == "string" and string.sub(Bytes, 1, 8) == PngSignature
	end

	local function Hash(Text)
		local First, Second = 2166136261, 5381

		for Index = 1, #Text do
			local Byte = string.byte(Text, Index)

			First = bit32.bxor(First, Byte)
			First = bit32.band(
				First
					+ bit32.lshift(First, 1)
					+ bit32.lshift(First, 4)
					+ bit32.lshift(First, 7)
					+ bit32.lshift(First, 8)
					+ bit32.lshift(First, 24),
				0xFFFFFFFF
			)
			Second = bit32.band(Second * 33 + Byte, 0xFFFFFFFF)
		end

		return string.format("%08x%08x", First, Second)
	end

	local function Extension(Bytes)
		local Head = string.sub(Bytes, 1, 12)

		if string.sub(Head, 1, 4) == "\137PNG" then
			return "png"
		elseif string.sub(Head, 1, 3) == "\255\216\255" then
			return "jpg"
		elseif string.sub(Head, 1, 3) == "GIF" then
			return "gif"
		elseif string.sub(Head, 1, 4) == "RIFF" and string.sub(Head, 9, 12) == "WEBP" then
			return "webp"
		elseif string.sub(Head, 1, 2) == "BM" then
			return "bmp"
		end

		return "png"
	end

	local function BuildHuffman(Lengths, Count)
		local Counts, Symbols, Offsets = {}, {}, {}

		for Length = 0, 15 do
			Counts[Length] = 0
		end

		for Symbol = 0, Count - 1 do
			Counts[Lengths[Symbol]] = Counts[Lengths[Symbol]] + 1
		end

		Offsets[1] = 0

		for Length = 1, 14 do
			Offsets[Length + 1] = Offsets[Length] + Counts[Length]
		end

		for Symbol = 0, Count - 1 do
			local Length = Lengths[Symbol]

			if Length ~= 0 then
				Symbols[Offsets[Length]] = Symbol
				Offsets[Length] = Offsets[Length] + 1
			end
		end

		return { Count = Counts, Symbol = Symbols }
	end

	local LengthBase = { 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258 }
	local LengthExtra = { 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0 }
	local DistanceBase = { 1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577 }
	local DistanceExtra = { 0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13 }
	local CodeOrder = { 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15 }
	local FixedLiteral, FixedDistance = nil, nil

	local function Inflate(Data, Start, Expected)
		local Output = buffer.create(Expected)
		local Written = 0
		local Position = Start
		local BitBuffer, BitCount = 0, 0

		local function Bits(Need)
			while BitCount < Need do
				local Byte = string.byte(Data, Position)

				if not Byte then
					assert(false, "PNG: unexpected end of data")
				end

				BitBuffer = bit32.bor(BitBuffer, bit32.lshift(Byte, BitCount))
				Position = Position + 1
				BitCount = BitCount + 8
			end

			local Value = bit32.band(BitBuffer, bit32.lshift(1, Need) - 1)

			BitBuffer = bit32.rshift(BitBuffer, Need)
			BitCount = BitCount - Need

			return Value
		end

		local function Decode(Table)
			local Code, First, Index = 0, 0, 0

			for Length = 1, 15 do
				Code = bit32.bor(Code, Bits(1))

				local Count = Table.Count[Length]

				if Code - Count < First then
					return Table.Symbol[Index + (Code - First)]
				end

				Index = Index + Count
				First = (First + Count) * 2
				Code = Code * 2
			end

			assert(false, "PNG: bad huffman code")
		end

		local function Put(Byte)
			if Written >= Expected then
				assert(false, "PNG: output overflow")
			end

			buffer.writeu8(Output, Written, Byte)
			Written = Written + 1
		end

		local function Codes(Literal, Distance)
			while true do
				local Symbol = Decode(Literal)

				if Symbol < 256 then
					Put(Symbol)
				elseif Symbol == 256 then
					return
				else
					Symbol = Symbol - 257

					local Length = LengthBase[Symbol + 1] + Bits(LengthExtra[Symbol + 1])
					local Slot = Decode(Distance)
					local Back = DistanceBase[Slot + 1] + Bits(DistanceExtra[Slot + 1])

					if Back > Written then
						assert(false, "PNG: bad distance")
					end

					for _ = 1, Length do
						Put(buffer.readu8(Output, Written - Back))
					end
				end
			end
		end

		repeat
			local Last = Bits(1)
			local Kind = Bits(2)

			if Kind == 0 then
				BitBuffer, BitCount = 0, 0

				local Size = string.byte(Data, Position) + string.byte(Data, Position + 1) * 256

				Position = Position + 4

				for _ = 1, Size do
					Put(string.byte(Data, Position))
					Position = Position + 1
				end
			elseif Kind == 1 then
				if not FixedLiteral then
					local Lengths = {}

					for Symbol = 0, 143 do
						Lengths[Symbol] = 8
					end

					for Symbol = 144, 255 do
						Lengths[Symbol] = 9
					end

					for Symbol = 256, 279 do
						Lengths[Symbol] = 7
					end

					for Symbol = 280, 287 do
						Lengths[Symbol] = 8
					end

					FixedLiteral = BuildHuffman(Lengths, 288)

					local Short = {}

					for Symbol = 0, 29 do
						Short[Symbol] = 5
					end

					FixedDistance = BuildHuffman(Short, 30)
				end

				Codes(FixedLiteral, FixedDistance)
			elseif Kind == 2 then
				local LiteralCount = Bits(5) + 257
				local DistanceCount = Bits(5) + 1
				local CodeCount = Bits(4) + 4
				local Lengths = {}

				for Index = 0, 18 do
					Lengths[Index] = 0
				end

				for Index = 1, CodeCount do
					Lengths[CodeOrder[Index]] = Bits(3)
				end

				local LengthTable = BuildHuffman(Lengths, 19)
				local All = {}
				local Index = 0

				while Index < LiteralCount + DistanceCount do
					local Symbol = Decode(LengthTable)

					if Symbol < 16 then
						All[Index] = Symbol
						Index = Index + 1
					else
						local Previous, Repeat = 0, 0

						if Symbol == 16 then
							Previous = All[Index - 1]
							Repeat = 3 + Bits(2)
						elseif Symbol == 17 then
							Repeat = 3 + Bits(3)
						else
							Repeat = 11 + Bits(7)
						end

						for _ = 1, Repeat do
							All[Index] = Previous
							Index = Index + 1
						end
					end
				end

				local Literal, Distance = {}, {}

				for Symbol = 0, LiteralCount - 1 do
					Literal[Symbol] = All[Symbol]
				end

				for Symbol = 0, DistanceCount - 1 do
					Distance[Symbol] = All[LiteralCount + Symbol]
				end

				Codes(BuildHuffman(Literal, LiteralCount), BuildHuffman(Distance, DistanceCount))
			else
				assert(false, "PNG: bad block")
			end
		until Last == 1

		return Output, Written
	end

	local function DecodePng(Bytes)
		if not IsPng(Bytes) then
			return nil, "not a PNG"
		end

		local Position = 9
		local Width, Height, Depth, Color, Interlace
		local Parts, Palette, Alpha = {}, {}, {}

		while Position < #Bytes do
			local Length = string.unpack(">I4", Bytes, Position)
			local Kind = string.sub(Bytes, Position + 4, Position + 7)
			local Body = string.sub(Bytes, Position + 8, Position + 7 + Length)

			if Kind == "IHDR" then
				Width, Height, Depth, Color, _, _, Interlace = string.unpack(">I4I4BBBBB", Body)
			elseif Kind == "PLTE" then
				for Index = 0, Length / 3 - 1 do
					Palette[Index] = { string.byte(Body, Index * 3 + 1, Index * 3 + 3) }
				end
			elseif Kind == "tRNS" then
				for Index = 1, #Body do
					Alpha[Index - 1] = string.byte(Body, Index)
				end
			elseif Kind == "IDAT" then
				table.insert(Parts, Body)
			elseif Kind == "IEND" then
				break
			end

			Position = Position + 12 + Length
		end

		if not Width or Width < 1 or Height < 1 or Width * Height > 4194304 then
			return nil, "unsupported size"
		end

		if Interlace ~= 0 then
			return nil, "interlaced PNG is not supported"
		end

		local Channels = ({ [0] = 1, [2] = 3, [3] = 1, [4] = 2, [6] = 4 })[Color]

		if not Channels then
			return nil, "unsupported color type"
		end

		local BitsPerPixel = Channels * Depth
		local Stride = math.ceil(Width * BitsPerPixel / 8)
		local Step = math.max(1, math.floor(BitsPerPixel / 8))
		local Expected = (Stride + 1) * Height
		local Joined = table.concat(Parts)
		local Success, Raw = pcall(Inflate, Joined, 3, Expected)

		if not Success then
			return nil, tostring(Raw)
		end

		for Row = 0, Height - 1 do
			local Base = Row * (Stride + 1)
			local Filter = buffer.readu8(Raw, Base)
			local Line = Base + 1
			local Above = Row > 0 and (Line - Stride - 1) or nil

			if Filter ~= 0 then
				for Index = 0, Stride - 1 do
					local Current = buffer.readu8(Raw, Line + Index)
					local Left = Index >= Step and buffer.readu8(Raw, Line + Index - Step) or 0
					local Up = Above and buffer.readu8(Raw, Above + Index) or 0
					local UpLeft = (Above and Index >= Step) and buffer.readu8(Raw, Above + Index - Step) or 0
					local Value

					if Filter == 1 then
						Value = Current + Left
					elseif Filter == 2 then
						Value = Current + Up
					elseif Filter == 3 then
						Value = Current + math.floor((Left + Up) / 2)
					else
						local Estimate = Left + Up - UpLeft
						local DistanceLeft = math.abs(Estimate - Left)
						local DistanceUp = math.abs(Estimate - Up)
						local DistanceCorner = math.abs(Estimate - UpLeft)

						if DistanceLeft <= DistanceUp and DistanceLeft <= DistanceCorner then
							Value = Current + Left
						elseif DistanceUp <= DistanceCorner then
							Value = Current + Up
						else
							Value = Current + UpLeft
						end
					end

					buffer.writeu8(Raw, Line + Index, Value % 256)
				end
			end
		end

		local Pixels = buffer.create(Width * Height * 4)
		local Scale = Depth < 8 and (255 / (bit32.lshift(1, Depth) - 1)) or 1

		local function Sample(Line, Index)
			if Depth == 8 then
				return buffer.readu8(Raw, Line + Index)
			elseif Depth == 16 then
				return buffer.readu8(Raw, Line + Index * 2)
			end

			local PerByte = 8 / Depth
			local Byte = buffer.readu8(Raw, Line + math.floor(Index / PerByte))
			local Shift = 8 - Depth - (Index % PerByte) * Depth

			return bit32.band(bit32.rshift(Byte, Shift), bit32.lshift(1, Depth) - 1)
		end

		for Row = 0, Height - 1 do
			local Line = Row * (Stride + 1) + 1

			for Column = 0, Width - 1 do
				local Out = (Row * Width + Column) * 4
				local R, G, B, A

				if Color == 6 then
					R, G, B, A = Sample(Line, Column * 4), Sample(Line, Column * 4 + 1), Sample(Line, Column * 4 + 2), Sample(Line, Column * 4 + 3)
				elseif Color == 2 then
					R, G, B, A = Sample(Line, Column * 3), Sample(Line, Column * 3 + 1), Sample(Line, Column * 3 + 2), 255
				elseif Color == 4 then
					R = Sample(Line, Column * 2)
					G, B, A = R, R, Sample(Line, Column * 2 + 1)
				elseif Color == 0 then
					R = math.floor(Sample(Line, Column) * Scale + 0.5)
					G, B, A = R, R, 255
				else
					local Index = Sample(Line, Column)
					local Entry = Palette[Index] or { 0, 0, 0 }

					R, G, B, A = Entry[1], Entry[2], Entry[3], Alpha[Index] or 255
				end

				buffer.writeu8(Pixels, Out, R)
				buffer.writeu8(Pixels, Out + 1, G)
				buffer.writeu8(Pixels, Out + 2, B)
				buffer.writeu8(Pixels, Out + 3, A)
			end
		end

		return Width, Height, Pixels
	end

	local Loaded = {}
	local Waiting = {}

	local function GetFileReader()
		return getcustomasset or getsynasset
	end

	local function Persist(Url, Bytes)
		if typeof(writefile) ~= "function" or typeof(GetFileReader()) ~= "function" then
			return nil
		end

		local Folder = Library.MainFolder
		local Name = "Image_" .. Hash(Url) .. "." .. Extension(Bytes)
		local Path = Name

		if typeof(Folder) == "string" and Folder ~= "" then
			if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
				EnsureFolder(Folder)
			end

			Path = Folder .. "/" .. Name
		end

		local Success = pcall(function()
			if typeof(isfile) ~= "function" or not isfile(Path) then
				writefile(Path, Bytes)
			end
		end)

		return Success and Path or nil
	end

	local function ReadCached(Url)
		if typeof(isfile) ~= "function" then
			return nil
		end

		local Folder = Library.MainFolder
		local Prefixes = {}

		if typeof(Folder) == "string" and Folder ~= "" then
			table.insert(Prefixes, Folder .. "/")
		end

		table.insert(Prefixes, "")

		for _, Prefix in ipairs(Prefixes) do
			for _, Type in ipairs({ "png", "jpg", "gif", "webp", "bmp" }) do
				local Path = Prefix .. "Image_" .. Hash(Url) .. "." .. Type

				if isfile(Path) then
					local Success, Asset = pcall(GetFileReader(), Path)

					if Success and typeof(Asset) == "string" and Asset ~= "" then
						return { Image = Asset, Path = Path }
					end
				end
			end
		end

		return nil
	end

	local function ToEditable(Bytes)
		local Width, Height, Pixels = DecodePng(Bytes)

		if not Width then
			warn(`Fluent:IconService: PNG decode failed: {Height}`)

			return nil
		end

		local Success, Image = pcall(function()
			local Created = game:GetService("AssetService"):CreateEditableImage({ Size = Vector2.new(Width, Height) })

			Created:WritePixelsBuffer(Vector2.zero, Vector2.new(Width, Height), Pixels)

			return Created
		end)

		if not Success then
			warn(`Fluent:IconService: EditableImage unavailable for {Image}`)

			return nil
		end

		return { Editable = Image }
	end

	local function Materialize(Url, Bytes)
		local Reader = GetFileReader()

		if typeof(Reader) == "function" then
			local Path = Persist(Url, Bytes)

			if Path then
				local Success, Asset = pcall(Reader, Path)

				if Success and typeof(Asset) == "string" and Asset ~= "" then
					return { Image = Asset, Path = Path }
				end
			end
		end

		if not IsPng(Bytes) then
			warn(`Fluent:IconService: Only PNG data is supported without file access`)

			return nil
		end

		return ToEditable(Bytes)
	end

	local function RobloxAssetId(Url)
		local Lowered = string.lower(Url)

		if not string.find(Lowered, "roblox%.com") then
			return nil
		end

		local Id = string.match(Lowered, "/asset/?%?[^#]*id=(%d+)")
			or string.match(Lowered, "/asset/?%?[^#]*assetversionid=(%d+)")
			or string.match(Lowered, "/library/(%d+)")
			or string.match(Lowered, "/catalog/(%d+)")
			or string.match(Lowered, "/asset%-thumbnail/image%?[^#]*assetid=(%d+)")
			or string.match(Lowered, "/assetid/(%d+)")
			or string.match(Lowered, "/store/asset/(%d+)")
			or string.match(Lowered, "/asset%-delivery%-api/[^#]*/(%d+)")

		return Id and ("rbxassetid://" .. Id) or nil
	end

	local function ThumbnailImage(Url)
		for _ = 1, 8 do
			local Body = Fetch(Url)
			local Success, Decoded = pcall(function()
				return HttpService:JSONDecode(Body)
			end)

			if Success and typeof(Decoded) == "table" and typeof(Decoded.data) == "table" then
				local Entry = Decoded.data[1]

				if Entry and typeof(Entry.imageUrl) == "string" and Entry.imageUrl ~= "" then
					return Entry.imageUrl
				end

				if Entry and Entry.state ~= "Pending" and Entry.state ~= "InReview" then
					return nil
				end
			else
				return nil
			end

			task.wait(1)
		end

		return nil
	end

	local function IsUrl(Value)
		return typeof(Value) == "string" and string.find(Value, "^https?://") ~= nil
	end

	local function FindLocalFile(Value)
		if
			typeof(Value) ~= "string"
			or typeof(isfile) ~= "function"
			or typeof(GetFileReader()) ~= "function"
			or string.find(Value, "://", 1, true)
			or not string.find(Value, "%.%w+$")
		then
			return nil
		end

		local Folder = Library.MainFolder
		local Candidates = { Value }

		if typeof(Folder) == "string" and Folder ~= "" then
			table.insert(Candidates, Folder .. "/" .. Value)
		end

		for _, Path in ipairs(Candidates) do
			local Success, Exists = pcall(isfile, Path)

			if Success and Exists then
				return Path
			end
		end

		return nil
	end

	local function Acquire(Url, Done)
		local Cached = Loaded[Url]

		if Cached then
			Done(Cached)
			return
		end

		local Failure = IconService.Failed[Url]

		if Failure and os.clock() - Failure < IconService.RetryDelay then
			Done(nil)
			return
		end

		if Waiting[Url] then
			table.insert(Waiting[Url], Done)
			return
		end

		Waiting[Url] = { Done }

		task.spawn(function()
			task.wait()

			local Result = ReadCached(Url)

			if not Result then
				local Direct = RobloxAssetId(Url)

				if Direct then
					Result = { Image = Direct }
				else
					local Source = Url

					if string.find(string.lower(Url), "^https?://thumbnails%.roblox%.com") then
						Source = ThumbnailImage(Url)
					end

					local Bytes = Source and Fetch(Source)

					if Bytes then
						Result = Materialize(Url, Bytes)
					end
				end
			end

			local List = Waiting[Url]

			Waiting[Url] = nil

			if Result then
				Loaded[Url] = Result
				IconService.Failed[Url] = nil
			else
				IconService.Failed[Url] = os.clock()
				warn(`Fluent:IconService: Image failed to load: {Url}`)
			end

			for _, Callback in ipairs(List) do
				Callback(Result)
			end
		end)
	end

	local function ShowResult(Target, Result)
		if Result.Image then
			Target.Image = Result.Image
			Target.ImageRectOffset = Vector2.zero
			Target.ImageRectSize = Vector2.zero

			return true
		end

		local Success = pcall(function()
			Target.Image = ""
			Target.ImageRectOffset = Vector2.zero
			Target.ImageRectSize = Vector2.zero
			Target.ImageContent = Content.fromObject(Result.Editable)
		end)

		return Success
	end

	local function ClearGradient(Target)
		local Existing = Target:FindFirstChild("IconGradient")

		if Existing then
			Existing:Destroy()
		end
	end

	local function ApplyColor(Target, Color)
		if Color == nil then
			return
		end

		ClearGradient(Target)

		if typeof(Color) == "Color3" then
			Creator.OverrideTag(Target, {})
			Target.ImageColor3 = Color
		elseif typeof(Color) == "ColorSequence" then
			Creator.OverrideTag(Target, {})
			Target.ImageColor3 = Color3.new(1, 1, 1)

			local Gradient = Instance.new("UIGradient")

			Gradient.Name = "IconGradient"
			Gradient.Color = Color
			Gradient.Parent = Target
		elseif typeof(Color) == "string" then
			Creator.OverrideTag(Target, { ImageColor3 = Color })
		end
	end

	function IconService.Parse(Value)
		local ValueType = typeof(Value)

		if Value == nil or Value == "" then
			return nil
		end

		if
			ValueType == "table"
			and (Value.Image ~= nil or Value.ImageColor ~= nil or Value.Icon ~= nil or Value.EditableImage ~= nil)
		then
			local Image = Value.Image
			local Size = Value.Size

			if Image == nil then
				Image = Value.Icon
			end

			if Image == nil then
				Image = Value.EditableImage
			end

			if Image == nil or Image == "" then
				return nil
			end

			if typeof(Size) == "number" then
				Size = UDim2.fromOffset(Size, Size)
			end

			return {
				Image = Image,
				ImageColor = Value.ImageColor or Value.Color,
				ImageTransparency = Value.ImageTransparency or Value.Transparency,
				Size = Size,
				Pack = Value.Pack or Value.Type,
			}
		end

		if ValueType == "table" then
			return nil
		end

		return { Image = Value }
	end

	local function ApplyPlain(Target, Input, PackHint)
		if IconService.AsyncLoading then
			local PackName = Split(Input) or PackHint or IconService.IconsType
			local Key = ResolvePackKey(PackName)

			if Key and not IconService.Packs[Key] and typeof(Input) == "string" and not IsAssetString(Input) then
				IconService.Preload(Key, function()
					if Target.Parent then
						IconService.Apply(Target, Input, PackHint)
					end
				end)

				return false
			end
		end

		local Data = IconService.Resolve(Input, PackHint)
		if not Data then
			return false
		end

		ApplyData(Target, Data)

		return true
	end

	function IconService.Set(Target, Icons, PackHint)
		local Spec = IconService.Parse(Icons)

		if not Spec then
			return false
		end

		local Token = (Target:GetAttribute("IconToken") or 0) + 1

		Target:SetAttribute("IconToken", Token)
		ApplyColor(Target, Spec.ImageColor)

		if typeof(Spec.ImageTransparency) == "number" then
			Target.ImageTransparency = Spec.ImageTransparency
		end

		if Spec.Size then
			Target.Size = Spec.Size
		end

		local Source = Spec.Image

		if typeof(Source) == "Instance" then
			return Source:IsA("EditableImage") and ShowResult(Target, { Editable = Source })
		end

		if IsPng(Source) then
			local Result = Materialize("bytes:" .. Hash(Source), Source)

			return Result ~= nil and ShowResult(Target, Result)
		end

		local LocalPath = FindLocalFile(Source)

		if LocalPath then
			local Success, Asset = pcall(GetFileReader(), LocalPath)

			return Success and typeof(Asset) == "string" and Asset ~= "" and ShowResult(Target, { Image = Asset })
		end

		if IsUrl(Source) then
			Acquire(Source, function(Result)
				if Result and Target:GetAttribute("IconToken") == Token then
					ShowResult(Target, Result)
				end
			end)

			return true
		end

		return ApplyPlain(Target, Source, Spec.Pack or PackHint)
	end

	function IconService.Apply(Target, Input, PackHint)
		local Kind = typeof(Input)

		if Kind == "table" or Kind == "Instance" or IsUrl(Input) or IsPng(Input) or FindLocalFile(Input) then
			return IconService.Set(Target, Input, PackHint)
		end

		return ApplyPlain(Target, Input, PackHint)
	end

	function IconService.Image(Config)
		local Icon = {
			Icon = Config.Icon,
			Type = Config.Type,
			Colors = Config.Colors or { IconService.IconThemeTag or Color3.new(1, 1, 1), Color3.new(1, 1, 1) },
			Transparency = Config.Transparency or { 0, 0 },
			Size = Config.Size or UDim2.fromOffset(24, 24),
			IconFrame = nil,
			Found = false,
		}

		local function GetStyle(Index)
			local Color = Icon.Colors[Index]
			local Alpha = Icon.Transparency[Index]
			local Style = {}
			local ThemeTag = {}

			if typeof(Color) == "Color3" then
				Style.ImageColor3 = Color
			elseif typeof(Color) == "string" then
				ThemeTag.ImageColor3 = Color
			end

			if typeof(Alpha) == "number" then
				Style.ImageTransparency = Alpha
			elseif typeof(Alpha) == "string" then
				ThemeTag.ImageTransparency = Alpha
			end

			if next(ThemeTag) then
				Style.ThemeTag = ThemeTag
			end

			return Style
		end

		local FirstStyle = GetStyle(1)

		local Properties = {
			Name = Config.Name or "Icon",
			Size = Icon.Size,
			BackgroundTransparency = 1,
			ImageColor3 = FirstStyle.ImageColor3,
			ImageTransparency = FirstStyle.ImageTransparency,
			ThemeTag = FirstStyle.ThemeTag,
			Parent = Config.Parent,
		}

		Icon.IconFrame = CreateLabel(Properties)

		local function Render(Input)
			local Data = IconService.Resolve(Input, Icon.Type)

			Icon.Found = Data ~= nil

			if Data then
				ApplyData(Icon.IconFrame, Data, GetStyle)
			end

			return Icon.Found
		end

		function Icon:SetIcon(Input)
			self.Icon = Input
			return Render(Input)
		end

		function Icon:Destroy()
			if self.IconFrame then
				self.IconFrame:Destroy()
				self.IconFrame = nil
			end
		end

		if IconService.AsyncLoading and typeof(Icon.Icon) == "string" and not IsAssetString(Icon.Icon) then
			local PackName = Split(Icon.Icon) or Icon.Type or IconService.IconsType
			local Key = ResolvePackKey(PackName)

			if Key and not IconService.Packs[Key] then
				IconService.Preload(Key, function()
					if Icon.IconFrame and Icon.IconFrame.Parent ~= nil then
						Render(Icon.Icon)
					end
				end)

				return Icon
			end
		end

		Render(Icon.Icon)

		return Icon
	end

	local Watching = {}
	local WatchConnections = {}

	local function ApplyIfRaw(Target)
		if not WatchedClasses[Target.ClassName] then
			return
		end

		local Success, Value = pcall(function()
			return Target.Image
		end)

		if not Success or typeof(Value) ~= "string" or Value == "" or IsAssetString(Value) then
			return
		end

		IconService.Apply(Target, Value)
	end

	local function WatchInstance(Target)
		if not WatchedClasses[Target.ClassName] or Watching[Target] then
			return
		end

		Watching[Target] = Target:GetPropertyChangedSignal("Image"):Connect(function()
			ApplyIfRaw(Target)
		end)

		ApplyIfRaw(Target)
	end

	local function UnwatchInstance(Target)
		local Connection = Watching[Target]
		if Connection then
			Connection:Disconnect()
		end

		Watching[Target] = nil
	end

	function IconService.Watch(Container)
		Container = Container or game

		for _, Descendant in ipairs(Container:GetDescendants()) do
			WatchInstance(Descendant)
		end

		local Added = Container.DescendantAdded:Connect(WatchInstance)
		local Removing = Container.DescendantRemoving:Connect(UnwatchInstance)

		table.insert(WatchConnections, Added)
		table.insert(WatchConnections, Removing)

		return {
			Disconnect = function()
				Added:Disconnect()
				Removing:Disconnect()
			end,
		}
	end

	function IconService.Unwatch()
		for _, Connection in ipairs(WatchConnections) do
			Connection:Disconnect()
		end

		for Target, Connection in pairs(Watching) do
			Connection:Disconnect()
			Watching[Target] = nil
		end

		table.clear(WatchConnections)
	end

	function IconService.ClearCache()
		for _, Pack in pairs(IconService.Packs) do
			Pack.Cache = {}
			Pack.Index = nil
			Pack.Names = nil
		end

		if CanUseDisk() and typeof(listfiles) == "function" and typeof(delfile) == "function" and isfolder(IconService.CacheFolder) then
			for _, Path in ipairs(listfiles(IconService.CacheFolder)) do
				pcall(delfile, Path)
			end
		end
	end

	function IconService.Unload(PackName)
		local Key = ResolvePackKey(PackName)
		if Key then
			IconService.Packs[Key] = nil
		end
	end

	return IconService
end)

local IconService = Require("IconService")

IconService.Init(New, "Text")

local Acrylic = {}

local BlurFolder = New("Folder", {
	Name = "AcrylicBlur",
	Parent = Workspace.CurrentCamera,
})

local function ViewportPointToWorld(Location, Distance)
	local UnitRay = Workspace.CurrentCamera:ScreenPointToRay(Location.X, Location.Y)

	return UnitRay.Origin + UnitRay.Direction * Distance
end

function Acrylic.CreatePart()
	local Part = New("Part", {
		Name = "Body",
		Color = Color3.new(0, 0, 0),
		Material = Enum.Material.Glass,
		Size = Vector3.new(1, 1, 0),
		Anchored = true,
		CanCollide = false,
		CanQuery = false,
		CanTouch = false,
		Locked = true,
		CastShadow = false,
		Transparency = 0.98,
	}, {
		New("SpecialMesh", {
			Name = "Mesh",
			MeshType = Enum.MeshType.Brick,
			Offset = Vector3.new(0, 0, -0.000001),
		}),
	})

	return Part, Part:FindFirstChildWhichIsA("SpecialMesh")
end

function Acrylic.CreateRenderer(Distance)
	Distance = Distance or 0.001

	local Steps = 6
	local Cleanups = {}
	local Area = {
		Position = Vector2.zero,
		Size = Vector2.zero,
		Radius = 0,
	}

	local Model, Mesh = Acrylic.CreatePart()
	local Pieces = { { Part = Model, Mesh = Mesh } }

	for _ = 1, Steps * 2 do
		local Part, PartMesh = Acrylic.CreatePart()

		Part.Name = "Corner"
		Part.Parent = Model
		table.insert(Pieces, { Part = Part, Mesh = PartMesh })
	end

	Model.Parent = BlurFolder

	local function Place(Piece, CameraFrame, Left, Top, Right, Bottom)
		local TopLeft = ViewportPointToWorld(Vector2.new(Left, Top), Distance)
		local TopRight = ViewportPointToWorld(Vector2.new(Right, Top), Distance)
		local BottomRight = ViewportPointToWorld(Vector2.new(Right, Bottom), Distance)

		Piece.Part.CFrame =
			CFrame.fromMatrix((TopLeft + BottomRight) / 2, CameraFrame.XVector, CameraFrame.YVector, CameraFrame.ZVector)
		Piece.Mesh.Scale = Vector3.new((TopRight - TopLeft).Magnitude, (TopRight - BottomRight).Magnitude, 0)
	end

	local Latest

	local function Hidden()
		return Model.Transparency >= 1
	end

	local function Render()
		if Hidden() then
			return
		end

		local CurrentCamera = Workspace.CurrentCamera
		local CameraFrame = CurrentCamera and CurrentCamera.CFrame or CFrame.new()
		local Left, Top = Area.Position.X, Area.Position.Y
		local Right, Bottom = Left + Area.Size.X, Top + Area.Size.Y
		local Radius = math.clamp(Area.Radius, 0, math.max(math.min(Area.Size.X, Area.Size.Y) / 2, 0))

		Place(Pieces[1], CameraFrame, Left, Top + Radius, Right, Bottom - Radius)

		for Index = 1, Steps do
			local Near = Radius * (Index - 1) / Steps
			local Far = Radius * Index / Steps
			local Reach = Radius - Near
			local Inset = Radius - math.sqrt(math.max(Radius * Radius - Reach * Reach, 0))

			Place(Pieces[Index * 2], CameraFrame, Left + Inset, Top + Near, Right - Inset, Top + Far)
			Place(Pieces[Index * 2 + 1], CameraFrame, Left + Inset, Bottom - Far, Right - Inset, Bottom - Near)
		end
	end

	local function Measure(Object)
		local Host = Object.Parent
		local Corner = Host and Host:FindFirstChildOfClass("UICorner")
		local Radius = Corner and Corner.CornerRadius.Offset or 8
		local Node = Object

		while Node do
			local Scale = Node:FindFirstChildOfClass("UIScale")

			if Scale then
				Radius = Radius * Scale.Scale
			end

			Node = Node.Parent
		end

		return Radius
	end

	local function OnChange(Object)
		Latest = Object

		if Hidden() then
			return
		end

		local Position = Object.AbsolutePosition
		local Size = Object.AbsoluteSize

		if Position == Area.Position and Size == Area.Size then
			return
		end

		Area.Position = Position
		Area.Size = Size
		Area.Radius = Measure(Object)

		task.spawn(Render)
	end

	local WasHidden = Hidden()

	table.insert(Cleanups, Model:GetPropertyChangedSignal("Transparency"):Connect(function()
		for Index = 2, #Pieces do
			Pieces[Index].Part.Transparency = Model.Transparency
		end

		local Now = Hidden()

		if WasHidden and not Now then
			if Latest then
				Area.Position = Latest.AbsolutePosition
				Area.Size = Latest.AbsoluteSize
				Area.Radius = Measure(Latest)
			end

			Render()
		end

		WasHidden = Now
	end))

	local CurrentCamera = Workspace.CurrentCamera

	if CurrentCamera then
		for _, Property in ipairs({ "CFrame", "ViewportSize", "FieldOfView" }) do
			table.insert(Cleanups, CurrentCamera:GetPropertyChangedSignal(Property):Connect(Render))
		end

		task.spawn(Render)
	end

	Model.Destroying:Connect(function()
		for _, Connection in ipairs(Cleanups) do
			Connection:Disconnect()
		end
	end)

	return OnChange, Model
end

function Acrylic.AcrylicBlur(Distance)
	local Blur = {}
	local OnChange, Model = Acrylic.CreateRenderer(Distance)

	local Holder = New("Frame", {
		BackgroundTransparency = 1,
		Size = UDim2.fromScale(1, 1),
	})

	Creator.AddSignal(Holder:GetPropertyChangedSignal("AbsolutePosition"), function()
		OnChange(Holder)
	end)

	Creator.AddSignal(Holder:GetPropertyChangedSignal("AbsoluteSize"), function()
		OnChange(Holder)
	end)

	function Blur.AddParent(Parent)
		Creator.AddSignal(Parent:GetPropertyChangedSignal("Visible"), function()
			Blur.SetVisibility(Parent.Visible)
		end)
	end

	function Blur.SetVisibility(Value)
		Model.Transparency = Value and 0.98 or 1
	end

	Blur.Frame = Holder
	Blur.Model = Model

	return Blur
end

function Acrylic.AcrylicPaint()
	local AcrylicPaint = {}

	AcrylicPaint.Tint = New("Frame", {
		BackgroundTransparency = 0.45,
		Size = UDim2.fromScale(1, 1),
		Name = "Background",
		ThemeTag = {
			BackgroundColor3 = "AcrylicMain",
		},
	}, {
		New("UICorner", {
			CornerRadius = UDim.new(0, 8),
		}),
	})

	AcrylicPaint.Frame = New("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 0.9,
		BackgroundColor3 = Color3.fromRGB(255, 255, 255),
		BorderSizePixel = 0,
	}, {
		New("ImageLabel", {
			Image = "rbxassetid://8992230677",
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(Vector2.new(99, 99), Vector2.new(99, 99)),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.new(1, 120, 1, 116),
			Position = UDim2.new(0.5, 0, 0.5, 0),
			BackgroundTransparency = 1,
			ImageColor3 = Color3.fromRGB(0, 0, 0),
			ImageTransparency = 0.7,
		}),

		New("UICorner", {
			CornerRadius = UDim.new(0, 8),
		}),

		AcrylicPaint.Tint,

		New("Frame", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 0.4,
			Size = UDim2.fromScale(1, 1),
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),

			New("UIGradient", {
				Rotation = 90,
				ThemeTag = {
					Color = "AcrylicGradient",
				},
			}),
		}),

		New("ImageLabel", {
			Image = "rbxassetid://9968344105",
			ImageTransparency = 0.98,
			ScaleType = Enum.ScaleType.Tile,
			TileSize = UDim2.new(0, 128, 0, 128),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
		}),

		New("ImageLabel", {
			Image = "rbxassetid://9968344227",
			ImageTransparency = 0.9,
			ScaleType = Enum.ScaleType.Tile,
			TileSize = UDim2.new(0, 128, 0, 128),
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ThemeTag = {
				ImageTransparency = "AcrylicNoise",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
		}),

		New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ZIndex = 2,
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 8),
			}),
			New("UIStroke", {
				Transparency = 0.5,
				Thickness = 1,
				ThemeTag = {
					Color = "AcrylicBorder",
				},
			}),
		}),
	})

	if Library.UseAcrylic then
		local Blur = Acrylic.AcrylicBlur()

		Blur.Frame.Parent = AcrylicPaint.Frame

		AcrylicPaint.Model = Blur.Model
		AcrylicPaint.AddParent = Blur.AddParent
		AcrylicPaint.SetVisibility = Blur.SetVisibility
	end

	return AcrylicPaint
end

function Acrylic.Init()
	local BaseEffect = New("DepthOfFieldEffect", {
		FarIntensity = 0,
		InFocusRadius = 0.1,
		NearIntensity = 1,
	})

	local Defaults = {}

	function Acrylic.Enable()
		for Effect in pairs(Defaults) do
			Effect.Enabled = false
		end

		BaseEffect.Parent = Lighting
	end

	function Acrylic.Disable()
		for Effect, Enabled in pairs(Defaults) do
			if Effect.Parent then
				Effect.Enabled = Enabled
			end
		end

		BaseEffect.Parent = nil
	end

	local function Register(Object)
		if Object:IsA("DepthOfFieldEffect") then
			Defaults[Object] = Object.Enabled
		end
	end

	for _, Child in ipairs(Lighting:GetChildren()) do
		Register(Child)
	end

	if Workspace.CurrentCamera then
		for _, Child in ipairs(Workspace.CurrentCamera:GetChildren()) do
			Register(Child)
		end
	end

	Acrylic.Enable()
end

local Components = {
	Assets = {
		Close = "rbxassetid://106366222736781",
		Minimize = "rbxassetid://107886721367314",
		Maximize = "rbxassetid://73078200781361",
		Restore = "rbxassetid://134820504832437",
	},
}

Components.Marquee = (function()
	local New = Creator.New

	local Speed = 34
	local Pause = 1.1
	local Padding = 4
	local Interval = 0.4

	local Marquee = {}
	local Entries = {}
	local Running = false

	local function Rest(Entry)
		if Entry.Live then
			Entry.Live = false
			Entry.Overlay.TextTransparency = 1
			Entry.Label.TextTransparency = Entry.Base
		end

		Entry.Offset = 0
		Entry.Phase = "Start"
		Entry.Timer = 0
		Entry.Overlay.Position = UDim2.fromOffset(0, 0)
	end

	local function Measure(Entry)
		local Label = Entry.Label
		local Window = Label.AbsoluteSize.X
		local Natural = Entry.Overlay.TextBounds.X
		local Allowed = Entry.Enabled and Library.Marquee ~= false

		if Allowed and Window > 0 and Label.Text ~= "" and Natural > Window + 1 then
			Entry.Travel = Natural - Window + Padding

			if not Entry.Live then
				Entry.Live = true
				Entry.Offset = 0
				Entry.Phase = "Start"
				Entry.Timer = 0
				Entry.Overlay.TextTransparency = Entry.Base
				Label.TextTransparency = 1
			end
		else
			Rest(Entry)
		end
	end

	local function Step(Delta)
		for Entry in pairs(Entries) do
			Entry.Check += Delta

			if Entry.Check >= Interval then
				Entry.Check = 0
				Measure(Entry)
			end

			if Entry.Live then
				local Phase = Entry.Phase

				Entry.Timer += Delta

				if Phase == "Start" then
					if Entry.Timer >= Pause then
						Entry.Phase = "Forward"
						Entry.Timer = 0
					end
				elseif Phase == "Forward" then
					Entry.Offset = math.max(Entry.Offset - Speed * Delta, -Entry.Travel)

					if Entry.Offset <= -Entry.Travel then
						Entry.Phase = "End"
						Entry.Timer = 0
					end
				elseif Phase == "End" then
					if Entry.Timer >= Pause then
						Entry.Phase = "Back"
						Entry.Timer = 0
					end
				else
					Entry.Offset = math.min(Entry.Offset + Speed * 2 * Delta, 0)

					if Entry.Offset >= 0 then
						Entry.Phase = "Start"
						Entry.Timer = 0
					end
				end

				Entry.Overlay.Position = UDim2.fromOffset(math.floor(Entry.Offset + 0.5), 0)
			end
		end
	end

	function Marquee.Attach(Label, Enabled)
		local Overlay = New("TextLabel", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.fromScale(0, 1),
			TextWrapped = false,
			TextTruncate = Enum.TextTruncate.None,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Label.TextYAlignment,
			TextTransparency = 1,
			TextSize = Label.TextSize,
			TextColor3 = Label.TextColor3,
			RichText = Label.RichText,
			FontFace = Label.FontFace,
			Parent = Label,
		})

		local Entry = {
			Label = Label,
			Overlay = Overlay,
			Enabled = Enabled ~= false,
			Base = Label.TextTransparency,
			Live = false,
			Offset = 0,
			Travel = 0,
			Phase = "Start",
			Timer = 0,
			Check = Interval,
		}

		local function Sync()
			Overlay.FontFace = Label.FontFace
			Overlay.TextSize = Label.TextSize
			Overlay.TextColor3 = Label.TextColor3
			Overlay.RichText = Label.RichText
			Overlay.Text = Label.Text
			Entry.Check = Interval
		end

		Label.ClipsDescendants = true
		Overlay.Text = Label.Text

		Creator.AddSignal(Label:GetPropertyChangedSignal("Text"), Sync)
		Creator.AddSignal(Label:GetPropertyChangedSignal("FontFace"), Sync)
		Creator.AddSignal(Label:GetPropertyChangedSignal("TextSize"), Sync)
		Creator.AddSignal(Label:GetPropertyChangedSignal("TextColor3"), Sync)
		Creator.AddSignal(Label:GetPropertyChangedSignal("AbsoluteSize"), function()
			Entry.Check = Interval
		end)
		Creator.AddSignal(Label.Destroying, function()
			Entries[Entry] = nil
		end)

		Entries[Entry] = true

		if not Running then
			Running = true
			Creator.AddSignal(RunService.Heartbeat, Step)
		end

		function Entry:SetEnabled(Value)
			Entry.Enabled = Value ~= false
			Entry.Check = Interval
		end

		return Entry
	end

	function Marquee.Refresh()
		for Entry in pairs(Entries) do
			Entry.Check = Interval
		end
	end

	return Marquee
end)()

Components.Tooltip = (function()
	local New = Creator.New

	local HoverTime = 0.5
	local HoldTime = 0.45
	local WarmTime = 0.08
	local WarmWindow = 0.4
	local MaxWidth = 240
	local Margin = 8
	local Gap = 8
	local Slide = 4
	local MoveCancel = 10
	local Settle = 0.2

	local Tooltip = {}
	local Holder, Stroke, Label
	local Shown = nil
	local Follow = nil
	local Token = 0
	local LastHidden = 0

	local function Build()
		if Holder and Holder.Parent then
			return
		end

		Label = New("TextLabel", {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			TextTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		}, {
			New("UISizeConstraint", {
				MaxSize = Vector2.new(MaxWidth, math.huge),
			}),
		})

		Stroke = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 1,
			ThemeTag = {
				Color = "DialogBorder",
			},
		})

		Holder = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			Visible = false,
			Active = false,
			ZIndex = 1,
			ZLayer = "Tooltip",
			Parent = Library.GUI,
			ThemeTag = {
				BackgroundColor3 = "DialogHolder",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
			New("UIPadding", {
				PaddingTop = UDim.new(0, 7),
				PaddingBottom = UDim.new(0, 7),
				PaddingLeft = UDim.new(0, 10),
				PaddingRight = UDim.new(0, 10),
			}),
			Stroke,
			Label,
		})
	end

	local function Fade(Visible, Time)
		local Info = TweenInfo.new(Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

		TweenService:Create(Holder, Info, { BackgroundTransparency = Visible and 0.04 or 1 }):Play()
		TweenService:Create(Stroke, Info, { Transparency = Visible and 0.35 or 1 }):Play()
		TweenService:Create(Label, Info, { TextTransparency = Visible and 0 or 1 }):Play()
	end

	local function Reachable(Target)
		local Object = Target

		while Object do
			if Object:IsA("GuiObject") and not Object.Visible then
				return false
			end

			if Object:IsA("LayerCollector") then
				return Object.Enabled
			end

			Object = Object.Parent
		end

		return false
	end

	local function Clipped(Target)
		local Center = Target.AbsolutePosition + Target.AbsoluteSize / 2
		local Object = Target.Parent

		while Object do
			if Object:IsA("ScrollingFrame") then
				local Position, Size = Object.AbsolutePosition, Object.AbsoluteSize

				if Center.X < Position.X or Center.X > Position.X + Size.X or Center.Y < Position.Y or Center.Y > Position.Y + Size.Y then
					return true
				end
			end

			Object = Object.Parent
		end

		return false
	end

	local function Measure(Target, Placement)
		local Origin = Library.GUI.AbsolutePosition
		local Screen = Library.GUI.AbsoluteSize
		local Size = Holder.AbsoluteSize
		local Position = Target.AbsolutePosition - Origin
		local Center = Position.X + Target.AbsoluteSize.X / 2
		local X = math.clamp(Center - Size.X / 2, Margin, math.max(Screen.X - Size.X - Margin, Margin))
		local Above = Position.Y - Size.Y - Gap
		local Below = Position.Y + Target.AbsoluteSize.Y + Gap
		local Y = Placement == "Bottom" and Below or Above

		if Y < Margin then
			Y = Below
		elseif Y + Size.Y > Screen.Y - Margin then
			Y = Above
		end

		return X, math.clamp(Y, Margin, math.max(Screen.Y - Size.Y - Margin, Margin)), Y == Below
	end

	local function Dismiss(Owner, Instant)
		if Owner and Shown ~= Owner then
			return
		end

		Shown = nil
		Token += 1
		LastHidden = os.clock()

		if Follow then
			Follow:Disconnect()
			Follow = nil
		end

		if not (Holder and Holder.Parent) then
			return
		end

		if Instant then
			Holder.Visible = false
			Holder.BackgroundTransparency = 1
			Stroke.Transparency = 1
			Label.TextTransparency = 1
			return
		end

		Fade(false, 0.15)

		local Current = Token

		task.delay(0.16, function()
			if Current == Token and not Shown and Holder and Holder.Parent then
				Holder.Visible = false
			end
		end)
	end

	local function Present(Owner, Target, Text, Placement)
		Build()

		local Warm = Shown ~= nil and Holder.Visible

		Token += 1
		Shown = Owner

		local Current = Token

		if Follow then
			Follow:Disconnect()
			Follow = nil
		end

		Creator.SetText(Label, Text)

		if not Warm then
			Holder.BackgroundTransparency = 1
			Stroke.Transparency = 1
			Label.TextTransparency = 1
		end

		Holder.Visible = true

		RunService.Heartbeat:Wait()

		if Current ~= Token or Shown ~= Owner or not Target.Parent or not Holder.Parent then
			return
		end

		local X, Y, Below = Measure(Target, Placement)
		local Started = os.clock()

		if Warm then
			TweenService:Create(Holder, TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Position = UDim2.fromOffset(X, Y),
			}):Play()
		else
			Holder.Position = UDim2.fromOffset(X, Y + (Below and Slide or -Slide))

			TweenService:Create(Holder, TweenInfo.new(Settle, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
				Position = UDim2.fromOffset(X, Y),
			}):Play()
		end

		Fade(true, Settle)

		Follow = RunService.Heartbeat:Connect(function()
			if Library.Unloaded or Library.DialogOpen or not Target.Parent or not Reachable(Target) or Clipped(Target) then
				Dismiss(Owner)
				return
			end

			if os.clock() - Started >= Settle then
				local NextX, NextY = Measure(Target, Placement)

				Holder.Position = UDim2.fromOffset(NextX, NextY)
			end
		end)
	end

	function Tooltip.Hide(Owner, Instant)
		Dismiss(Owner, Instant)
	end

	function Tooltip.Bind(Target, Value)
		local Entry = {
			Text = nil,
			Delay = nil,
			Placement = "Auto",
			Session = 0,
			Hovering = false,
			Pressed = false,
		}

		local Connections = {}

		function Entry:Set(Spec)
			if type(Spec) == "table" then
				Entry.Text = Spec.Text ~= nil and tostring(Spec.Text) or nil
				Entry.Delay = tonumber(Spec.Delay)
				Entry.Placement = Spec.Placement == "Bottom" and "Bottom" or Spec.Placement == "Top" and "Top" or "Auto"
			else
				Entry.Text = Spec ~= nil and tostring(Spec) or nil
				Entry.Delay = nil
				Entry.Placement = "Auto"
			end
		end

		function Entry:SetText(Text)
			Entry.Text = Text ~= nil and tostring(Text) or nil

			if Shown == Entry and Entry.Text and Entry.Text ~= "" and Label then
				Creator.SetText(Label, Entry.Text)
			elseif Shown == Entry then
				Dismiss(Entry)
			end
		end

		local function Cancel()
			Entry.Session += 1
		end

		local function CanShow()
			return Entry.Text ~= nil
				and Entry.Text ~= ""
				and not Library.Unloaded
				and not Library.DialogOpen
				and Target.Parent ~= nil
				and Reachable(Target)
				and not Clipped(Target)
		end

		local function Schedule(Time, Gate)
			Cancel()

			local Current = Entry.Session

			task.delay(Time, function()
				if Current ~= Entry.Session or not CanShow() then
					return
				end

				if Gate and not Gate() then
					return
				end

				Present(Entry, Target, Entry.Text, Entry.Placement)
			end)
		end

		function Entry:Show()
			if CanShow() then
				Cancel()
				Present(Entry, Target, Entry.Text, Entry.Placement)
			end
		end

		function Entry:Hide()
			Cancel()
			Dismiss(Entry)
		end

		function Entry:Destroy()
			Cancel()
			Dismiss(Entry, true)

			for _, Connection in ipairs(Connections) do
				Connection:Disconnect()
			end

			table.clear(Connections)
		end

		Entry:Set(Value)

		local function IsTouchOnly()
			return UserInputService.TouchEnabled and not UserInputService.MouseEnabled
		end

		HoverGate.Bind(Target, function()
			if IsTouchOnly() then
				return
			end

			Entry.Hovering = true

			local Warm = Shown ~= nil or os.clock() - LastHidden < WarmWindow

			Schedule(Warm and WarmTime or Entry.Delay or HoverTime, function()
				return Entry.Hovering and not Guard.Current("Pointer")
			end)
		end, function()
			Entry.Hovering = false
			Cancel()

			if not Entry.Pressed then
				Dismiss(Entry)
			end
		end)

		table.insert(Connections, Creator.AddSignal(Target.InputBegan, function(Input)
			local Type = Input.UserInputType

			if Type ~= Enum.UserInputType.MouseButton1 and Type ~= Enum.UserInputType.Touch then
				return
			end

			local IsTouch = Type == Enum.UserInputType.Touch
			local Origin = Vector2.new(Input.Position.X, Input.Position.Y)

			Entry.Pressed = true

			if IsTouch then
				Schedule(Entry.Delay or HoldTime, function()
					return Entry.Pressed
				end)
			else
				Cancel()
			end

			local Link
			Link = Input.Changed:Connect(function()
				if Input.UserInputState == Enum.UserInputState.End then
					Entry.Pressed = false
					Link:Disconnect()

					if IsTouch or not Entry.Hovering then
						Cancel()
						Dismiss(Entry)
					end

					return
				end

				if IsTouch and Shown ~= Entry and (Vector2.new(Input.Position.X, Input.Position.Y) - Origin).Magnitude > MoveCancel then
					Cancel()
				end
			end)
		end))

		table.insert(Connections, Creator.AddSignal(Target.Destroying, function()
			Entry:Destroy()
		end))

		return Entry
	end

	return Tooltip
end)()

Components.Element = (function()
	local New = Creator.New

	local Spring = Flipper.Spring.New

	return function(Title, Desc, Parent, Hover, Icon, Config)
		local Element = {}
		local Spec = IconService.Parse(Icon)
		local HasIcon = Spec ~= nil
		local IconSize = HasIcon and Spec.Size and math.max(Spec.Size.X.Offset, 12) or 16

		Element.IconOffset = HasIcon and (IconSize + 23) or 0

		Element.TitleLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
			Text = Title,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Element.DescLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Desc,
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 14),
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		Element.TextBlock = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
		}, {
			New("Frame", {
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
			}, {
				New("UIListLayout", {
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				Element.TitleLabel,
				Element.DescLabel,
			}),
		})

		Element.LabelHolder = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(10 + Element.IconOffset, 0),
			Size = UDim2.new(1, -(28 + Element.IconOffset), 0, 0),
		}, {
			New("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}),
			New("UIPadding", {
				PaddingBottom = UDim.new(0, 13),
				PaddingTop = UDim.new(0, 13),
			}),
			Element.TextBlock,
		})

		Element.Border = New("UIStroke", {
			Transparency = 0.5,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Color = Color3.fromRGB(0, 0, 0),
			ThemeTag = {
				Color = "ElementBorder",
			},
		})

		Element.Frame = New("TextButton", {
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 0.89,
			BackgroundColor3 = Color3.fromRGB(130, 130, 130),
			Parent = Parent,
			AutomaticSize = Enum.AutomaticSize.Y,
			Text = "",
			LayoutOrder = 7,
			ThemeTag = {
				BackgroundColor3 = "Element",
				BackgroundTransparency = "ElementTransparency",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
			Element.Border,
			Element.LabelHolder,
		})

		if HasIcon then
			Element.Icon = New("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 5 - Element.IconOffset, 0.5, 0),
				Size = UDim2.fromOffset(IconSize, IconSize),
				BackgroundTransparency = 1,
				Parent = Element.TextBlock,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			})

			IconService.Apply(Element.Icon, Icon)
		end

		function Element:SetTitle(Set)
			Creator.SetText(Element.TitleLabel, Set)
		end

		function Element:SetDesc(Set)
			if Set == nil then
				Set = ""
			end
			if Set == "" then
				Element.DescLabel.Visible = false
			else
				Element.DescLabel.Visible = true
			end
			Creator.SetText(Element.DescLabel, Set)
		end

		function Element:Destroy()
			Element.Frame:Destroy()
		end

		Element:SetTitle(Title)
		Element:SetDesc(Desc)

		Config = type(Config) == "table" and Config or {}

		local Hint = Config.Tooltip or Config.ToolTip

		if Hint ~= nil then
			Element.Tooltip = Components.Tooltip.Bind(Element.Frame, Hint)
		end

		Element.Marquee = Components.Marquee.Attach(Element.TitleLabel, Config.Marquee)

		if Hover then
			local Motor, SetTransparency = Creator.SpringMotor(
				Creator.GetThemeProperty("ElementTransparency"),
				Element.Frame,
				"BackgroundTransparency",
				false,
				true
			)

			HoverGate.Bind(Element.Frame, function()
				SetTransparency(Creator.GetThemeProperty("ElementTransparency") - Creator.GetThemeProperty("HoverChange"))
			end, function()
				SetTransparency(Creator.GetThemeProperty("ElementTransparency"))
			end)
			Creator.AddSignal(Element.Frame.MouseButton1Down, function()
				SetTransparency(Creator.GetThemeProperty("ElementTransparency") + Creator.GetThemeProperty("HoverChange"))
			end)
			Creator.AddSignal(Element.Frame.MouseButton1Up, function()
				SetTransparency(Creator.GetThemeProperty("ElementTransparency") - Creator.GetThemeProperty("HoverChange"))
			end)
		end

		return Element
	end
end)()

Components.Button = (function()
	local New = Creator.New

	local Spring = Flipper.Spring.New

	return function(Theme, Parent, DialogCheck, Levels)
		DialogCheck = DialogCheck or false
		Levels = Levels or { Hover = 0.97, Press = 1 }
		local Button = {}

		Button.Title = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 14,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Button.HoverFrame = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ThemeTag = {
				BackgroundColor3 = "Hover",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
		})

		Button.Frame = New("TextButton", {
			Size = UDim2.new(0, 0, 0, 32),
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "DialogButton",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = 0.65,
				ThemeTag = {
					Color = "DialogButtonBorder",
				},
			}),
			Button.HoverFrame,
			Button.Title,
		})

		local Motor, SetTransparency = Creator.SpringMotor(1, Button.HoverFrame, "BackgroundTransparency", DialogCheck)
		HoverGate.Bind(Button.Frame, function()
			SetTransparency(Levels.Hover)
		end, function()
			SetTransparency(1)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Down, function()
			SetTransparency(Levels.Press)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Up, function()
			SetTransparency(Levels.Hover)
		end)

		return Button
	end
end)()

Components.Textbox = (function()
	local TextService = game:GetService("TextService")
	local New = Creator.New

	return function(Parent, Acrylic)
		Acrylic = Acrylic or false
		local Textbox = {}

		Textbox.Input = New("TextBox", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Center,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Size = UDim2.fromScale(1, 1),
			Position = UDim2.fromOffset(10, 0),
			ThemeTag = {
				TextColor3 = "Text",
				PlaceholderColor3 = "SubText",
			},
		})

		Textbox.Container = New("Frame", {
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Position = UDim2.new(0, 6, 0, 0),
			Size = UDim2.new(1, -12, 1, 0),
		}, {
			Textbox.Input,
		})

		Textbox.Indicator = New("Frame", {
			Size = UDim2.new(1, -4, 0, 1),
			Position = UDim2.new(0, 2, 1, 0),
			AnchorPoint = Vector2.new(0, 1),
			BackgroundTransparency = Acrylic and 0.5 or 0,
			ThemeTag = {
				BackgroundColor3 = Acrylic and "InputIndicator" or "DialogInputLine",
			},
		})

		Textbox.Frame = New("Frame", {
			Size = UDim2.new(0, 0, 0, 30),
			BackgroundTransparency = Acrylic and 0.9 or 0,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = Acrylic and "Input" or "DialogInput",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 4),
			}),
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = Acrylic and 0.5 or 0.65,
				ThemeTag = {
					Color = Acrylic and "InElementBorder" or "DialogButtonBorder",
				},
			}),
			Textbox.Indicator,
			Textbox.Container,
		})

		local function Update()
			local PADDING = 2
			local Reveal = Textbox.Container.AbsoluteSize.X

			if not Textbox.Input:IsFocused() or Textbox.Input.TextBounds.X <= Reveal - 2 * PADDING then
				Textbox.Input.Position = UDim2.new(0, PADDING, 0, 0)
			else
				local Cursor = Textbox.Input.CursorPosition
				if Cursor ~= -1 then
					local subtext = string.sub(Textbox.Input.Text, 1, Cursor - 1)
					local width = TextService:GetTextSize(
						subtext,
						Textbox.Input.TextSize,
						Textbox.Input.Font,
						Vector2.new(math.huge, math.huge)
					).X

					local CurrentCursorPos = Textbox.Input.Position.X.Offset + width
					if CurrentCursorPos < PADDING then
						Textbox.Input.Position = UDim2.fromOffset(PADDING - width, 0)
					elseif CurrentCursorPos > Reveal - PADDING - 1 then
						Textbox.Input.Position = UDim2.fromOffset(Reveal - width - PADDING - 1, 0)
					end
				end
			end
		end

		task.spawn(Update)

		Creator.AddSignal(Textbox.Input:GetPropertyChangedSignal("Text"), Update)
		Creator.AddSignal(Textbox.Input:GetPropertyChangedSignal("CursorPosition"), Update)

		Creator.AddSignal(Textbox.Input.Focused, function()
			Update()
			Textbox.Indicator.Size = UDim2.new(1, -2, 0, 2)
			Textbox.Indicator.Position = UDim2.new(0, 1, 1, 0)
			Textbox.Indicator.BackgroundTransparency = 0
			Creator.OverrideTag(Textbox.Frame, { BackgroundColor3 = Acrylic and "InputFocused" or "DialogHolder" })
			Creator.OverrideTag(Textbox.Indicator, { BackgroundColor3 = "Accent" })
		end)

		Creator.AddSignal(Textbox.Input.FocusLost, function()
			Update()
			Textbox.Indicator.Size = UDim2.new(1, -4, 0, 1)
			Textbox.Indicator.Position = UDim2.new(0, 2, 1, 0)
			Textbox.Indicator.BackgroundTransparency = 0.5
			Creator.OverrideTag(Textbox.Frame, { BackgroundColor3 = Acrylic and "Input" or "DialogInput" })
			Creator.OverrideTag(Textbox.Indicator, { BackgroundColor3 = Acrylic and "InputIndicator" or "DialogInputLine" })
		end)

		return Textbox
	end
end)()

local TermCache = { Needle = nil, Include = {}, Exclude = {}, Flat = {} }

local function Parse(Needle)
	local Include, Exclude, Flat, Seen = {}, {}, {}, {}
	local Group = nil
	local Index = 1
	local Length = #Needle

	local function Push(Term, Negate)
		if Term == "" then
			return
		end

		if Negate then
			if not Seen["-" .. Term] then
				Seen["-" .. Term] = true
				table.insert(Exclude, Term)
			end

			Group = nil
		else
			if not Group then
				Group = {}
				table.insert(Include, Group)
			end

			table.insert(Group, Term)

			if not Seen["+" .. Term] then
				Seen["+" .. Term] = true
				table.insert(Flat, Term)
			end
		end
	end

	local Joining = false

	while Index <= Length do
		local Char = string.sub(Needle, Index, Index)

		if string.find(Char, "%s") then
			Index = Index + 1
		elseif Char == "|" then
			Joining = true
			Index = Index + 1
		else
			local Term, Negate, To
			local _, Close, Sign, Quoted = string.find(Needle, '^(-?)"([^"]*)"?', Index)

			if Quoted then
				Term, Negate, To = Quoted, Sign == "-", Close
			else
				local _, End, Word = string.find(Needle, "^([^%s|]+)", Index)

				Negate = #Word > 1 and string.sub(Word, 1, 1) == "-"
				Term = Negate and string.sub(Word, 2) or Word
				To = End
			end

			Index = To + 1

			if Joining and not Negate and Group then
				Push(Term, false)
			else
				if not Negate then
					Group = nil
				end

				Push(Term, Negate)
			end

			Joining = false
		end
	end

	return Include, Exclude, Flat
end

local function SearchTerms(Needle)
	if TermCache.Needle ~= Needle then
		local Include, Exclude, Flat = Parse(Needle)

		TermCache.Needle = Needle
		TermCache.Include = Include
		TermCache.Exclude = Exclude
		TermCache.Flat = Flat
	end

	return TermCache.Include, TermCache.Exclude, TermCache.Flat
end

local function Within(Left, Right, Limit)
	local LeftLength, RightLength = #Left, #Right

	if math.abs(LeftLength - RightLength) > Limit then
		return false
	end

	local Previous = {}

	for Column = 0, RightLength do
		Previous[Column] = Column
	end

	for Row = 1, LeftLength do
		local Current = { [0] = Row }
		local Best = Row

		for Column = 1, RightLength do
			local Cost = string.byte(Left, Row) == string.byte(Right, Column) and 0 or 1
			local Value = math.min(Previous[Column] + 1, Current[Column - 1] + 1, Previous[Column - 1] + Cost)

			if Row > 1 and Column > 1
				and string.byte(Left, Row) == string.byte(Right, Column - 1)
				and string.byte(Left, Row - 1) == string.byte(Right, Column)
			then
				Value = math.min(Value, Previous[Column - 1] - Cost + 1)
			end

			Current[Column] = Value
			Best = math.min(Best, Value)
		end

		if Best > Limit then
			return false
		end

		Previous = Current
	end

	return Previous[RightLength] <= Limit
end

local function Fuzzy(Lowered, Term)
	local Length = #Term

	if Length < 4 or string.find(Term, "[^%w]") then
		return false
	end

	local Limit = Length >= 8 and 2 or 1

	for Word in string.gmatch(Lowered, "%w+") do
		if Within(Term, Word, Limit) then
			return true
		end

		if #Word > Length and Within(Term, string.sub(Word, 1, Length), Limit) then
			return true
		end
	end

	return false
end

local function Rank(Lowered, Term)
	local From = string.find(Lowered, Term, 1, true)

	if not From then
		return Fuzzy(Lowered, Term) and 1 or 0
	end

	local Before = From > 1 and string.sub(Lowered, From - 1, From - 1) or ""
	local Boundary = Before == "" or string.find(Before, "[^%w]") ~= nil
	local Head = string.sub(Lowered, 1, 1) == string.sub(Term, 1, 1) and From == 1
	local Score = Boundary and 6 or 3

	if Head then
		Score = Score + 4
	end

	local After = string.sub(Lowered, From + #Term, From + #Term)

	if Boundary and (After == "" or string.find(After, "[^%w]")) then
		Score = Score + 3
	end

	return Score
end

local function SearchScore(Text, Needle)
	if Needle == "" then
		return 1
	end

	local Include, Exclude = SearchTerms(Needle)
	local Lowered = string.lower(Text)

	for _, Term in ipairs(Exclude) do
		if string.find(Lowered, Term, 1, true) then
			return 0
		end
	end

	local Total = 0

	for _, Group in ipairs(Include) do
		local Best = 0

		for _, Term in ipairs(Group) do
			local Score = Rank(Lowered, Term)

			if Score > Best then
				Best = Score
			end
		end

		if Best == 0 then
			return 0
		end

		Total = Total + Best
	end

	return Total > 0 and Total or 1
end

Components.SearchTerms = SearchTerms
Components.SearchScore = SearchScore

Components.SearchMatch = function(Text, Needle)
	return SearchScore(Text, Needle) > 0
end

local Highlighted = setmetatable({}, { __mode = "k" })

local EntityChars = { lt = "<", gt = ">", amp = "&", quot = '"', apos = "'" }

local function HighlightHex()
	local Color = Creator.GetThemeProperty("SearchHighlight")

	if typeof(Color) ~= "Color3" then
		Color = Color3.new(1, 1, 1)
	end

	return string.format(
		"#%02X%02X%02X",
		math.floor(Color.R * 255 + 0.5),
		math.floor(Color.G * 255 + 0.5),
		math.floor(Color.B * 255 + 0.5)
	)
end

local function EscapeChar(Char)
	if Char == "<" then
		return "&lt;"
	elseif Char == ">" then
		return "&gt;"
	elseif Char == "&" then
		return "&amp;"
	end

	return Char
end

local function Tokenize(Text, Rich)
	local Tokens = {}
	local Plain = {}
	local Index = 1
	local Length = #Text

	while Index <= Length do
		local Char = string.sub(Text, Index, Index)
		local Tag = Rich and Char == "<" and string.match(Text, "^<[^>]+>", Index)

		if Tag then
			table.insert(Tokens, { Raw = Tag })
			Index = Index + #Tag
		else
			local Entity = Rich and Char == "&" and string.match(Text, "^&(%a+);", Index)
			local Decoded = Entity and EntityChars[Entity]

			if Decoded then
				local Raw = "&" .. Entity .. ";"

				table.insert(Tokens, { Raw = Raw, Char = Decoded })
				table.insert(Plain, Decoded)
				Index = Index + #Raw
			else
				local Code = utf8.codepoint(Text, Index) or 63
				local Width = #utf8.char(Code)
				local Raw = string.sub(Text, Index, Index + Width - 1)

				table.insert(Tokens, { Raw = Raw, Char = Raw })
				table.insert(Plain, Raw)
				Index = Index + Width
			end
		end
	end

	return Tokens, Plain
end

local function Build(Text, Terms, Rich, Hex)
	if not utf8.len(Text) then
		return nil
	end

	local Tokens, Plain = Tokenize(Text, Rich)
	local Flat = string.lower(table.concat(Plain))
	local Lowered = {}

	for _, Char in ipairs(Plain) do
		table.insert(Lowered, #string.lower(Char))
	end

	local Marked = {}
	local Found = false

	for _, Term in ipairs(Terms) do
		local Start = 1

		while true do
			local From, To = string.find(Flat, Term, Start, true)

			if not From then
				break
			end

			Found = true

			local Cursor = 1

			for Position, Width in ipairs(Lowered) do
				if Cursor + Width > From and Cursor <= To then
					Marked[Position] = true
				end

				Cursor = Cursor + Width

				if Cursor > To then
					break
				end
			end

			Start = To + 1
		end
	end

	if not Found then
		return nil
	end

	local Open = '<font color="' .. Hex .. '">'
	local Parts = {}
	local Inside = false
	local Position = 0

	for _, Token in ipairs(Tokens) do
		if Token.Char == nil then
			if Inside then
				table.insert(Parts, "</font>")
				Inside = false
			end

			table.insert(Parts, Token.Raw)
		else
			Position = Position + 1

			local Hit = Marked[Position] == true

			if Hit and not Inside then
				table.insert(Parts, Open)
				Inside = true
			elseif not Hit and Inside then
				table.insert(Parts, "</font>")
				Inside = false
			end

			table.insert(Parts, Rich and Token.Raw or EscapeChar(Token.Raw))
		end
	end

	if Inside then
		table.insert(Parts, "</font>")
	end

	return table.concat(Parts)
end

local function Restore(Label, State)
	if Label.Text == State.Applied then
		Label.Text = State.Original
		Label.RichText = State.Rich
	end

	Highlighted[Label] = nil
end

Components.SearchPlain = function(Label)
	local State = Highlighted[Label]

	if State and Label.Text ~= State.Applied then
		State = nil
	end

	local Text = State and State.Original or Label.Text
	local Rich = State and State.Rich

	if Rich == nil then
		Rich = Label.RichText
	end

	if not Rich then
		return Text
	end

	local Stripped = string.gsub(Text, "<[^>]+>", "")

	return (string.gsub(Stripped, "&(%a+);", EntityChars))
end

Components.SearchHighlight = function(List, Needle)
	local Terms = nil

	if Needle ~= "" then
		local _, _, Flat = Components.SearchTerms(Needle)

		Terms = Flat
	end

	local Hex = Terms and #Terms > 0 and HighlightHex() or nil

	for _, Label in ipairs(List) do
		local State = Highlighted[Label]

		if State and Label.Text ~= State.Applied then
			Highlighted[Label] = nil
			State = nil
		end

		if not (State and Hex and State.Needle == Needle) then
			local Original = State and State.Original or Label.Text
			local Rich = State and State.Rich
			local Built = nil

			if Rich == nil then
				Rich = Label.RichText
			end

			if Hex then
				Built = Build(Original, Terms, Rich, Hex)
			end

			if Built then
				Highlighted[Label] = {
					Original = Original,
					Rich = Rich,
					Needle = Needle,
					Terms = Terms,
					Applied = Built,
				}

				if Label.Text ~= Built then
					Label.RichText = true
					Label.Text = Built
				end
			elseif State then
				Restore(Label, State)
			end
		end
	end
end

Creator.OnThemeChange(function()
	local Hex = HighlightHex()

	for Label, State in pairs(Highlighted) do
		if Label.Parent and Label.Text == State.Applied then
			local Built = Build(State.Original, State.Terms, State.Rich, Hex)

			if Built then
				State.Applied = Built
				Label.Text = Built
			end
		end
	end
end)

Components.SearchField = (function()
	local New = Creator.New

	return function(Parent, Config)
		Config = Config or {}

		local Z = Config.ZIndex or 1
		local Size = Config.Size or UDim2.new(1, 0, 0, 30)
		local WideSize = Config.ExpandedSize or Size
		local Field = {}

		Field.Stroke = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 0.55,
			ThemeTag = {
				Color = "InElementBorder",
			},
		})

		Field.Frame = New("TextButton", {
			AnchorPoint = Config.AnchorPoint or Vector2.zero,
			Position = Config.Position or UDim2.fromOffset(0, 0),
			Size = Size,
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 0.94,
			ZIndex = Z,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, Config.Radius or 8),
			}),
			Field.Stroke,
		})

		New("ImageLabel", {
			Image = "rbxassetid://107735907423683",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0),
			Size = UDim2.fromOffset(14, 14),
			BackgroundTransparency = 1,
			ZIndex = Z + 1,
			Parent = Field.Frame,
			ThemeTag = {
				ImageColor3 = "SubText",
			},
		})

		local Clip = New("Frame", {
			Position = UDim2.fromOffset(30, 0),
			Size = UDim2.new(1, -54, 1, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = Z + 1,
			Parent = Field.Frame,
		})

		Field.Box = New("TextBox", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Text = "",
			PlaceholderText = Config.Placeholder or "Search",
			ClearTextOnFocus = false,
			TextWrapped = false,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			ZIndex = Z + 1,
			Parent = Clip,
			ThemeTag = {
				TextColor3 = "Text",
				PlaceholderColor3 = "SubText",
			},
		})

		local Clear = New("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -6, 0.5, 0),
			Size = UDim2.fromOffset(18, 18),
			Text = "",
			AutoButtonColor = false,
			BackgroundTransparency = 0.9,
			Visible = false,
			ZIndex = Z + 2,
			Parent = Field.Frame,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
			New("ImageLabel", {
				Image = "rbxassetid://92797399974388",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(10, 10),
				BackgroundTransparency = 1,
				ZIndex = Z + 3,
				ThemeTag = {
					ImageColor3 = "SubText",
				},
			}),
		})

		local Box = Field.Box
		local Info = TweenInfo.new(0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
		local Focused = false

		local CountLabel = New("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -28, 0.5, 0),
			Size = UDim2.fromOffset(44, 14),
			Text = "",
			Visible = false,
			BackgroundTransparency = 1,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right,
			ZIndex = Z + 2,
			Parent = Field.Frame,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		function Field.Needle()
			local Trimmed = (string.gsub(Box.Text, "^%s*(.-)%s*$", "%1"))

			return string.lower((string.gsub(Trimmed, "%s+", " ")))
		end

		function Field:SetCount(Count, Index)
			local Show = Count ~= nil and Box.Text ~= ""
			local Label = Show and tostring(Count) or ""

			if Show and Index and Count > 0 then
				Label = tostring(Index) .. "/" .. tostring(Count)
			end

			CountLabel.Visible = Show
			CountLabel.Text = Label
			Clip.Size = UDim2.new(1, Show and -(54 + math.max(26, #Label * 6 + 4)) or -54, 1, 0)
		end

		function Field:Clear()
			Box.Text = ""
		end

		local function Paint()
			Creator.OverrideTag(Field.Stroke, { Color = Focused and "Accent" or "InElementBorder" })
			TweenService:Create(Field.Stroke, Info, { Transparency = Focused and 0.45 or 0.55 }):Play()
			TweenService:Create(Field.Frame, Info, { BackgroundTransparency = Focused and 0.91 or 0.94 }):Play()

			if WideSize ~= Size then
				local Wide = Focused or Box.Text ~= ""

				TweenService:Create(
					Field.Frame,
					TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
					{ Size = Wide and WideSize or Size }
				):Play()
			end
		end

		local function Scroll()
			local Offset = 0

			if Box:IsFocused() and Box.CursorPosition > 0 then
				local Width = TextService:GetTextSize(
					string.sub(Box.Text, 1, Box.CursorPosition - 1),
					Box.TextSize,
					Enum.Font.Gotham,
					Vector2.new(math.huge, 100)
				).X

				Offset = math.min(0, Clip.AbsoluteSize.X - Width - 4)
			end

			Box.Position = UDim2.fromOffset(Offset, 0)
			Box.Size = UDim2.new(1, -Offset, 1, 0)
		end

		Creator.AddSignal(Field.Frame.MouseButton1Click, function()
			Box:CaptureFocus()
		end)

		Creator.AddSignal(Clear.MouseButton1Click, function()
			Box.Text = ""
			Box:CaptureFocus()
		end)

		HoverGate.Bind(Clear, function()
			TweenService:Create(Clear, Info, { BackgroundTransparency = 0.82 }):Play()
		end, function()
			TweenService:Create(Clear, Info, { BackgroundTransparency = 0.9 }):Play()
		end)

		Creator.AddSignal(Box.Focused, function()
			Focused = true
			Paint()
			Scroll()
		end)

		Creator.AddSignal(Box.FocusLost, function(Enter)
			Focused = false
			Paint()
			Scroll()

			if Enter and Field.Submitted then
				Field.Submitted(Field.Needle())
			end
		end)

		Creator.AddSignal(Box:GetPropertyChangedSignal("CursorPosition"), Scroll)

		Creator.AddSignal(Box:GetPropertyChangedSignal("Text"), function()
			Clear.Visible = Box.Text ~= ""
			Scroll()

			if not Focused then
				Paint()
			end

			if Field.Changed then
				Field.Changed(Field.Needle(), Box.Text)
			end
		end)

		return Field
	end
end)()

local Glide, Corner, Typeface, Reserve, ResolveVariant, CreatePill

Components.Section = (function()
	local New = Creator.New

	return function(Title, Parent, Icons)
		local Section = {}
		local IconSpec = IconService.Parse(Icons)
		local IconSize = IconSpec and IconSpec.Size and math.max(IconSpec.Size.X.Offset, 12) or 18
		local IconOffset = IconSpec and (IconSize + 8) or 0

		Section.Layout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		Section.Container = New("Frame", {
			Size = UDim2.new(1, 0, 0, 26),
			Position = UDim2.fromOffset(0, 24),
			BackgroundTransparency = 1,
		}, {
			Section.Layout,
		})

		Section.Root = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 26),
			LayoutOrder = 7,
			Parent = Parent,
		}, {
			New("TextLabel", {
				RichText = true,
				Text = Title,
				TextTransparency = 0,
				FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
				TextSize = 18,
				TextXAlignment = "Left",
				TextYAlignment = "Center",
				Size = UDim2.new(1, -(16 + IconOffset), 0, 18),
				Position = UDim2.fromOffset(IconOffset, 2),
				ThemeTag = {
					TextColor3 = "Text",
				},
			}),
			Section.Container,
		})

		if IconSpec then
			Section.Icon = New("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.fromOffset(0, 11),
				Size = UDim2.fromOffset(IconSize, IconSize),
				BackgroundTransparency = 1,
				Parent = Section.Root,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			})

			IconService.Apply(Section.Icon, Icons)
		end

		Creator.AddSignal(Section.Layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			Section.Container.Size = UDim2.new(1, 0, 0, Section.Layout.AbsoluteContentSize.Y)
			Section.Root.Size = UDim2.new(1, 0, 0, Section.Layout.AbsoluteContentSize.Y + 25)
		end)
		return Section
	end
end)()

Components.ChildrenGroup = (function()
	local New = Creator.New

	local VariantTable = {}

	VariantTable.Default = function(Context)
		return "Toggle"
	end

	VariantTable.Toggle = function(Context)
		return "Toggle"
	end

	VariantTable.Expand = function(Context)
		return "Expand"
	end

	return function(Owner, Idx, Config)
		local Library = Owner.Library
		local Container = Owner.Container
		local ScrollFrame = Owner.ScrollFrame
		assert(Config.Title, "ChildrenGroup - Missing Title")

		local Builder, Variant = ResolveVariant(VariantTable, "ChildrenGroup", Config.Variant or Config.Mode)
		local Expand = Builder({ Config = Config }) == "Expand"
		local Group = setmetatable({
			Type = "ChildrenGroup",
			Value = Config.Default == true,
			Callback = Config.Callback or function(Value) end,
			ScrollFrame = ScrollFrame,
			Children = {},
		}, Library.Elements)

		local Root = New("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			LayoutOrder = 7,
			Parent = Container,
		}, {
			New("UIListLayout", {
				Padding = UDim.new(0, 4),
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		local Header = Components.Element(Config.Title, Config.Description, Root, true, Config.Icons or Config.Icon, Config)
		Header.Frame.LayoutOrder = 1

		local ContentLayout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
		local Content = New("Frame", {
			Position = UDim2.fromOffset(18, 1),
			Size = UDim2.new(1, -19, 0, 0),
			BackgroundTransparency = 1,
		}, {
			ContentLayout,
		})
		local Guide = New("Frame", {
			Position = UDim2.fromOffset(7, 4),
			Size = UDim2.new(0, 2, 1, -8),
			BackgroundTransparency = 0.55,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
		})
		local Body = New("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			Visible = false,
			LayoutOrder = 2,
			Parent = Root,
		}, {
			Guide,
			Content,
		})

		Group.Container = Content

		local Count = New("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, Expand and -34 or -92, 0.5, 0),
			Size = UDim2.fromOffset(20, 16),
			BackgroundTransparency = 0.9,
			FontFace = Typeface(),
			TextSize = 10,
			Visible = false,
			Parent = Header.Frame,
			ThemeTag = {
				BackgroundColor3 = "Text",
				TextColor3 = "SubText",
			},
		}, {
			Corner(),
		})

		Reserve(Header, Expand and 50 or 116)

		local Switch, Chevron, ChevronButton

		if Expand then
			Chevron = New("ImageLabel", {
				Image = "rbxassetid://115013195412611",
				Size = UDim2.fromOffset(16, 16),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0),
				Parent = Header.Frame,
				ThemeTag = {
					ImageColor3 = "SubText",
				},
			})
		else
			Switch = CreatePill(Header.Frame)

			ChevronButton = New("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -62, 0.5, 0),
				Size = UDim2.fromOffset(24, 24),
				BackgroundTransparency = 1,
				Text = "",
				Parent = Header.Frame,
			})

			Chevron = New("ImageLabel", {
				Image = "rbxassetid://115013195412611",
				Size = UDim2.fromOffset(16, 16),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				BackgroundTransparency = 1,
				Parent = ChevronButton,
				ThemeTag = {
					ImageColor3 = "SubText",
				},
			})
		end

		Group.Variant = Variant
		Group.SetTitle = Header.SetTitle
		Group.SetDesc = Header.SetDesc

		local Token = 0
		local Opened = Group.Value
		local Animating = false

		local function Height()
			return ContentLayout.AbsoluteContentSize.Y > 0 and ContentLayout.AbsoluteContentSize.Y + 2 or 0
		end

		local function Reveal(Instant)
			Token = Token + 1

			local Current = Token
			local Open = Opened

			if Chevron then
				Glide(Chevron, 0.35, { Rotation = Open and 180 or 0 }, Enum.EasingStyle.Back)
			end

			if Instant then
				Body.Visible = Open
				Body.Size = UDim2.new(1, 0, 0, Open and Height() or 0)
				return
			end

			Animating = true

			if Open then
				Body.Visible = true
				Content.Position = UDim2.fromOffset(30, 1)
				Glide(Content, 0.42, { Position = UDim2.fromOffset(18, 1) })
			end

			Glide(Body, 0.32, { Size = UDim2.new(1, 0, 0, Open and Height() or 0) })

			task.delay(0.33, function()
				if Current ~= Token then
					return
				end

				Animating = false
				Body.Visible = Opened
				Body.Size = UDim2.new(1, 0, 0, Opened and Height() or 0)
			end)
		end

		Creator.AddSignal(ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			Content.Size = UDim2.new(1, -19, 0, ContentLayout.AbsoluteContentSize.Y)

			if Opened then
				if Animating then
					Glide(Body, 0.2, { Size = UDim2.new(1, 0, 0, Height()) })
				else
					Body.Size = UDim2.new(1, 0, 0, Height())
				end
			end
		end)

		local function Refresh()
			local Total = 0

			for _, Child in ipairs(Group.Children) do
				if type(Child) == "table" and (Child.GetVisibility == nil or Child:GetVisibility()) then
					Total = Total + 1
				end
			end

			Count.Text = tostring(Total)
			Count.Visible = Config.ShowCount ~= false
		end

		Group.OnChild = function(Child)
			table.insert(Group.Children, Child)
			Refresh()
		end

		Group.OnChildChanged = function(Child, Removed)
			if Removed then
				local Index = table.find(Group.Children, Child)

				if Index then
					table.remove(Group.Children, Index)
				end
			end

			Refresh()
		end

		function Group:SetValue(Value)
			Value = not not Value

			local Changed = Group.Value ~= Value

			Group.Value = Value

			if Changed then
				Opened = Value
			end

			if Switch then
				Switch.Render(Value)
			end

			if Changed then
				Reveal()
			end

			Library:SafeCallback(Group.Callback, Group.Value)
			Library:SafeCallback(Group.Changed, Group.Value)
		end

		function Group:SetOpen(Value)
			Value = not not Value

			if Expand then
				if Group.Value ~= Value then
					Group:SetValue(Value)
				end

				return
			end

			if Opened == Value then
				return
			end

			Opened = Value
			Reveal()
		end

		function Group:IsOpen()
			return Opened
		end

		function Group:OnChanged(Func)
			Group.Changed = Func
			Func(Group.Value)
		end

		function Group:Destroy()
			for _, Child in ipairs(table.clone(Group.Children)) do
				if type(Child) == "table" and Child.Destroy then
					Child:Destroy()
				end
			end

			Root:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(Header.Frame.MouseButton1Click, function()
			Group:SetValue(not Group.Value)
		end)

		if ChevronButton then
			Creator.AddSignal(ChevronButton.MouseButton1Click, function()
				Group:SetOpen(not Opened)
			end)
		end

		if Switch then
			Switch.Render(Group.Value)
		end

		Reveal(true)
		Library:SafeCallback(Group.Callback, Group.Value)

		Library.Options[Idx] = Group
		return Group
	end
end)()

do
	local New = Creator.New

	local Aligns = {
		top = Enum.VerticalAlignment.Top,
		center = Enum.VerticalAlignment.Center,
		bottom = Enum.VerticalAlignment.Bottom,
	}

	local function Build(Type, Horizontal)
		return function(Owner, Idx, Config)
			if type(Idx) == "table" and Config == nil then
				Config, Idx = Idx, nil
			end

			Config = Config or {}

			local Library = Owner.Library
			local Gap = Config.Gap or Config.Padding or 6
			local Weights = Config.Weights or {}
			local Align = Horizontal and Aligns[string.lower(tostring(Config.Align or "Top"))] or Enum.VerticalAlignment.Top

			local Stack = setmetatable({
				Type = Type,
				ScrollFrame = Owner.ScrollFrame,
				Children = {},
			}, Library.Elements)

			local Layout = New("UIListLayout", {
				FillDirection = Horizontal and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical,
				Padding = UDim.new(0, Gap),
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Align,
			})

			local Root = New("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				LayoutOrder = 7,
				Parent = Owner.Container,
			}, {
				Layout,
			})

			Stack.Container = Root

			local function Weight(Index)
				return math.max(tonumber(Weights[Index]) or 1, 0.01)
			end

			local function Relayout()
				if not Horizontal then
					return
				end

				local Cells = {}

				for _, Child in ipairs(Root:GetChildren()) do
					if Child:IsA("GuiObject") and Child.Visible then
						table.insert(Cells, Child)
					end
				end

				table.sort(Cells, function(Left, Right)
					return Left.LayoutOrder < Right.LayoutOrder
				end)

				local Total = 0

				for Index in ipairs(Cells) do
					Total = Total + Weight(Index)
				end

				local Spent = Gap * (#Cells - 1)

				for Index, Cell in ipairs(Cells) do
					local Share = Weight(Index) / Total

					Cell.Size = UDim2.new(Share, -Spent * Share, 0, Cell.Size.Y.Offset)
				end
			end

			if Horizontal then
				Creator.AddSignal(Root.ChildAdded, function(Child)
					if Child:IsA("GuiObject") then
						Creator.AddSignal(Child:GetPropertyChangedSignal("Visible"), Relayout)
						Creator.AddSignal(Child:GetPropertyChangedSignal("LayoutOrder"), Relayout)
						Relayout()
					end
				end)

				Creator.AddSignal(Root.ChildRemoved, Relayout)
			end

			Stack.OnChild = function(Child)
				if Child ~= nil then
					table.insert(Stack.Children, Child)
				end
			end

			Stack.OnChildChanged = function(Child, Removed)
				if Removed then
					local Index = table.find(Stack.Children, Child)

					if Index then
						table.remove(Stack.Children, Index)
					end
				end
			end

			function Stack:SetGap(Value)
				Gap = tonumber(Value) or Gap
				Layout.Padding = UDim.new(0, Gap)
				Relayout()
			end

			function Stack:SetWeights(List)
				Weights = type(List) == "table" and List or {}
				Relayout()
			end

			function Stack:Destroy()
				for _, Child in ipairs(table.clone(Stack.Children)) do
					if type(Child) == "table" and Child.Destroy then
						Child:Destroy()
					end
				end

				Root:Destroy()

				if Idx then
					Library.Options[Idx] = nil
				end
			end

			if Idx then
				Library.Options[Idx] = Stack
			end

			return Stack
		end
	end

	Components.HStack = Build("HStack", true)
	Components.VStack = Build("VStack", false)
end

Components.TitleBar = (function()
	local Assets = Components.Assets

	local New = Creator.New
	local AddSignal = Creator.AddSignal

	return function(Config)
		local TitleBar = {}

		local function BarButton(Icon, Pos, Parent, Callback)
			local Button = {
				Callback = Callback or function() end,
			}

			Button.Frame = New("TextButton", {
				Size = UDim2.fromOffset(30, 30),
				AnchorPoint = Vector2.new(1, 0.5),
				BackgroundTransparency = 1,
				AutoButtonColor = false,
				Parent = Parent,
				Position = Pos,
				Text = "",
				ThemeTag = {
					BackgroundColor3 = "Text",
				},
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 6),
				}),
				New("ImageLabel", {
					Image = Icon,
					Size = UDim2.fromOffset(16, 16),
					Position = UDim2.fromScale(0.5, 0.5),
					AnchorPoint = Vector2.new(0.5, 0.5),
					BackgroundTransparency = 1,
					ImageTransparency = 0.45,
					ThemeTag = {
						ImageColor3 = "Text",
					},
				}),
			})

			Button.Icon = Button.Frame:FindFirstChildWhichIsA("ImageLabel", true)

			local Motor, SetTransparency = Creator.SpringMotor(1, Button.Frame, "BackgroundTransparency")
			local IconMotor, SetIcon = Creator.SpringMotor(0.45, Button.Icon, "ImageTransparency")

			HoverGate.Bind(Button.Frame, function()
				SetTransparency(0.92)

				if not Library.DialogOpen then
					SetIcon(0)
				end
			end, function()
				SetTransparency(1)
				SetIcon(0.45)
			end)
			AddSignal(Button.Frame.MouseButton1Down, function()
				SetTransparency(0.95)

				if not Library.DialogOpen then
					SetIcon(0.3)
				end
			end)
			AddSignal(Button.Frame.MouseButton1Up, function()
				SetTransparency(0.92)

				if not Library.DialogOpen then
					SetIcon(0)
				end
			end)
			AddSignal(Button.Frame.MouseButton1Click, Button.Callback)

			Button.SetCallback = function(Func)
				Button.Callback = Func
			end

			return Button
		end

		TitleBar.Frame = New("Frame", {
			Size = UDim2.new(1, 0, 0, 42),
			BackgroundTransparency = 1,
			Parent = Config.Parent,
		}, {
			New("Frame", {
				Size = UDim2.new(1, -16, 1, 0),
				Position = UDim2.new(0, 16, 0, 0),
				BackgroundTransparency = 1,
			}, {
				New("UIListLayout", {
					Padding = UDim.new(0, 5),
					FillDirection = Enum.FillDirection.Horizontal,
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
				New("TextLabel", {
					RichText = true,
					Text = Config.Title,
					FontFace = Font.new(
						"rbxasset://fonts/families/GothamSSm.json",
						Enum.FontWeight.Regular,
						Enum.FontStyle.Normal
					),
					TextSize = 12,
					TextXAlignment = "Left",
					TextYAlignment = "Center",
					Size = UDim2.fromScale(0, 1),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					ThemeTag = {
						TextColor3 = "Text",
					},
				}),
				New("TextLabel", {
					RichText = true,
					Text = Config.SubTitle,
					TextTransparency = 0.4,
					FontFace = Font.new(
						"rbxasset://fonts/families/GothamSSm.json",
						Enum.FontWeight.Regular,
						Enum.FontStyle.Normal
					),
					TextSize = 12,
					TextXAlignment = "Left",
					TextYAlignment = "Center",
					Size = UDim2.fromScale(0, 1),
					AutomaticSize = Enum.AutomaticSize.X,
					BackgroundTransparency = 1,
					ThemeTag = {
						TextColor3 = "Text",
					},
				}),
			}),
			New("Frame", {
				BackgroundTransparency = 0.5,
				Size = UDim2.new(1, 0, 0, 1),
				Position = UDim2.new(0, 0, 1, 0),
				ThemeTag = {
					BackgroundColor3 = "TitleBarLine",
					BackgroundTransparency = "TitleBarLineTransparency",
				},
			}),
		})

		local TitleIcons = Config.Icons

		if IconService.Parse(TitleIcons) ~= nil then
			local Header = TitleBar.Frame:FindFirstChildOfClass("Frame")
			local Layout = Header and Header:FindFirstChildOfClass("UIListLayout")

			TitleBar.Icon = New("ImageLabel", {
				LayoutOrder = -1,
				Size = UDim2.fromOffset(16, 16),
				BackgroundTransparency = 1,
				Parent = Header,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			})

			if Layout then
				Layout.VerticalAlignment = Enum.VerticalAlignment.Center
			end

			if IconService.Apply(TitleBar.Icon, TitleIcons) ~= true then
				TitleBar.Icon:Destroy()
				TitleBar.Icon = nil
			end
		end

		TitleBar.CloseButton = BarButton(Assets.Close, UDim2.new(1, -8, 0.5, 0), TitleBar.Frame, function()
			Library.Window:Dialog({
				Title = "Unload interface?",
				Content = "This removes the window, and you'll need to run the script again to open it. Changes not saved to a config will be lost.\n\nMinimize it instead to keep your current session.",
				Icon = "power",
				Tone = "Danger",
				Width = 400,
				Dismissible = true,
				Buttons = {
					{
						Title = "Cancel",
						Style = "Ghost",
						Align = "left",
					},
					{
						Title = "Minimize",
						Style = "Tonal",
						Callback = function()
							Library.Window:Minimize()
						end,
					},
					{
						Title = "Unload",
						Style = "Danger",
						Callback = function()
							Library:Destroy()
						end,
					},
				},
			})
		end)
		TitleBar.MaxButton = BarButton(Assets.Maximize, UDim2.new(1, -44, 0.5, 0), TitleBar.Frame, function()
			Config.Window.Maximize(not Config.Window.Maximized)
		end)
		TitleBar.MinButton = BarButton(Assets.Minimize, UDim2.new(1, -80, 0.5, 0), TitleBar.Frame, function()
			Library.Window:Minimize()
		end)

		return TitleBar
	end
end)()

Components.Notification = (function()
	local Spring = Flipper.Spring.New
	local Instant = Flipper.Instant.New
	local New = Creator.New

	local Notification = {}

	function Notification:Init(GUI)
		Notification.Holder = New("Frame", {
			Position = UDim2.new(1, -30, 1, -30),
			Size = UDim2.new(0, 310, 1, -30),
			AnchorPoint = Vector2.new(1, 1),
			BackgroundTransparency = 1,
			Parent = GUI,
		}, {
			New("UIListLayout", {
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Bottom,
				Padding = UDim.new(0, 20),
			}),
		})
	end

	function Notification:New(Config)
		Config.Title = Config.Title or "Title"
		Config.Content = Config.Content or "Content"
		Config.SubContent = Config.SubContent or ""
		Config.Duration = Config.Duration or nil
		Config.Buttons = Config.Buttons or {}
		local NewNotification = {
			Closed = false,
		}

		NewNotification.AcrylicPaint = Acrylic.AcrylicPaint()

		NewNotification.Title = New("TextLabel", {
			Position = UDim2.new(0, 14, 0, 17),
			Text = Config.Title,
			RichText = true,
			TextColor3 = Color3.fromRGB(255, 255, 255),
			TextTransparency = 0,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextSize = 13,
			TextXAlignment = "Left",
			TextYAlignment = "Center",
			Size = UDim2.new(1, -12, 0, 12),
			TextWrapped = true,
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		local NotificationIcons = Config.Icons or Config.Icon

		if IconService.Parse(NotificationIcons) ~= nil then
			NewNotification.Icon = New("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 14, 0, 23),
				Size = UDim2.fromOffset(18, 18),
				BackgroundTransparency = 1,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			})

			if IconService.Apply(NewNotification.Icon, NotificationIcons) == true then
				NewNotification.Title.Position = UDim2.new(0, 40, 0, 17)
				NewNotification.Title.Size = UDim2.new(1, -64, 0, 12)
			else
				NewNotification.Icon:Destroy()
				NewNotification.Icon = nil
			end
		end

		NewNotification.ContentLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Config.Content,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			TextWrapped = true,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		NewNotification.SubContentLabel = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			Text = Config.SubContent,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			AutomaticSize = Enum.AutomaticSize.Y,
			Size = UDim2.new(1, 0, 0, 14),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			TextWrapped = true,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		NewNotification.LabelHolder = New("Frame", {
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(14, 40),
			Size = UDim2.new(1, -28, 0, 0),
		}, {
			New("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 3),
			}),
			NewNotification.ContentLabel,
			NewNotification.SubContentLabel,
		})

		NewNotification.CloseButton = New("TextButton", {
			Text = "",
			Position = UDim2.new(1, -14, 0, 13),
			Size = UDim2.fromOffset(20, 20),
			AnchorPoint = Vector2.new(1, 0),
			BackgroundTransparency = 1,
		}, {
			New("ImageLabel", {
				Image = Components.Assets.Close,
				Size = UDim2.fromOffset(16, 16),
				Position = UDim2.fromScale(0.5, 0.5),
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				ThemeTag = {
					ImageColor3 = "Text",
				},
			}),
		})

		NewNotification.Root = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 1, 0),
			Position = UDim2.fromScale(1, 0),
		}, {
			NewNotification.AcrylicPaint.Frame,
			NewNotification.Title,
			NewNotification.CloseButton,
			NewNotification.LabelHolder,
		})

		if NewNotification.Icon then
			NewNotification.Icon.Parent = NewNotification.Root
		end

		if Config.Content == "" then
			NewNotification.ContentLabel.Visible = false
		end

		if Config.SubContent == "" then
			NewNotification.SubContentLabel.Visible = false
		end

		NewNotification.Holder = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 200),
			Parent = Notification.Holder,
		}, {
			NewNotification.Root,
		})

		local RootMotor = Flipper.GroupMotor.New({
			Scale = 1,
			Offset = 60,
		})

		RootMotor:OnStep(function(Values)
			NewNotification.Root.Position = UDim2.new(Values.Scale, Values.Offset, 0, 0)
		end)

		Creator.AddSignal(NewNotification.CloseButton.MouseButton1Click, function()
			NewNotification:Close()
		end)

		function NewNotification:Open()
			local ContentSize = NewNotification.LabelHolder.AbsoluteSize.Y
			NewNotification.Holder.Size = UDim2.new(1, 0, 0, 58 + ContentSize)

			RootMotor:SetGoal({
				Scale = Spring(0, { Frequency = 4.2, DampingRatio = 0.82 }),
				Offset = Spring(0, { Frequency = 4.2, DampingRatio = 0.72 }),
			})
		end

		function NewNotification:Close()
			if not NewNotification.Closed then
				NewNotification.Closed = true
				task.spawn(function()
					RootMotor:SetGoal({
						Scale = Spring(1, { Frequency = 5 }),
						Offset = Spring(60, { Frequency = 5 }),
					})
					task.wait(0.32)
					TweenService:Create(
						NewNotification.Holder,
						TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
						{ Size = UDim2.new(1, 0, 0, 0) }
					):Play()
					task.wait(0.22)
					if Library.UseAcrylic then
						NewNotification.AcrylicPaint.Model:Destroy()
					end
					NewNotification.Holder:Destroy()
				end)
			end
		end

		NewNotification:Open()
		if Config.Duration then
			task.delay(Config.Duration, function()
				NewNotification:Close()
			end)
		end
		return NewNotification
	end

	return Notification
end)()

Components.Dialog = (function()
	local New = Creator.New

	local Dialog = {
		Window = nil,
		Count = 0,
	}

	function Dialog:Init(Window)
		Dialog.Window = Window
		return Dialog
	end

	local function Glide(Object, Time, Properties, Style, Direction)
		local Tween = TweenService:Create(
			Object,
			TweenInfo.new(Time, Style or Enum.EasingStyle.Quint, Direction or Enum.EasingDirection.Out),
			Properties
		)

		Tween:Play()

		return Tween
	end

	local function Layout(Padding, Direction, Horizontal, Vertical)
		return New("UIListLayout", {
			Padding = UDim.new(0, Padding),
			FillDirection = Direction or Enum.FillDirection.Vertical,
			HorizontalAlignment = Horizontal or Enum.HorizontalAlignment.Left,
			VerticalAlignment = Vertical or Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
	end

	local function Label(Properties, Weight)
		Properties.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Weight or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
		Properties.TextXAlignment = Enum.TextXAlignment.Left
		Properties.TextYAlignment = Enum.TextYAlignment.Top
		Properties.BackgroundTransparency = 1

		return New("TextLabel", Properties)
	end

	local function Corner(Radius)
		return New("UICorner", {
			CornerRadius = UDim.new(0, Radius),
		})
	end

	local Variants = {
		Primary = { Color = "Accent", Solid = true },
		Secondary = { Color = "DialogButton", Fill = 0.3, Stroke = "DialogButtonBorder", StrokeFade = 0.5, Label = "Text" },
		Tonal = { Color = "Accent", Soft = true },
		Outline = { Color = "Accent", Fill = 1, StrokeFade = 0.15, Label = "Text" },
		Ghost = { Color = "DialogButton", Fill = 1, StrokeFade = 1, Label = "SubText" },
		Danger = { Color = "DangerBackground", Label = "DangerText", Solid = true },
		SoftDanger = { Color = "DangerBackground", Soft = true },
		Success = { Color = "SuccessBackground", Label = "SuccessText", Solid = true },
		SoftSuccess = { Color = "SuccessBackground", Soft = true },
		Warning = { Color = "WarningBackground", Label = "WarningText", Solid = true },
		SoftWarning = { Color = "WarningBackground", Soft = true },
	}

	local Tones = {
		Danger = "DangerBackground",
		Success = "SuccessBackground",
		Warning = "WarningBackground",
	}

	local function ResolveStyle(Options)
		local Requested = string.lower(tostring(Options.Style or (Options.Primary and "Primary") or "Secondary"))

		for Name in pairs(Variants) do
			if string.lower(Name) == Requested then
				return Name
			end
		end

		return "Secondary"
	end

	local function StyleButton(Button, Variant, Disabled)
		local Fill = Variant.Fill or (Variant.Soft and 0.82) or 0
		local TextKey = Variant.Soft and (Variant.Color .. "Soft") or Variant.Label or ("On" .. Variant.Color)

		for _, Object in ipairs({ Button.Frame, Button.HoverFrame }) do
			local Round = Object:FindFirstChildOfClass("UICorner")

			if Round then
				Round.CornerRadius = UDim.new(0, 9)
			end
		end

		Creator.OverrideTag(Button.Frame, { BackgroundColor3 = Variant.Color })
		Creator.OverrideTag(Button.Title, { TextColor3 = TextKey })
		Creator.OverrideTag(Button.HoverFrame, Variant.Solid and {} or { BackgroundColor3 = TextKey })

		Button.Frame.BackgroundTransparency = Fill

		if Variant.Solid then
			Button.HoverFrame.BackgroundColor3 = Color3.new(1, 1, 1)
		end

		Button.Title.FontFace = Font.new(
			"rbxasset://fonts/families/GothamSSm.json",
			(Variant.Solid or Variant.Soft) and Enum.FontWeight.SemiBold or Enum.FontWeight.Medium,
			Enum.FontStyle.Normal
		)

		local Stroke = Button.Frame:FindFirstChildOfClass("UIStroke")

		if Stroke then
			Creator.OverrideTag(Stroke, { Color = Variant.Stroke or Variant.Color })
			Stroke.Transparency = Variant.StrokeFade or (Variant.Soft and 0.7) or 0.35
		end

		if Variant.Solid then
			New("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 190)),
				Parent = Button.Frame,
			})
		end

		Button.Title.AnchorPoint = Vector2.new(0.5, 0.5)
		Button.Title.Position = UDim2.fromScale(0.5, 0.5)

		if Disabled then
			Button.Frame.BackgroundTransparency = 1 - (1 - Fill) * 0.45
			Button.Title.TextTransparency = 0.5
			Button.HoverFrame.Visible = false
			return
		end

		local Press = New("UIScale", {
			Scale = 1,
			Parent = Button.Title,
		})

		Creator.AddSignal(Button.Frame.MouseButton1Down, function()
			Glide(Press, 0.1, { Scale = 0.92 })
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Up, function()
			Glide(Press, 0.28, { Scale = 1 }, Enum.EasingStyle.Back)
		end)
		Creator.AddSignal(Button.Frame.MouseLeave, function()
			Glide(Press, 0.2, { Scale = 1 })
		end)
	end

	function Dialog:Create(Config)
		Config = Config or {}

		local Window = Dialog.Window
		local Fixed = Config.Fixed == true
		local NewDialog = {
			Buttons = 0,
			Opened = false,
			Closed = false,
			Fixed = Fixed,
		}
		local Tone = Tones[Config.Tone] or "Accent"

		NewDialog.TintFrame = New("TextButton", {
			Text = "",
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Color3.fromRGB(0, 0, 0),
			BackgroundTransparency = 1,
			AutoButtonColor = false,
			Parent = Window.Root,
		}, {
			Corner(8),
		})

		NewDialog.Overlay = NewDialog.TintFrame
		NewDialog.Scale = New("UIScale", {
			Scale = 0.86,
		})

		local RootSize = UDim2.fromOffset(300, 165)
		local RootAutomatic = Enum.AutomaticSize.None

		if not Fixed then
			local Room = Window.Root.AbsoluteSize.X - 40
			local Width = Config.Fit and Config.Width or math.clamp(Config.Width or 380, 240, math.max(240, Room))

			RootSize = UDim2.fromOffset(Width, 0)
			RootAutomatic = Enum.AutomaticSize.Y
		end

		NewDialog.Root = New("CanvasGroup", {
			Size = RootSize,
			AutomaticSize = RootAutomatic,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 0.5, 26),
			GroupTransparency = 1,
			Active = true,
			Parent = NewDialog.TintFrame,
			ThemeTag = {
				BackgroundColor3 = "Dialog",
			},
		}, {
			Corner(14),
			NewDialog.Scale,
		})

		New("Frame", {
			Size = UDim2.new(1, 0, 0, 96),
			ZIndex = 0,
			Parent = NewDialog.Root,
			ThemeTag = {
				BackgroundColor3 = Tone,
			},
		}, {
			New("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new(0.86, 1),
			}),
		})

		if Fixed then
			NewDialog.Holder = NewDialog.Root

			NewDialog.Title = Label({
				Text = Config.Title or "Dialog",
				TextColor3 = Color3.fromRGB(240, 240, 240),
				TextSize = 22,
				Size = UDim2.new(1, 0, 0, 22),
				Position = UDim2.fromOffset(20, 25),
				Parent = NewDialog.Root,
				ThemeTag = {
					TextColor3 = "Text",
				},
			}, Enum.FontWeight.SemiBold)

			NewDialog.ButtonHolder = New("Frame", {
				Size = UDim2.new(1, -40, 1, -40),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				BackgroundTransparency = 1,
			}, {
				Layout(10, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Center, Enum.VerticalAlignment.Center),
			})

			NewDialog.ButtonHolderFrame = New("Frame", {
				Size = UDim2.new(1, 0, 0, 70),
				Position = UDim2.new(0, 0, 1, -70),
				BackgroundTransparency = 1,
				Parent = NewDialog.Root,
			}, {
				NewDialog.ButtonHolder,
			})
		else
			local Body = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = NewDialog.Root,
			}, {
				New("UIPadding", {
					PaddingTop = UDim.new(0, 22),
					PaddingLeft = UDim.new(0, 22),
					PaddingRight = UDim.new(0, 22),
					PaddingBottom = UDim.new(0, 18),
				}),
				Layout(16),
			})

			local Header = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1,
				Parent = Body,
			}, {
				Layout(14, Enum.FillDirection.Horizontal),
			})

			local HasIcon = false

			if IconService.Parse(Config.Icon) ~= nil then
				local Icon = New("ImageLabel", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromScale(0.5, 0.5),
					Size = UDim2.fromOffset(20, 20),
					BackgroundTransparency = 1,
					ThemeTag = {
						ImageColor3 = Tone,
					},
				})

				HasIcon = IconService.Apply(Icon, Config.Icon) == true

				if HasIcon then
					local Badge = New("Frame", {
						Size = UDim2.fromOffset(42, 42),
						BackgroundTransparency = 0.82,
						LayoutOrder = 1,
						Parent = Header,
						ThemeTag = {
							BackgroundColor3 = Tone,
						},
					}, {
						Corner(21),
						New("UIStroke", {
							Transparency = 0.55,
							ThemeTag = {
								Color = Tone,
							},
						}),
					})

					Icon.Parent = Badge
					NewDialog.IconScale = New("UIScale", {
						Scale = 0.4,
						Parent = Icon,
					})
				else
					Icon:Destroy()
				end
			end

			local Heading = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, HasIcon and -56 or 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 2,
				Parent = Header,
			}, {
				Layout(4),
			})

			NewDialog.Title = Label({
				Text = Config.Title or "Dialog",
				RichText = true,
				TextColor3 = Color3.fromRGB(240, 240, 240),
				TextSize = 18,
				TextWrapped = true,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = 1,
				Parent = Heading,
				ThemeTag = {
					TextColor3 = "Text",
				},
			}, Enum.FontWeight.SemiBold)

			local Description = Config.Description or Config.Content

			NewDialog.Description = Label({
				Text = Description or "",
				RichText = true,
				TextColor3 = Color3.fromRGB(200, 200, 200),
				TextSize = 14,
				LineHeight = 1.15,
				TextWrapped = true,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Visible = Description ~= nil and Description ~= "",
				LayoutOrder = 2,
				Parent = Heading,
				ThemeTag = {
					TextColor3 = "SubText",
				},
			})

			NewDialog.Holder = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Visible = Config.Build ~= nil,
				LayoutOrder = 2,
				Parent = Body,
			}, {
				Layout(8),
			})

			NewDialog.ButtonRow = New("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 36),
				LayoutOrder = 3,
				Parent = Body,
			})

			local function Group(Anchor)
				return New("Frame", {
					BackgroundTransparency = 1,
					AnchorPoint = Vector2.new(Anchor, 0.5),
					Position = UDim2.fromScale(Anchor, 0.5),
					Size = UDim2.fromOffset(0, 36),
					AutomaticSize = Enum.AutomaticSize.X,
					Parent = NewDialog.ButtonRow,
				}, {
					Layout(8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center),
				})
			end

			NewDialog.Groups = {
				left = Group(0),
				center = Group(0.5),
				right = Group(1),
			}
		end

		function NewDialog:GetScale()
			local Natural = NewDialog.FitSize

			if not Natural then
				return 1
			end

			local Room = Window.Root.AbsoluteSize - Vector2.new(16, 16)

			return math.clamp(math.min(Room.X / Natural.X, Room.Y / Natural.Y), 0.4, 1)
		end

		function NewDialog:Fit(Width, Height)
			NewDialog.FitSize = Vector2.new(Width, Height)

			if NewDialog.Opened and not NewDialog.Closed then
				Glide(NewDialog.Scale, 0.3, { Scale = NewDialog:GetScale() })
			end
		end

		function NewDialog:Open()
			if NewDialog.Opened or NewDialog.Closed then
				return
			end

			NewDialog.Opened = true
			Dialog.Count = Dialog.Count + 1
			Library.DialogOpen = true

			Glide(NewDialog.TintFrame, 0.35, { BackgroundTransparency = 0.5 })
			Glide(NewDialog.Root, 0.24, { GroupTransparency = 0 })
			Glide(NewDialog.Root, 0.45, { Position = UDim2.fromScale(0.5, 0.5) })
			Glide(NewDialog.Scale, 0.42, { Scale = NewDialog:GetScale() }, Enum.EasingStyle.Back)

			if NewDialog.IconScale then
				task.delay(0.08, Glide, NewDialog.IconScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
			end
		end

		function NewDialog:Close()
			if NewDialog.Closed then
				return
			end

			NewDialog.Closed = true

			if NewDialog.Opened then
				Dialog.Count = math.max(Dialog.Count - 1, 0)
				Library.DialogOpen = Dialog.Count > 0
			end

			Glide(NewDialog.TintFrame, 0.2, { BackgroundTransparency = 1 })
			Glide(NewDialog.Root, 0.16, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Glide(NewDialog.Root, 0.2, { Position = UDim2.new(0.5, 0, 0.5, 14) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Glide(NewDialog.Scale, 0.2, { Scale = 0.92 * NewDialog:GetScale() }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

			task.delay(0.3, function()
				NewDialog.TintFrame:Destroy()
				Library:SafeCallback(Config.OnClose, NewDialog)
			end)
		end

		function NewDialog:IsOpen()
			return NewDialog.Opened and not NewDialog.Closed
		end

		function NewDialog:SetTitle(Value)
			Creator.SetText(NewDialog.Title, Value)
		end

		function NewDialog:SetDescription(Value)
			if NewDialog.Description then
				Creator.SetText(NewDialog.Description, Value or "")
				NewDialog.Description.Visible = Value ~= nil and Value ~= ""
			end
		end

		function NewDialog:Button(Title, Callback, Options)
			Options = typeof(Options) == "table" and Options or {}
			NewDialog.Buttons = NewDialog.Buttons + 1
			Title = Title or "Button"

			local Parent = NewDialog.ButtonHolder

			if not Fixed then
				local Side = string.lower(tostring(Options.Align or Options.Side or "right"))
				Parent = NewDialog.Groups[Side] or NewDialog.Groups.right
			end

			local Variant = Variants[ResolveStyle(Options)]
			local Levels = Variant.Solid and { Hover = 0.86, Press = 0.78 } or { Hover = 0.92, Press = 0.86 }
			local Button = Components.Button("", Parent, true, Levels)
			Creator.SetText(Button.Title, Title)

			if Fixed then
				for _, Btn in next, NewDialog.ButtonHolder:GetChildren() do
					if Btn:IsA("TextButton") then
						Btn.Size =
							UDim2.new(1 / NewDialog.Buttons, -(((NewDialog.Buttons - 1) * 10) / NewDialog.Buttons), 0, 36)
					end
				end
			else
				Button.Frame.LayoutOrder = NewDialog.Buttons
				local Bounds = TextService:GetTextSize(Title, 14, Enum.Font.GothamBold, Vector2.new(math.huge, 36))
				Button.Frame.Size = UDim2.fromOffset(math.max(92, Bounds.X + 34), 36)
			end

			StyleButton(Button, Variant, Options.Disabled)

			Creator.AddSignal(Button.Frame.MouseButton1Click, function()
				if Options.Disabled or NewDialog.Closed then
					return
				end

				Library:SafeCallback(Callback, NewDialog)

				if Options.Close ~= false then
					NewDialog:Close()
				end
			end)

			return Button
		end

		if Config.Build then
			Library:SafeCallback(Config.Build, NewDialog.Holder, NewDialog)
		end

		if Config.Dismissible then
			Creator.AddSignal(NewDialog.TintFrame.MouseButton1Click, function()
				NewDialog:Close()
			end)
		end

		return NewDialog
	end

	Dialog.Variants = Variants
	Dialog.ResolveStyle = ResolveStyle
	Dialog.StyleButton = StyleButton

	return Dialog
end)()

Components.Popup = (function()
	local New = Creator.New

	local Popup = {
		Window = nil,
		Active = {},
	}

	function Popup:Init(Window)
		Popup.Window = Window
		return Popup
	end

	local Held = {}
	local Watch = nil

	local function Inside(Object)
		for _, Item in ipairs(Popup.Active) do
			if Item.Root and Object:IsDescendantOf(Item.Root) then
				return true
			end
		end

		return false
	end

	local function Freeze(Scroller)
		if Held[Scroller] or Inside(Scroller) then
			return
		end

		local Entry = { State = Scroller.ScrollingEnabled }

		Entry.Signal = Scroller:GetPropertyChangedSignal("ScrollingEnabled"):Connect(function()
			if Scroller.ScrollingEnabled then
				Entry.State = true
				Scroller.ScrollingEnabled = false
			end
		end)

		Held[Scroller] = Entry
		Scroller.ScrollingEnabled = false
	end

	local function Thaw(Scroller)
		local Entry = Held[Scroller]

		if not Entry then
			return
		end

		Held[Scroller] = nil
		Entry.Signal:Disconnect()

		if Scroller.Parent then
			Scroller.ScrollingEnabled = Entry.State
		end
	end

	function Popup:Engage()
		local Root = Popup.Window and Popup.Window.Root

		if not Root or Watch then
			return
		end

		for _, Object in ipairs(Root:GetDescendants()) do
			if Object:IsA("ScrollingFrame") then
				Freeze(Object)
			end
		end

		Watch = Root.DescendantAdded:Connect(function(Object)
			if Object:IsA("ScrollingFrame") then
				task.defer(Freeze, Object)
			end
		end)
	end

	function Popup:Disengage()
		if Watch then
			Watch:Disconnect()
			Watch = nil
		end

		for Scroller in pairs(table.clone(Held)) do
			Thaw(Scroller)
		end
	end

	local Tones = {
		Danger = "DangerBackground",
		Success = "SuccessBackground",
		Warning = "WarningBackground",
	}

	local Placements = {
		center = { Anchor = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), Shift = 12 },
		top = { Anchor = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 56), Shift = -12 },
		bottom = { Anchor = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -16), Shift = 12 },
		topleft = { Anchor = Vector2.new(0, 0), Position = UDim2.new(0, 16, 0, 56), Shift = -12 },
		topright = { Anchor = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 56), Shift = -12 },
		bottomleft = { Anchor = Vector2.new(0, 1), Position = UDim2.new(0, 16, 1, -16), Shift = 12 },
		bottomright = { Anchor = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -16), Shift = 12 },
	}

	local function Layout(Padding, Direction, Horizontal, Vertical)
		return New("UIListLayout", {
			Padding = UDim.new(0, Padding),
			FillDirection = Direction or Enum.FillDirection.Vertical,
			HorizontalAlignment = Horizontal or Enum.HorizontalAlignment.Left,
			VerticalAlignment = Vertical or Enum.VerticalAlignment.Top,
			SortOrder = Enum.SortOrder.LayoutOrder,
		})
	end

	local function Label(Properties, Weight)
		Properties.FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Weight or Enum.FontWeight.Regular, Enum.FontStyle.Normal)
		Properties.TextXAlignment = Enum.TextXAlignment.Left
		Properties.TextYAlignment = Enum.TextYAlignment.Top
		Properties.BackgroundTransparency = 1

		return New("TextLabel", Properties)
	end

	function Popup:Create(Config)
		Config = Config or {}

		local Window = Popup.Window
		local NewPopup = {
			Buttons = 0,
			Opened = false,
			Closed = false,
		}
		local Tone = Tones[Config.Tone] or "Accent"
		local Width = math.clamp(Config.Width or 320, 200, math.max(200, Window.Root.AbsoluteSize.X - 32))
		local Place = Placements[string.lower(tostring(Config.Placement or "Center"))] or Placements.center
		local AnchorPoint = Place.Anchor
		local Final = Place.Position
		local Start = UDim2.new(Final.X.Scale, Final.X.Offset, Final.Y.Scale, Final.Y.Offset + Place.Shift)
		local Target = Config.Target

		if typeof(Target) ~= "Instance" or not Target:IsA("GuiObject") or not Target:IsDescendantOf(Window.Root) then
			Target = nil
		end

		local Anchored = Target ~= nil
		local Compact = Config.Compact == true
		local Shift = Place.Shift

		if Anchored then
			AnchorPoint = Vector2.zero
			Final = UDim2.fromOffset(0, 0)
			Start = Final
			Shift = -8
		end

		NewPopup.Scale = New("UIScale", {
			Scale = 0.94,
		})

		NewPopup.Root = New("CanvasGroup", {
			Size = UDim2.fromOffset(Width, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			AnchorPoint = AnchorPoint,
			Position = Start,
			GroupTransparency = 1,
			Active = true,
			Parent = Window.Root,
			ThemeTag = {
				BackgroundColor3 = "Dialog",
			},
		}, {
			Corner(12),
			NewPopup.Scale,
			New("UIStroke", {
				Transparency = 0.45,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "ElementBorder",
				},
			}),
		})

		New("Frame", {
			Size = UDim2.new(1, 0, 0, 64),
			ZIndex = 0,
			Parent = NewPopup.Root,
			ThemeTag = {
				BackgroundColor3 = Tone,
			},
		}, {
			New("UIGradient", {
				Rotation = 90,
				Transparency = NumberSequence.new(0.86, 1),
			}),
		})

		local Body = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Parent = NewPopup.Root,
		}, {
			New("UIPadding", {
				PaddingTop = UDim.new(0, 16),
				PaddingLeft = UDim.new(0, 16),
				PaddingRight = UDim.new(0, 16),
				PaddingBottom = UDim.new(0, Compact and 16 or 14),
			}),
			Layout(12),
		})

		local Header = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Visible = not Compact,
			LayoutOrder = 1,
			Parent = Body,
		}, {
			Layout(12, Enum.FillDirection.Horizontal),
		})

		local HasIcon = false

		if IconService.Parse(Config.Icons or Config.Icon) ~= nil then
			local Icon = New("ImageLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18),
				BackgroundTransparency = 1,
				ThemeTag = {
					ImageColor3 = Tone,
				},
			})

			HasIcon = IconService.Apply(Icon, Config.Icons or Config.Icon) == true

			if HasIcon then
				local Badge = New("Frame", {
					Size = UDim2.fromOffset(36, 36),
					BackgroundTransparency = 0.82,
					LayoutOrder = 1,
					Parent = Header,
					ThemeTag = {
						BackgroundColor3 = Tone,
					},
				}, {
					Corner(18),
					New("UIStroke", {
						Transparency = 0.55,
						ThemeTag = {
							Color = Tone,
						},
					}),
				})

				Icon.Parent = Badge
			else
				Icon:Destroy()
			end
		end

		local Heading = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, HasIcon and -48 or 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			Parent = Header,
		}, {
			Layout(3),
		})

		NewPopup.Title = Label({
			Text = Config.Title or "Popup",
			RichText = true,
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = 16,
			TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 1,
			Parent = Heading,
			ThemeTag = {
				TextColor3 = "Text",
			},
		}, Enum.FontWeight.SemiBold)

		local Description = Config.Description or Config.Content

		NewPopup.Description = Label({
			Text = Description or "",
			RichText = true,
			TextColor3 = Color3.fromRGB(200, 200, 200),
			TextSize = 13,
			LineHeight = 1.15,
			TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Visible = Description ~= nil and Description ~= "",
			LayoutOrder = 2,
			Parent = Heading,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		NewPopup.Holder = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			Visible = Config.Build ~= nil,
			LayoutOrder = 2,
			Parent = Body,
		}, {
			Layout(8),
		})

		local ButtonRow

		local function Fallback()
			if not Anchored then
				return Final
			end

			local Root = Window.Root
			local Gui = Root:FindFirstAncestorWhichIsA("LayerCollector")
			local Zoom = Root:FindFirstChildOfClass("UIScale")
			local Factor = Zoom and Zoom.Scale > 0 and Zoom.Scale or 1
			local Own = NewPopup.Scale.Scale > 0 and NewPopup.Scale.Scale or 1
			local Size = NewPopup.Root.AbsoluteSize / Own
			local Screen = Gui and Gui.AbsoluteSize or Root.AbsoluteSize
			local X = Target.AbsolutePosition.X + Target.AbsoluteSize.X - Size.X
			local Y = Target.AbsolutePosition.Y + Target.AbsoluteSize.Y + 6 * Factor

			if Y + Size.Y > Screen.Y - 8 then
				Y = Target.AbsolutePosition.Y - Size.Y - 6 * Factor
			end

			X = math.clamp(X, 8, math.max(8, Screen.X - Size.X - 8))
			Y = math.clamp(Y, 8, math.max(8, Screen.Y - Size.Y - 8))

			return UDim2.fromOffset((X - Root.AbsolutePosition.X) / Factor, (Y - Root.AbsolutePosition.Y) / Factor)
		end

		local function Rest(Offset)
			local Goal = Fallback()

			return Goal + UDim2.fromOffset(0, Offset)
		end

		function NewPopup:Open()
			if NewPopup.Opened or NewPopup.Closed then
				return
			end

			NewPopup.Opened = true
			table.insert(Popup.Active, NewPopup)

			if #Popup.Active == 1 then
				Popup:Engage()
			end

			task.spawn(function()
				if Anchored then
					RenderStepped:Wait()

					if NewPopup.Closed then
						return
					end

					NewPopup.Root.Position = Rest(Shift)
				end

				if NewPopup.Closed then
					return
				end

				Glide(NewPopup.Root, 0.22, { GroupTransparency = 0 })
				Glide(NewPopup.Root, 0.4, { Position = Rest(0) })
				Glide(NewPopup.Scale, 0.38, { Scale = 1 }, Enum.EasingStyle.Back)

				if Config.Duration and Config.Duration > 0 then
					task.delay(Config.Duration, function()
						NewPopup:Close()
					end)
				end
			end)
		end

		function NewPopup:Close()
			if NewPopup.Closed then
				return
			end

			NewPopup.Closed = true
			NewPopup.ClosedAt = os.clock()

			local Index = table.find(Popup.Active, NewPopup)

			if Index then
				table.remove(Popup.Active, Index)
			end

			if #Popup.Active == 0 then
				Popup:Disengage()
			end

			if NewPopup.Outside then
				Creator.RemoveSignal(NewPopup.Outside)
				NewPopup.Outside = nil
			end

			Glide(NewPopup.Root, 0.16, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Glide(NewPopup.Root, 0.2, { Position = Anchored and Rest(Shift) or Start }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Glide(NewPopup.Scale, 0.2, { Scale = 0.96 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)

			task.delay(0.25, function()
				NewPopup.Root:Destroy()
				Library:SafeCallback(Config.OnClose, NewPopup)
			end)
		end

		function NewPopup:IsOpen()
			return NewPopup.Opened and not NewPopup.Closed
		end

		function NewPopup:SetTitle(Value)
			Creator.SetText(NewPopup.Title, Value)
		end

		function NewPopup:SetDescription(Value)
			Creator.SetText(NewPopup.Description, Value or "")
			NewPopup.Description.Visible = Value ~= nil and Value ~= ""
		end

		function NewPopup:Button(Title, Callback, Options)
			Options = typeof(Options) == "table" and Options or {}
			NewPopup.Buttons = NewPopup.Buttons + 1
			Title = Title or "Button"

			if not ButtonRow then
				ButtonRow = New("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 0, 34),
					LayoutOrder = 3,
					Parent = Body,
				}, {
					Layout(8, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Center),
				})
			end

			local Dialog = Components.Dialog
			local Variant = Dialog.Variants[Dialog.ResolveStyle(Options)]
			local Levels = Variant.Solid and { Hover = 0.86, Press = 0.78 } or { Hover = 0.92, Press = 0.86 }
			local Button = Components.Button("", ButtonRow, true, Levels)

			Creator.SetText(Button.Title, Title)
			Button.Frame.LayoutOrder = NewPopup.Buttons

			local Bounds = TextService:GetTextSize(Title, 14, Enum.Font.GothamBold, Vector2.new(math.huge, 34))

			Button.Frame.Size = UDim2.fromOffset(math.max(80, Bounds.X + 30), 34)

			Dialog.StyleButton(Button, Variant, Options.Disabled)

			Creator.AddSignal(Button.Frame.MouseButton1Click, function()
				if Options.Disabled or NewPopup.Closed then
					return
				end

				Library:SafeCallback(Callback, NewPopup)

				if Options.Close ~= false then
					NewPopup:Close()
				end
			end)

			return Button
		end

		if Config.Build then
			Library:SafeCallback(Config.Build, NewPopup.Holder, NewPopup)
		end

		if Config.Dismissible ~= false then
			NewPopup.Outside = Creator.AddSignal(UserInputService.InputBegan, function(Input)
				if NewPopup.Closed or not NewPopup.Opened then
					return
				end

				if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
					return
				end

				local Position, Size = NewPopup.Root.AbsolutePosition, NewPopup.Root.AbsoluteSize
				local Inside = Input.Position.X >= Position.X
					and Input.Position.X <= Position.X + Size.X
					and Input.Position.Y >= Position.Y
					and Input.Position.Y <= Position.Y + Size.Y

				if not Inside then
					NewPopup:Close()
				end
			end)
		end

		return NewPopup
	end

	function Popup:CloseAll()
		for _, Item in ipairs(table.clone(Popup.Active)) do
			Item:Close()
		end
	end

	return Popup
end)()

Components.Tab = (function()
	local New = Creator.New
	local Spring = Flipper.Spring.New
	local Instant = Flipper.Instant.New

	local Shown = setmetatable({}, { __mode = "k" })

	local Watched = setmetatable({}, { __mode = "k" })
	local LabelCache = setmetatable({}, { __mode = "k" })
	local DimInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

	local function SearchLabels(Root)
		local List = LabelCache[Root]

		if List then
			return List
		end

		List = {}

		if Root:IsA("TextLabel") or Root:IsA("TextButton") then
			table.insert(List, Root)
		end

		for _, Descendant in ipairs(Root:GetDescendants()) do
			if Descendant:IsA("TextLabel") or Descendant:IsA("TextButton") then
				table.insert(List, Descendant)
			end
		end

		LabelCache[Root] = List

		if not Watched[Root] then
			Watched[Root] = true

			local function Invalidate()
				LabelCache[Root] = nil
			end

			Creator.AddSignal(Root.DescendantAdded, Invalidate)
			Creator.AddSignal(Root.DescendantRemoving, Invalidate)
		end

		return List
	end

	local function SearchText(List, Root)
		local Parts = {}

		for _, Label in ipairs(List) do
			if Label == Root or Label.Visible then
				local Text = Components.SearchPlain(Label)

				if Text ~= "" then
					table.insert(Parts, Text)
				end
			end
		end

		return table.concat(Parts, "\n")
	end

	local function SetShown(Item, Visible)
		local Hidden = Item:GetAttribute("Hidden") == true

		if Visible then
			if Shown[Item] ~= nil then
				Item.Visible = Shown[Item] and not Hidden
				Shown[Item] = nil
			end
		else
			if Shown[Item] == nil then
				Shown[Item] = Hidden or Item.Visible
			end

			Item.Visible = false
		end
	end

	local TabModule = {
		Window = nil,
		Tabs = {},
		Containers = {},
		SelectedTab = 0,
		TabCount = 0,
	}

	function TabModule:Init(Window)
		TabModule.Window = Window
		return TabModule
	end

	function TabModule:GetCurrentTabPos()
		local TabHolderPos = TabModule.Window.TabHolder.AbsolutePosition.Y
		local TabPos = TabModule.Tabs[TabModule.SelectedTab].Frame.AbsolutePosition.Y

		return TabPos - TabHolderPos
	end

	function TabModule:New(Title, Icon, Parent, Description)
		local Window = TabModule.Window
		local Elements = Library.Elements

		TabModule.TabCount = TabModule.TabCount + 1
		local TabIndex = TabModule.TabCount

		local Tab = {
			Selected = false,
			Name = Title,
			Description = Description or "",
			Type = "Tab",
		}

		local IconLabel = New("ImageLabel", {
			AnchorPoint = Vector2.new(0, 0.5),
			Size = UDim2.fromOffset(16, 16),
			Position = UDim2.new(0, 8, 0.5, 0),
			BackgroundTransparency = 1,
			ThemeTag = {
				ImageColor3 = "Text",
			},
		})

		local HasIcon = false

		if Icon ~= nil and Icon ~= "" then
			HasIcon = IconService.Apply(IconLabel, Icon) == true
		end

		Tab.Frame = New("TextButton", {
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundTransparency = 1,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "Tab",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
			New("TextLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = HasIcon and UDim2.new(0, 30, 0.5, 0) or UDim2.new(0, 12, 0.5, 0),
				Text = Title,
				RichText = true,
				TextColor3 = Color3.fromRGB(255, 255, 255),
				TextTransparency = 0,
				FontFace = Font.new(
					"rbxasset://fonts/families/GothamSSm.json",
					Enum.FontWeight.Regular,
					Enum.FontStyle.Normal
				),
				TextSize = 12,
				TextXAlignment = "Left",
				TextYAlignment = "Center",
				Size = UDim2.new(1, -12, 1, 0),
				BackgroundTransparency = 1,
				ThemeTag = {
					TextColor3 = "Text",
				},
			}),
			IconLabel,
		})

		local ContainerLayout = New("UIListLayout", {
			Padding = UDim.new(0, 5),
			SortOrder = Enum.SortOrder.LayoutOrder,
		})

		Tab.ContainerFrame = New("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Parent = Window.ContainerHolder,
			Visible = false,
			BottomImage = "rbxassetid://6889812791",
			MidImage = "rbxassetid://6889812721",
			TopImage = "rbxassetid://6276641225",
			ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
			ScrollBarImageTransparency = 0.95,
			ScrollBarThickness = 3,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
		}, {
			ContainerLayout,
			New("UIPadding", {
				PaddingRight = UDim.new(0, 10),
				PaddingLeft = UDim.new(0, 1),
				PaddingTop = UDim.new(0, 1),
				PaddingBottom = UDim.new(0, 1),
			}),
		})

		Creator.AddSignal(ContainerLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			Tab.ContainerFrame.CanvasSize = UDim2.new(0, 0, 0, ContainerLayout.AbsoluteContentSize.Y + 2)
		end)

		Creator.AddSignal(Tab.Frame.MouseButton1Click, function()
			TabModule:SelectTab(TabIndex)
		end)

		TabModule.Containers[TabIndex] = Tab.ContainerFrame
		TabModule.Tabs[TabIndex] = Tab

		Tab.Container = Tab.ContainerFrame
		Tab.ScrollFrame = Tab.Container

		local TabLabel = Tab.Frame:FindFirstChildOfClass("TextLabel")
		local Dimmed = false

		local EmptyLabel = New("TextLabel", {
			Text = "",
			Size = UDim2.new(1, 0, 0, 60),
			BackgroundTransparency = 1,
			LayoutOrder = 1000000000,
			Visible = false,
			TextWrapped = true,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
			TextSize = 12,
			Parent = Tab.ContainerFrame,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		Tab.SearchItems = {}
		Tab.SearchSections = {}
		Tab.SearchScores = setmetatable({}, { __mode = "k" })

		local Badge = New("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -8, 0.5, 0),
			Size = UDim2.fromOffset(22, 16),
			Text = "",
			Visible = false,
			BackgroundTransparency = 0.88,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
			TextSize = 10,
			ZIndex = 3,
			Parent = Tab.Frame,
			ThemeTag = {
				BackgroundColor3 = "Accent",
				TextColor3 = "Text",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
		})

		local function Judge(Text, Needle, Reset)
			if Reset then
				return true, 1
			end

			local Score = Components.SearchScore(Text, Needle)

			return Score > 0, Score
		end

		function Tab:RefreshSearch()
			local Needle = TabModule.Window and TabModule.Window.SearchNeedle or ""

			if Needle ~= "" then
				Tab:ApplySearch(Needle)
			end
		end

		function Tab:ApplySearch(Needle)
			local Reset = Needle == ""
			local Count = 0
			local Weight = 0

			for Index = #Tab.SearchItems, 1, -1 do
				if not Tab.SearchItems[Index].Parent then
					table.remove(Tab.SearchItems, Index)
				end
			end

			for Index = #Tab.SearchSections, 1, -1 do
				local Record = Tab.SearchSections[Index]

				if not Record.Root.Parent then
					table.remove(Tab.SearchSections, Index)
				else
					for Order = #Record.Items, 1, -1 do
						if not Record.Items[Order].Parent then
							table.remove(Record.Items, Order)
						end
					end
				end
			end

			for _, Item in ipairs(Tab.SearchItems) do
				local List = SearchLabels(Item)
				local Hit, Score = Judge(SearchText(List, Item), Needle, Reset)

				Tab.SearchScores[Item] = (Hit and not Reset) and Score or nil
				Components.SearchHighlight(List, Hit and Needle or "")
				SetShown(Item, Hit)

				if Hit and Item.Visible then
					Count = Count + 1
					Weight = Weight + Score
				end
			end

			for _, Record in ipairs(Tab.SearchSections) do
				local Title = Record.Title and Components.SearchPlain(Record.Title) or ""
				local Any = Reset

				for _, Item in ipairs(Record.Items) do
					local List = SearchLabels(Item)
					local Hit, Score = Judge(Title .. "\n" .. SearchText(List, Item), Needle, Reset)

					Tab.SearchScores[Item] = (Hit and not Reset) and Score or nil
					Components.SearchHighlight(List, Hit and Needle or "")
					SetShown(Item, Hit)

					if Hit and Item.Visible then
						Count = Count + 1
						Weight = Weight + Score
						Any = true
					end
				end

				if Record.Title then
					Components.SearchHighlight({ Record.Title }, Any and Needle or "")
				end

				SetShown(Record.Root, Any)
			end

			local Empty = not Reset and Count == 0

			EmptyLabel.Text = Empty and ('No results for "' .. Needle .. '"') or ""
			EmptyLabel.Visible = Empty

			Badge.Visible = not Reset and Count > 0
			Badge.Text = Count > 99 and "99+" or tostring(Count)

			if TabLabel then
				Components.SearchHighlight({ TabLabel }, Needle)
			end

			if Empty ~= Dimmed then
				Dimmed = Empty

				local Goal = Empty and 0.55 or 0

				if TabLabel then
					TweenService:Create(TabLabel, DimInfo, { TextTransparency = Goal }):Play()
				end

				TweenService:Create(IconLabel, DimInfo, { ImageTransparency = Goal }):Play()
			end

			return Count, Weight
		end

		function Tab:MatchList()
			local List = {}

			local function Consider(Item)
				if Item.Parent and Item.Visible and Tab.SearchScores[Item] and Item.AbsoluteSize.Y > 0 then
					table.insert(List, Item)
				end
			end

			for _, Item in ipairs(Tab.SearchItems) do
				Consider(Item)
			end

			for _, Record in ipairs(Tab.SearchSections) do
				for _, Item in ipairs(Record.Items) do
					Consider(Item)
				end
			end

			table.sort(List, function(Left, Right)
				return Left.AbsolutePosition.Y < Right.AbsolutePosition.Y
			end)

			return List
		end

		function Tab:BestMatch()
			local Best, BestScore, BestY = nil, 0, math.huge

			for Index, Item in ipairs(Tab:MatchList()) do
				local Score = Tab.SearchScores[Item]
				local Y = Item.AbsolutePosition.Y

				if Score > BestScore or (Score == BestScore and Y < BestY) then
					Best, BestScore, BestY = Index, Score, Y
				end
			end

			return Best
		end

		function Tab:ScrollToMatch(Item)
			if not Item then
				local List = Tab:MatchList()
				local Index = Tab:BestMatch()

				Item = Index and List[Index]
			end

			if not Item or not Item.Parent then
				return
			end

			local Container = Tab.ContainerFrame
			local Target = Container.CanvasPosition.Y + Item.AbsolutePosition.Y - Container.AbsolutePosition.Y - 8
			local Limit = math.max(0, Container.AbsoluteCanvasSize.Y - Container.AbsoluteWindowSize.Y)

			local Scroll = TweenService:Create(
				Container,
				TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ CanvasPosition = Vector2.new(0, math.clamp(Target, 0, Limit)) }
			)

			Scroll:Play()
			Scroll.Completed:Wait()

			if not Item.Parent or not Window.ContainerHolder then
				return
			end

			local Holder = Window.ContainerHolder
			local Stroke = New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Thickness = 2,
				Transparency = 0.1,
				ThemeTag = {
					Color = "Accent",
				},
			})

			local Ring = New("Frame", {
				Position = UDim2.fromOffset(
					Item.AbsolutePosition.X - Holder.AbsolutePosition.X,
					Item.AbsolutePosition.Y - Holder.AbsolutePosition.Y
				),
				Size = UDim2.fromOffset(Item.AbsoluteSize.X, Item.AbsoluteSize.Y),
				BackgroundTransparency = 1,
				ZIndex = 50,
				Parent = Holder,
			}, {
				New("UICorner", {
					CornerRadius = UDim.new(0, 6),
				}),
				Stroke,
			})

			local Fade = TweenService:Create(
				Stroke,
				TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
				{ Transparency = 1 }
			)

			Fade.Completed:Once(function()
				Ring:Destroy()
			end)

			Fade:Play()
		end

		Tab.IndexChild = function(Child)
			table.insert(Tab.SearchItems, Child)
			Tab:RefreshSearch()
		end

		function Tab:AddSection(SectionTitle, SectionIcons)
			if typeof(SectionTitle) == "table" then
				SectionIcons = SectionTitle.Icons or SectionTitle.Icon
				SectionTitle = SectionTitle.Title
			end

			local Section = { Type = "Section" }

			local SectionFrame = Components.Section(SectionTitle, Tab.Container, SectionIcons)
			Section.Container = SectionFrame.Container
			Section.ScrollFrame = Tab.Container

			local Record = {
				Root = SectionFrame.Root,
				Title = SectionFrame.Root:FindFirstChildOfClass("TextLabel"),
				Items = {},
			}

			table.insert(Tab.SearchSections, Record)

			Section.IndexChild = function(Child)
				table.insert(Record.Items, Child)
				Tab:RefreshSearch()
			end

			setmetatable(Section, Elements)
			return Section
		end

		Tab.Section = Tab.AddSection
		Tab.CreateSection = Tab.AddSection

		function Tab:SetDescription(Text)
			Tab.Description = Text or ""

			if TabModule.Tabs[TabModule.SelectedTab] == Tab then
				TabModule:ApplyDescription(false)
			end
		end

		setmetatable(Tab, Elements)
		return Tab
	end

	function TabModule:ApplyDescription(Instant)
		local Window = TabModule.Window
		local Tab = TabModule.Tabs[TabModule.SelectedTab]
		local Text = Tab and Tab.Description or ""
		local Label = Window.TabDescription
		local Offset = 0

		if Text ~= "" then
			local Width = math.max(Window.Root.AbsoluteSize.X - Window.TabWidth - 42, 60)
			local Lines = TextService:GetTextSize(Text, 12, Enum.Font.Gotham, Vector2.new(Width, math.huge)).Y

			Offset = math.min(math.ceil(Lines), 42) + 6
			Label.Size = UDim2.new(1, -Window.TabWidth - 42, 0, Offset - 6)
		end

		local Position = UDim2.fromOffset(Window.TabWidth + 26, 90 + Offset)
		local Size = UDim2.new(1, -Window.TabWidth - 32, 1, -(102 + Offset))

		local Display = Creator.AutoRichText and Label.RichText and Creator.ColorText(Text) or Text

		if Label.Text ~= Display then
			Label.Text = Display
			Label.TextTransparency = Instant and 0 or 1

			if not Instant then
				TweenService:Create(Label, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { TextTransparency = 0 }):Play()
			end
		end

		Label.Visible = Text ~= ""

		if Instant then
			Window.ContainerCanvas.Position = Position
			Window.ContainerCanvas.Size = Size
		else
			TweenService:Create(
				Window.ContainerCanvas,
				TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ Position = Position, Size = Size }
			):Play()
		end
	end

	function TabModule:SelectTab(Tab)
		local Window = TabModule.Window

		TabModule.SelectedTab = Tab

		for _, TabObject in next, TabModule.Tabs do
			TabObject.Selected = false
		end
		TabModule.Tabs[Tab].Selected = true

		Creator.SetText(Window.TabDisplay, TabModule.Tabs[Tab].Name)
		TabModule:ApplyDescription(false)
		Window.MoveHover(false)

		TabModule.Transition = (TabModule.Transition or 0) + 1

		local Token = TabModule.Transition

		task.spawn(function()
			Window.ContainerHolder.Parent = Window.ContainerAnim

			Window.ContainerPosMotor:SetGoal(Spring(-10, { Frequency = 8 }))
			Window.ContainerBackMotor:SetGoal(Spring(1, { Frequency = 11 }))
			task.wait(0.1)

			if Token ~= TabModule.Transition then
				return
			end

			for _, Container in next, TabModule.Containers do
				Container.Visible = false
			end
			TabModule.Containers[Tab].Visible = true

			Window.ContainerPosMotor:SetGoal(Instant(28))
			task.wait()

			if Token ~= TabModule.Transition then
				return
			end

			Window.ContainerPosMotor:SetGoal(Spring(0, { Frequency = 4.5, DampingRatio = 0.8 }))
			Window.ContainerBackMotor:SetGoal(Spring(0, { Frequency = 5 }))
			task.wait(0.4)

			if Token == TabModule.Transition then
				Window.ContainerHolder.Parent = Window.ContainerCanvas
			end
		end)
	end

	return TabModule
end)()

Components.UserProfile = (function()
	local New = Creator.New

	local function ResolveImage(Value)
		if type(Value) == "number" then
			return "rbxassetid://" .. Value
		end

		if type(Value) == "string" and Value ~= "" then
			if tonumber(Value) then
				return "rbxassetid://" .. Value
			end

			return Value
		end

		return nil
	end

	return function(Parent, Config)
		local Profile = {}
		local OnHeader = Config.Position == "Header"
		local AvatarSize = OnHeader and 26 or 34

		Profile.Avatar = New("ImageLabel", {
			Size = UDim2.fromOffset(AvatarSize, AvatarSize),
			BackgroundTransparency = 0.9,
			LayoutOrder = 1,
			Image = ResolveImage(Config.Image) or "",
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
		})

		Profile.Title = New("TextLabel", {
			RichText = true,
			Text = Config.Title or "",
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = OnHeader and UDim2.fromOffset(0, 13) or UDim2.new(1, 0, 0, 13),
			AutomaticSize = OnHeader and Enum.AutomaticSize.X or Enum.AutomaticSize.None,
			BackgroundTransparency = 1,
			LayoutOrder = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Profile.Description = New("TextLabel", {
			RichText = true,
			Text = Config.Description or "",
			TextTransparency = 0.4,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Size = OnHeader and UDim2.fromOffset(0, 12) or UDim2.new(1, 0, 0, 12),
			AutomaticSize = OnHeader and Enum.AutomaticSize.X or Enum.AutomaticSize.None,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Profile.Texts = New("Frame", {
			Size = OnHeader and UDim2.fromOffset(0, 26) or UDim2.new(1, -(AvatarSize + 8), 0, 26),
			AutomaticSize = OnHeader and Enum.AutomaticSize.X or Enum.AutomaticSize.None,
			BackgroundTransparency = 1,
			LayoutOrder = 2,
		}, {
			New("UIListLayout", {
				SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 1),
			}),
			Profile.Title,
			Profile.Description,
		})

		local Layout = New("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			HorizontalAlignment = OnHeader and Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left,
			Padding = UDim.new(0, 8),
		})

		if OnHeader then
			Profile.Frame = New("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -128, 0.5, 0),
				Size = UDim2.fromOffset(0, 30),
				AutomaticSize = Enum.AutomaticSize.X,
				BackgroundTransparency = 1,
				Parent = Parent,
			}, {
				Layout,
				Profile.Avatar,
				Profile.Texts,
			})

			Profile.Divider = New("Frame", {
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -120, 0.5, 0),
				Size = UDim2.fromOffset(1, 20),
				BackgroundTransparency = 0.5,
				Parent = Parent,
				ThemeTag = {
					BackgroundColor3 = "TitleBarLine",
					BackgroundTransparency = "TitleBarLineTransparency",
				},
			})
		else
			Profile.Frame = New("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.new(1, 0, 0, 56),
				BackgroundTransparency = 1,
				Parent = Parent,
			}, {
				New("Frame", {
					Size = UDim2.new(1, 0, 0, 1),
					BackgroundTransparency = 0.5,
					ThemeTag = {
						BackgroundColor3 = "TitleBarLine",
						BackgroundTransparency = "TitleBarLineTransparency",
					},
				}),
				New("Frame", {
					Position = UDim2.fromOffset(4, 1),
					Size = UDim2.new(1, -8, 1, -1),
					BackgroundTransparency = 1,
				}, {
					Layout,
					Profile.Avatar,
					Profile.Texts,
				}),
			})
		end

		if not ResolveImage(Config.Image) then
			task.spawn(function()
				local Success, Url = pcall(function()
					return Players:GetUserThumbnailAsync(
						LocalPlayer.UserId,
						Enum.ThumbnailType.HeadShot,
						Enum.ThumbnailSize.Size100x100
					)
				end)

				if Success and Profile.Avatar and Profile.Avatar.Parent then
					Profile.Avatar.Image = Url
				end
			end)
		end

		function Profile:SetTitle(Value)
			Creator.SetText(Profile.Title, Value or "")
		end

		function Profile:SetDescription(Value)
			Creator.SetText(Profile.Description, Value or "")
		end

		function Profile:SetImage(Value)
			Profile.Avatar.Image = ResolveImage(Value) or Profile.Avatar.Image
		end

		return Profile
	end
end)()

Components.Window = (function()
	local Assets = Components.Assets

	local Spring = Flipper.Spring.New
	local Instant = Flipper.Instant.New
	local New = Creator.New

	return function(Config)

		local Window = {
			Minimized = false,
			Maximized = false,
			Size = Config.Size,
			CurrentPos = 0,
			TabWidth = 0,
			Position = UDim2.fromOffset(
				Camera.ViewportSize.X / 2 - Config.Size.X.Offset / 2,
				Camera.ViewportSize.Y / 2 - Config.Size.Y.Offset / 2
			),
		}

		--// Window State \\--
		local Dragging, DragInput, MousePos, StartPos = false
		local Resizing, ResizePos = false
		local MinimizeNotif = false

		Window.AcrylicPaint = Acrylic.AcrylicPaint()
		Window.TabWidth = Config.TabWidth
		Window.SearchNeedle = ""

		local SearchConfig = Config.Search or {}
		local SearchEnabled = SearchConfig.Enabled == true
		local SearchOnSide = SearchEnabled and SearchConfig.Position == "SideBar"
		local SearchOnContent = SearchEnabled and not SearchOnSide
		local SideOffset = SearchOnSide and 36 or 0
		local ContentSearchWidth = 150

		local ProfileConfig = Config.UserProfile or {}
		local ProfileEnabled = ProfileConfig.Enabled == true
		local ProfileOnSide = ProfileEnabled and ProfileConfig.Position ~= "Header"
		local ProfileOnHeader = ProfileEnabled and not ProfileOnSide
		local ProfileOffset = ProfileOnSide and 60 or 0

		Window.TabHover = New("Frame", {
			Size = UDim2.new(1, 0, 0, 34),
			Position = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 0.89,
			Visible = false,
			ThemeTag = {
				BackgroundColor3 = "Tab",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, 6),
			}),
		})

		local TabIndicator = New("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			Size = UDim2.fromOffset(3, 16),
			Parent = Window.TabHover,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(1, 0),
			}),
		})

		local ResizeStartFrame = New("Frame", {
			Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1,
			Position = UDim2.new(1, -20, 1, -20),
		})

		Window.TabHolder = New("ScrollingFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ScrollBarImageTransparency = 1,
			ScrollBarThickness = 0,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			ScrollingDirection = Enum.ScrollingDirection.Y,
		}, {
			New("UIListLayout", {
				Padding = UDim.new(0, 4),
			}),
		})

		local TabList = New("Frame", {
			Size = UDim2.new(1, 0, 1, -(SideOffset + ProfileOffset)),
			Position = UDim2.fromOffset(0, SideOffset),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		}, {
			Window.TabHover,
			Window.TabHolder,
		})

		local TabFrame = New("Frame", {
			Size = UDim2.new(0, Window.TabWidth, 1, -66),
			Position = UDim2.new(0, 12, 0, 54),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		}, {
			TabList,
		})

		if ProfileOnSide then
			Window.UserProfile = Components.UserProfile(TabFrame, ProfileConfig)
		end

		Window.TabDisplay = New("TextLabel", {
			RichText = true,
			Text = "Tab",
			TextTransparency = 0,
			FontFace = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 28,
			TextXAlignment = "Left",
			TextYAlignment = "Center",
			Size = SearchOnContent and UDim2.new(1, -(Window.TabWidth + 26 + 16 + ContentSearchWidth + 8), 0, 28)
				or UDim2.new(1, -16, 0, 28),
			Position = UDim2.fromOffset(Window.TabWidth + 26, 56),
			TextTruncate = Enum.TextTruncate.AtEnd,
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		Window.TabDescription = New("TextLabel", {
			Text = "",
			Visible = false,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top,
			Size = UDim2.new(1, -Window.TabWidth - 42, 0, 14),
			Position = UDim2.fromOffset(Window.TabWidth + 26, 84),
			BackgroundTransparency = 1,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		Window.ContainerHolder = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
		})

		Window.ContainerAnim = New("CanvasGroup", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
		})

		Window.ContainerCanvas = New("Frame", {
			Size = UDim2.new(1, -Window.TabWidth - 32, 1, -102),
			Position = UDim2.fromOffset(Window.TabWidth + 26, 90),
			BackgroundTransparency = 1,
		}, {
			Window.ContainerAnim,
			Window.ContainerHolder
		})

		Window.Root = New("Frame", {
			BackgroundTransparency = 1,
			Size = Window.Size,
			Position = Window.Position,
			Parent = Config.Parent,
		}, {
			Window.AcrylicPaint.Frame,
			Window.TabDisplay,
			Window.TabDescription,
			Window.ContainerCanvas,
			TabFrame,
			ResizeStartFrame,
		})

		Window.TitleBar = Components.TitleBar({
			Title = Config.Title,
			SubTitle = Config.SubTitle,
			Icons = Config.Icons,
			Parent = Window.Root,
			Window = Window,
		})

		if ProfileOnHeader then
			Window.UserProfile = Components.UserProfile(Window.TitleBar.Frame, ProfileConfig)
		end

		if Library.UseAcrylic then
			Window.AcrylicPaint.AddParent(Window.Root)
		end

		local SizeMotor = Flipper.GroupMotor.New({
			X = Window.Size.X.Offset,
			Y = Window.Size.Y.Offset,
		})

		local PosMotor = Flipper.GroupMotor.New({
			X = Window.Position.X.Offset,
			Y = Window.Position.Y.Offset,
		})

		Window.ContainerBackMotor = Flipper.SingleMotor.New(0)
		Window.ContainerPosMotor = Flipper.SingleMotor.New(94)

		local RevealScale = New("UIScale", {
			Scale = 0.88,
			Parent = Window.Root,
		})
		local RevealMotor = Flipper.SingleMotor.New(RevealScale.Scale)
		local CurrentX, CurrentY = Window.Position.X.Offset, Window.Position.Y.Offset
		local CurrentWidth, CurrentHeight = Window.Size.X.Offset, Window.Size.Y.Offset

		local function Place()
			local Inset = (1 - RevealScale.Scale) / 2

			Window.Root.Position = UDim2.fromOffset(CurrentX + CurrentWidth * Inset, CurrentY + CurrentHeight * Inset)
		end

		SizeMotor:OnStep(function(values)
			CurrentWidth, CurrentHeight = values.X, values.Y
			Window.Root.Size = UDim2.new(0, values.X, 0, values.Y)
			Place()
		end)

		PosMotor:OnStep(function(values)
			CurrentX, CurrentY = values.X, values.Y
			Place()
		end)

		RevealMotor:OnStep(function(Value)
			RevealScale.Scale = Value
			Place()
		end)

		Place()
		RevealMotor:SetGoal(Spring(1, { Frequency = 3.6, DampingRatio = 0.72 }))

		local HoverTween

		function Window.MoveHover(Immediate)
			local Selected = Components.Tab.Tabs[Components.Tab.SelectedTab]

			if not Selected then
				return
			end

			local Goal = UDim2.fromOffset(0, Components.Tab:GetCurrentTabPos())

			if HoverTween then
				HoverTween:Cancel()
			end

			if Immediate or not Window.TabHover.Visible then
				Window.TabHover.Position = Goal
				Window.TabHover.Visible = true
				return
			end

			HoverTween = TweenService:Create(Window.TabHover, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = Goal })
			HoverTween:Play()

			TabIndicator.Size = UDim2.fromOffset(3, 28)
			TweenService:Create(
				TabIndicator,
				TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Size = UDim2.fromOffset(3, 16) }
			):Play()
		end

		Window.ContainerBackMotor:OnStep(function(Value)
			Window.ContainerAnim.GroupTransparency = Value
		end)

		Window.ContainerPosMotor:OnStep(function(Value)
			Window.ContainerAnim.Position = UDim2.fromOffset(0, Value)
		end)

		local MaximizeGap = 5
		local OldSizeX = Window.Size.X.Offset
		local OldSizeY = Window.Size.Y.Offset
		local ResizeTarget
		local ResizeHome

		local function MaximumSize()
			return Vector2.new(
				math.max(470, Camera.ViewportSize.X - MaximizeGap * 2),
				math.max(380, Camera.ViewportSize.Y - MaximizeGap * 2)
			)
		end

		--// Window Resizing \\--
		Window.Maximize = function(Value, NoPos, Instant)
			Value = Value and true or false

			if Value == Window.Maximized then
				return
			end

			Window.Maximized = Value
			Window.TitleBar.MaxButton.Icon.Image = Value and Assets.Restore or Assets.Maximize

			if Value then
				Dragging = false
			end

			local Limit = MaximumSize()
			local SizeX = Value and Limit.X or OldSizeX
			local SizeY = Value and Limit.Y or OldSizeY
			SizeMotor:SetGoal({
				X = Flipper[Instant and "Instant" or "Spring"].New(SizeX, { Frequency = 6 }),
				Y = Flipper[Instant and "Instant" or "Spring"].New(SizeY, { Frequency = 6 }),
			})
			Window.Size = UDim2.fromOffset(SizeX, SizeY)

			if not NoPos then
				PosMotor:SetGoal({
					X = Spring(Value and MaximizeGap or Window.Position.X.Offset, { Frequency = 6 }),
					Y = Spring(Value and MaximizeGap or Window.Position.Y.Offset, { Frequency = 6 }),
				})
			end
		end

		Creator.AddSignal(Window.TitleBar.Frame.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				if Window.Maximized then
					return
				end

				if not Guard.Acquire(Window.TitleBar) then
					return
				end

				Dragging = true
				MousePos = Input.Position
				StartPos = Window.Root.Position

				Input.Changed:Connect(function()
					if Input.UserInputState == Enum.UserInputState.End then
						Dragging = false
						Guard.Release(Window.TitleBar)
					end
				end)
			end
		end)

		Creator.AddSignal(Window.TitleBar.Frame.InputChanged, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseMovement
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				DragInput = Input
			end
		end)

		Creator.AddSignal(ResizeStartFrame.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				if Guard.Acquire(ResizeStartFrame) then
					Resizing = true
					ResizePos = Input.Position
					ResizeTarget = nil
					ResizeHome = Window.Maximized and UDim2.fromOffset(MaximizeGap, MaximizeGap) or Window.Position
				end
			end
		end)

		Creator.AddSignal(UserInputService.InputChanged, function(Input)
			if Input == DragInput and Dragging and not Window.Maximized then
				local Delta = Input.Position - MousePos
				Window.Position = UDim2.fromOffset(StartPos.X.Offset + Delta.X, StartPos.Y.Offset + Delta.Y)
				PosMotor:SetGoal({
					X = Instant(Window.Position.X.Offset),
					Y = Instant(Window.Position.Y.Offset),
				})
			end

			if
				(Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch)
				and Resizing
			then
				local Delta = Input.Position - ResizePos
				local StartSize = Window.Size

				local TargetSize = Vector3.new(StartSize.X.Offset, StartSize.Y.Offset, 0) + Vector3.new(1, 1, 0) * Delta
				local Limit = MaximumSize()
				local TargetSizeClamped =
					Vector2.new(math.clamp(TargetSize.X, 470, Limit.X), math.clamp(TargetSize.Y, 380, Limit.Y))
				local AtLimit = TargetSizeClamped.X >= Limit.X and TargetSizeClamped.Y >= Limit.Y

				ResizeTarget = TargetSizeClamped

				if AtLimit and not Window.Maximized then
					Window.Maximized = true
					Window.TitleBar.MaxButton.Icon.Image = Assets.Restore
					PosMotor:SetGoal({
						X = Spring(MaximizeGap, { Frequency = 6 }),
						Y = Spring(MaximizeGap, { Frequency = 6 }),
					})
				elseif not AtLimit and Window.Maximized then
					Window.Maximized = false
					Window.TitleBar.MaxButton.Icon.Image = Assets.Maximize
					Window.Position = ResizeHome
					PosMotor:SetGoal({
						X = Spring(ResizeHome.X.Offset, { Frequency = 6 }),
						Y = Spring(ResizeHome.Y.Offset, { Frequency = 6 }),
					})
				end

				SizeMotor:SetGoal({
					X = Flipper.Instant.New(TargetSizeClamped.X),
					Y = Flipper.Instant.New(TargetSizeClamped.Y),
				})
			end
		end)

		Creator.AddSignal(UserInputService.InputEnded, function(Input)
			if Resizing then
				Resizing = false
				Guard.Release(ResizeStartFrame)

				if ResizeTarget then
					Window.Size = UDim2.fromOffset(ResizeTarget.X, ResizeTarget.Y)

					if not Window.Maximized then
						OldSizeX = Window.Size.X.Offset
						OldSizeY = Window.Size.Y.Offset
					end
				end
			end
		end)

		Creator.AddSignal(Window.TabHolder.UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			Window.TabHolder.CanvasSize = UDim2.new(0, 0, 0, Window.TabHolder.UIListLayout.AbsoluteContentSize.Y)
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if Guard.IsBusy(Window, "Keyboard") then
				return
			end

			if
				type(Library.MinimizeKeybind) == "table"
				and Library.MinimizeKeybind.Type == "Keybind"
				and not UserInputService:GetFocusedTextBox()
			then
				if Library.MinimizeKeybind:Matches(Input) then
					Window:Minimize()
				end
			elseif Input.KeyCode == Library.MinimizeKey and not UserInputService:GetFocusedTextBox() then
				Window:Minimize()
			end
		end)

		--// Window Minimize \\--
		function Window:Minimize()
			Window.Minimized = not Window.Minimized

			RevealMotor:SetGoal(Instant(1))
			Window.Root.Visible = not Window.Minimized

			if not MinimizeNotif then
				MinimizeNotif = true
				local Key = Library.MinimizeKeybind and Library.MinimizeKeybind.Value or Library.MinimizeKey.Name
				Library:Notify({
					Title = "Interface",
					Content = "Press " .. Key .. " to toggle the interface.",
					Duration = 6
				})
			end
		end

		function Window:Destroy()
			if Library.UseAcrylic then
				Window.AcrylicPaint.Model:Destroy()
			end
			Window.Root:Destroy()
		end

		local SearchToken = 0

		Window.SearchCursor = 0

		local function RunSearch(Needle)
			Window.SearchNeedle = Needle
			Window.SearchCursor = 0

			local Selected = Components.Tab.SelectedTab
			local Total = 0
			local SelectedCount = 0
			local BestIndex, BestWeight = nil, 0

			Window.SearchCounts = {}

			for Index, TabObject in ipairs(Components.Tab.Tabs) do
				local Count, Weight = TabObject:ApplySearch(Needle)

				Total = Total + Count
				Window.SearchCounts[Index] = Count

				if Index == Selected then
					SelectedCount = Count
				end

				if Weight > BestWeight then
					BestIndex, BestWeight = Index, Weight
				end
			end

			Window.SearchTotal = Total

			if Window.Search then
				Window.Search:SetCount(Needle ~= "" and Total or nil)
			end

			if Needle ~= "" and SelectedCount == 0 and BestIndex then
				Components.Tab:SelectTab(BestIndex)

				return true
			end

			return false
		end

		local function Position(Index)
			local Before = 0

			for Order = 1, Index - 1 do
				Before = Before + (Window.SearchCounts[Order] or 0)
			end

			return Before
		end

		local function Cycle(Step)
			local Tabs = Components.Tab.Tabs
			local Total = #Tabs
			local Counts = Window.SearchCounts or {}
			local Selected = Components.Tab.SelectedTab
			local Current = Tabs[Selected]

			if not Current then
				return
			end

			local List = Current:MatchList()
			local Cursor = Window.SearchCursor + Step
			local Target = Current

			if Window.SearchCursor == 0 then
				Cursor = Current:BestMatch() or 1
			elseif Cursor < 1 or Cursor > #List then
				local Next = nil

				for Offset = 1, Total do
					local Index = ((Selected - 1 + Offset * Step) % Total) + 1

					if (Counts[Index] or 0) > 0 then
						Next = Index

						break
					end
				end

				if Next and Next ~= Selected then
					Components.Tab:SelectTab(Next)
					task.wait(0.3)

					Target = Tabs[Next]
					List = Target:MatchList()
					Cursor = Step > 0 and 1 or #List
				else
					Cursor = Step > 0 and 1 or #List
				end
			end

			if #List == 0 then
				return
			end

			Cursor = math.clamp(Cursor, 1, #List)
			Window.SearchCursor = Cursor

			if Window.Search then
				local Index = Components.Tab.SelectedTab

				Window.Search:SetCount(Window.SearchTotal, Position(Index) + Cursor)
			end

			Target:ScrollToMatch(List[Cursor])
		end

		local function ApplySearchAll(Needle)
			SearchToken = SearchToken + 1

			local Token = SearchToken

			if Needle == "" then
				RunSearch(Needle)

				return
			end

			task.delay(0.12, function()
				if Token == SearchToken then
					RunSearch(Needle)
				end
			end)
		end

		if SearchOnSide then
			Window.Search = Components.SearchField(TabFrame, {
				Position = UDim2.fromOffset(1, 1),
				Size = UDim2.new(1, -2, 0, 28),
			})
		elseif SearchOnContent then
			Window.Search = Components.SearchField(Window.Root, {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -16, 0, 56),
				Size = UDim2.fromOffset(ContentSearchWidth, 28),
				ExpandedSize = UDim2.fromOffset(ContentSearchWidth + 50, 28),
			})
		end

		if Window.Search then
			Window.Search.Changed = ApplySearchAll

			Window.Search.Submitted = function(Needle)
				SearchToken = SearchToken + 1

				if Needle == "" then
					RunSearch(Needle)

					return
				end

				local Fresh = Window.SearchNeedle ~= Needle
				local Jumped = false

				if Fresh then
					Jumped = RunSearch(Needle)
				end

				local Backwards = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
					or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

				if Jumped then
					task.wait(0.3)
				end

				Cycle(Backwards and -1 or 1)
				Window.Search.Box:CaptureFocus()
			end

			Creator.AddSignal(Window.Search.Box.InputBegan, function(Input)
				if Input.KeyCode == Enum.KeyCode.Escape then
					if Window.Search.Box.Text ~= "" then
						Window.Search:Clear()
					else
						Window.Search.Box:ReleaseFocus()
					end
				end
			end)

			Creator.AddSignal(UserInputService.InputBegan, function(Input, Processed)
				if Processed or UserInputService:GetFocusedTextBox() then
					return
				end

				local Control = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
					or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)

				if Input.KeyCode == Enum.KeyCode.Slash or (Control and Input.KeyCode == Enum.KeyCode.F) then
					task.defer(function()
						Window.Search.Box:CaptureFocus()
					end)
				end
			end)
		end

		--// Dialogues \\--
		local DialogModule = Components.Dialog:Init(Window)
		function Window:Dialog(Config)
			Config = Config or {}

			local Dialog = DialogModule:Create({
				Title = Config.Title,
				Description = Config.Description or Config.Content,
				Icon = Config.Icons or Config.Icon,
				Tone = Config.Tone,
				Width = Config.Width,
				Build = Config.Build,
				OnClose = Config.OnClose,
				Dismissible = Config.Dismissible,
			})

			local Buttons = Config.Buttons or { { Title = "Okay" } }
			local Emphasis = { primary = true, danger = true, success = true, warning = true }
			local HasPrimary = false
			local Fallback = nil

			for Index, Button in ipairs(Buttons) do
				if Button.Primary or Emphasis[string.lower(tostring(Button.Style))] then
					HasPrimary = true
				end

				if string.lower(tostring(Button.Align or Button.Side or "right")) ~= "left" then
					Fallback = Index
				end
			end

			for Index, Button in ipairs(Buttons) do
				local Options = table.clone(Button)

				if not HasPrimary and Index == Fallback and Options.Style == nil and Options.Primary == nil then
					Options.Primary = true
				end

				Dialog:Button(Button.Title, Button.Callback, Options)
			end

			Dialog:Open()

			return Dialog
		end

		local PopupModule = Components.Popup:Init(Window)
		function Window:Popup(Config)
			Config = Config or {}

			local Popup = PopupModule:Create(Config)

			for _, Button in ipairs(Config.Buttons or {}) do
				Popup:Button(Button.Title, Button.Callback, Button)
			end

			Popup:Open()

			return Popup
		end

		--// Tabs \\--
		local TabModule = Components.Tab:Init(Window)
		function Window:AddTab(TabConfig)
			return TabModule:New(TabConfig.Title, TabConfig.Icons or TabConfig.Icon, Window.TabHolder, TabConfig.Description)
		end

		Window.Tab = Window.AddTab
		Window.CreateTab = Window.AddTab

		Creator.AddSignal(Window.Root:GetPropertyChangedSignal("AbsoluteSize"), function()
			if TabModule.Tabs[TabModule.SelectedTab] then
				TabModule:ApplyDescription(true)
			end
		end)

		function Window:SelectTab(Tab)
			TabModule:SelectTab(TabModule.Tabs[Tab] and Tab or 1)
		end

		Creator.AddSignal(Window.TabHolder:GetPropertyChangedSignal("CanvasPosition"), function()
			Window.MoveHover(true)
		end)

		return Window
	end
end)()

local ElementsTable = {}

function Glide(Object, Time, Goal, Style, Direction)
	local Tween = TweenService:Create(
		Object,
		TweenInfo.new(Time, Style or Enum.EasingStyle.Quint, Direction or Enum.EasingDirection.Out),
		Goal
	)
	Tween:Play()

	return Tween
end

function Corner(Radius)
	return Creator.New("UICorner", {
		CornerRadius = Radius and UDim.new(0, Radius) or UDim.new(1, 0),
	})
end

function Typeface(Weight)
	return Font.new("rbxasset://fonts/families/GothamSSm.json", Weight or Enum.FontWeight.Medium, Enum.FontStyle.Normal)
end

local function Contrast(Color)
	local Brightness = Color.R * 0.299 + Color.G * 0.587 + Color.B * 0.114

	return Brightness > 0.6 and Color3.fromRGB(18, 18, 20) or Color3.new(1, 1, 1)
end

local function TextWidth(Text, Size)
	return TextService:GetTextSize(tostring(Text), Size, Enum.Font.GothamMedium, Vector2.new(math.huge, 100)).X
end

function ResolveVariant(VariantTable, Type, Requested)
	local Wanted = string.lower(tostring(Requested or "Default"))

	for Name, Builder in pairs(VariantTable) do
		if string.lower(Name) == Wanted then
			return Builder, Name
		end
	end

	warn(`Fluent:{Type}: Unknown variant {tostring(Requested)}, using Default`)

	return VariantTable.Default, "Default"
end

function Reserve(Element, Width)
	Element.LabelHolder.Size = UDim2.new(1, -(Width + 24 + Element.IconOffset), 0, 0)
	Element.TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
	Element.DescLabel.Size = UDim2.new(1, 0, 0, 14)
end

local function Compact(Element)
	local Padding = Element.LabelHolder:FindFirstChildOfClass("UIPadding")

	if Padding then
		Padding.PaddingTop = UDim.new(0, 8)
		Padding.PaddingBottom = UDim.new(0, 8)
	end

	Element.DescLabel.Visible = false

	function Element.SetDesc(_, Text)
		Creator.SetText(Element.DescLabel, Text or "")
	end
end

local function Below(Element, Height)
	local Content = Creator.New("Frame", {
		Position = UDim2.fromOffset(0, 8),
		Size = UDim2.new(1, 0, 0, Height),
		BackgroundTransparency = 1,
	})

	Creator.New("Frame", {
		Size = UDim2.new(1, 8, 0, Height + 8),
		BackgroundTransparency = 1,
		LayoutOrder = 10,
		Parent = Element.LabelHolder,
	}, {
		Content,
	})

	return Content
end

local function Holder(Element, Width, Height)
	return Creator.New("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(Width, Height),
		BackgroundTransparency = 1,
		Parent = Element.Frame,
	})
end

local PillWidth, PillHeight = 56, 26
local PillScale = 0.85

function CreatePill(Parent)
	local KnobWidth, KnobHeight = 32, 20
	local Inset = 3
	local OffKnob = Inset
	local OnKnob = PillWidth - KnobWidth - Inset

	local Scale = Creator.New("UIScale", { Scale = 0.4 })
	local Check = Creator.New("ImageLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(12, 12),
		BackgroundTransparency = 1,
		Image = "rbxassetid://83267915504210",
		ImageTransparency = 1,
		ThemeTag = {
			ImageColor3 = "OnText",
		},
	}, {
		Scale,
	})
	local Knob = Creator.New("Frame", {
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, OffKnob, 0.5, 0),
		Size = UDim2.fromOffset(KnobWidth, KnobHeight),
		BorderSizePixel = 0,
		ThemeTag = {
			BackgroundColor3 = "Text",
		},
	}, {
		Corner(),
		Check,
	})
	local Track = Creator.New("Frame", {
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Size = UDim2.fromOffset(PillWidth, PillHeight),
		BackgroundTransparency = 0.86,
		Parent = Parent,
		ThemeTag = {
			BackgroundColor3 = "Text",
		},
	}, {
		Corner(),
		Creator.New("UIScale", { Scale = PillScale }),
		Knob,
	})

	return {
		Frame = Track,
		Render = function(Value)
			Creator.OverrideTag(Track, { BackgroundColor3 = Value and "Accent" or "Text" })
			Glide(Track, 0.22, { BackgroundTransparency = Value and 0.35 or 0.86 })
			Glide(Knob, 0.26, { Position = UDim2.new(0, Value and OnKnob or OffKnob, 0.5, 0) }, Enum.EasingStyle.Back)
			Glide(Check, 0.15, { ImageTransparency = Value and 0 or 1 })
			Glide(Scale, 0.32, { Scale = Value and 1 or 0.4 }, Enum.EasingStyle.Back)
		end,
	}
end

local function CreateSwitch(Parent, Width, Height)
	local Knob = Height - 4

	local Circle = Creator.New("ImageLabel", {
		AnchorPoint = Vector2.new(0, 0.5),
		Size = UDim2.fromOffset(Knob, Knob),
		Position = UDim2.new(0, 2, 0.5, 0),
		Image = "http://www.roblox.com/asset/?id=12266946128",
		ImageTransparency = 0.5,
		ThemeTag = {
			ImageColor3 = "ToggleSlider",
		},
	})
	local Border = Creator.New("UIStroke", {
		Transparency = 0.5,
		ThemeTag = {
			Color = "ToggleSlider",
		},
	})
	local Frame = Creator.New("Frame", {
		Size = UDim2.fromOffset(Width, Height),
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, -10, 0.5, 0),
		Parent = Parent,
		BackgroundTransparency = 1,
		ThemeTag = {
			BackgroundColor3 = "Accent",
		},
	}, {
		Corner(),
		Border,
		Circle,
	})

	return {
		Frame = Frame,
		Render = function(Value)
			Creator.OverrideTag(Border, { Color = Value and "Accent" or "ToggleSlider" })
			Creator.OverrideTag(Circle, { ImageColor3 = Value and "ToggleToggled" or "ToggleSlider" })
			Circle.Position = UDim2.new(0, Value and (Width - Knob - 3) or 2, 0.5, 0)
			Circle.ImageTransparency = Value and 0 or 0.5
			Glide(Frame, 0.25, { BackgroundTransparency = Value and 0 or 1 })
		end,
	}
end

local AddSignal = Creator.AddSignal

ElementsTable.Button = (function()
	local New = Creator.New

	local Element = {}
	Element.__index = Element
	Element.__type = "Button"

	local PillVariants = {
		Primary = { Color = "Text", Ink = true, Base = 0, Hover = 0.12, Press = 0.22 },
		Accent = { Color = "Accent", Ink = true, Base = 0, Hover = 0.1, Press = 0.2 },
		Tonal = { Color = "Hover", Text = "SubText", HoverText = "Text", Base = 0.92, Hover = 0.88, Press = 0.84 },
		Danger = { Color = "DangerBackground", Text = "DangerText", Base = 0, Hover = 0.12, Press = 0.22 },
		Ghost = { Color = "Hover", Text = "SubText", HoverText = "Text", Base = 1, Hover = 0.93, Press = 0.88 },
		Outline = { Color = "Hover", Text = "Text", Base = 1, Hover = 0.94, Press = 0.9, Stroke = true },
	}

	local WideVariants = {
		Wide = "Primary",
		WidePrimary = "Primary",
		WideTonal = "Tonal",
		WideDanger = "Danger",
		WideOutline = "Outline",
		WideAccent = "Accent",
	}

	local IconVariants = {
		Icon = {},
		IconTonal = { Tonal = true },
		IconDanger = { Danger = true },
	}

	local PillHeights = { Sm = 24, Md = 28, Lg = 34 }
	local IconSizes = { Sm = 24, Md = 30, Lg = 36 }

	local function Pill(Config)
		local Spec = PillVariants[Config.Variant] or PillVariants.Tonal
		local Button = {}
		local InkKey = Spec.Text or ("On" .. Spec.Color)

		Button.Title = New("TextLabel", {
			FontFace = Typeface(Enum.FontWeight.SemiBold),
			Text = Config.Text or "",
			TextSize = Config.TextSize or 13,
			TextXAlignment = Enum.TextXAlignment.Center,
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 1, 0),
			ThemeTag = {
				TextColor3 = InkKey,
			},
		})

		Button.Frame = New("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = Config.Size or UDim2.new(0, 0, 0, Config.Height or 30),
			AutomaticSize = (Config.Size == nil) and Enum.AutomaticSize.X or Enum.AutomaticSize.None,
			BackgroundTransparency = Spec.Base,
			Parent = Config.Parent,
			ThemeTag = {
				BackgroundColor3 = Spec.Color,
			},
		}, {
			Corner(),
			New("UIPadding", {
				PaddingLeft = UDim.new(0, Config.Padding or 16),
				PaddingRight = UDim.new(0, Config.Padding or 16),
			}),
			New("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
				Padding = UDim.new(0, 7),
			}),
			Button.Title,
		})

		if Spec.Stroke then
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = 0.35,
				Parent = Button.Frame,
				ThemeTag = {
					Color = "InElementBorder",
				},
			})
		end

		if Config.Icon and IconService.Parse(Config.Icon) ~= nil then
			Button.Icon = New("ImageLabel", {
				Size = UDim2.fromOffset(14, 14),
				BackgroundTransparency = 1,
				LayoutOrder = -1,
				Parent = Button.Frame,
				ThemeTag = {
					ImageColor3 = InkKey,
				},
			})

			if IconService.Apply(Button.Icon, Config.Icon) ~= true then
				Button.Icon:Destroy()
				Button.Icon = nil
			end
		end

		local _, Set = Creator.SpringMotor(Spec.Base, Button.Frame, "BackgroundTransparency", false)

		local function Tint(Key)
			if Spec.HoverText then
				Creator.OverrideTag(Button.Title, { TextColor3 = Key })

				if Button.Icon then
					Creator.OverrideTag(Button.Icon, { ImageColor3 = Key })
				end
			end
		end

		HoverGate.Bind(Button.Frame, function()
			Set(Spec.Hover)
			Tint(Spec.HoverText)
		end, function()
			Set(Spec.Base)
			Tint(Spec.Text)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Down, function()
			Set(Spec.Press)
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Up, function()
			Set(Spec.Hover)
		end)

		function Button:SetText(Value)
			Creator.SetText(Button.Title, Value)
		end

		return Button
	end

	local function IconButton(Config)
		local Size = IconSizes[Config.Size or "Md"] or 30
		local Tonal = Config.Tonal
		local Danger = Config.Danger
		local Base = Tonal and 0.9 or 1
		local Button = {}

		Button.Icon = New("ImageLabel", {
			Image = "rbxassetid://82608890491491",
			Size = UDim2.fromOffset(16, 16),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			ThemeTag = {
				ImageColor3 = Tonal and "Accent" or "SubText",
			},
		})

		Button.Frame = New("TextButton", {
			Text = "",
			AutoButtonColor = false,
			Size = UDim2.fromOffset(Size, Size),
			BackgroundTransparency = Base,
			ThemeTag = {
				BackgroundColor3 = Tonal and "Accent" or "Hover",
			},
		}, {
			Corner(8),
			Button.Icon,
		})

		if Config.Icon then
			IconService.Apply(Button.Icon, Config.Icon)
		end

		if Tonal then
			New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Transparency = 0.82,
				Parent = Button.Frame,
				ThemeTag = {
					Color = "Accent",
				},
			})
		end

		local _, Set = Creator.SpringMotor(Base, Button.Frame, "BackgroundTransparency", false)

		HoverGate.Bind(Button.Frame, function()
			if Danger then
				Creator.OverrideTag(Button.Frame, { BackgroundColor3 = "DangerBackground" })
				Creator.OverrideTag(Button.Icon, { ImageColor3 = "DangerBackground" })
				Set(0.9)
			else
				Set(Tonal and 0.84 or Creator.GetThemeProperty("HoverTransparency"))

				if not Tonal then
					Creator.OverrideTag(Button.Icon, { ImageColor3 = "Text" })
				end
			end
		end, function()
			Set(Base)

			if Danger then
				Creator.OverrideTag(Button.Frame, { BackgroundColor3 = "Hover" })
			end

			if not Tonal then
				Creator.OverrideTag(Button.Icon, { ImageColor3 = "SubText" })
			end
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Down, function()
			Set(Tonal and 0.8 or Creator.GetThemeProperty("PressedTransparency"))
		end)
		Creator.AddSignal(Button.Frame.MouseButton1Up, function()
			Set(Tonal and 0.84 or Creator.GetThemeProperty("HoverTransparency"))
		end)

		return Button
	end

	local function Place(Control, Row)
		Control.AnchorPoint = Vector2.new(1, 0.5)
		Control.Position = UDim2.new(1, -14, 0.5, 0)
		Control.Parent = Row.Frame
	end

	function Element:New(Config)
		assert(Config.Title, "Button - Missing Title")
		Config.Callback = Config.Callback or function() end

		local Library = self.Library
		local Variant = Config.Variant or "Row"
		local Wide = WideVariants[Variant]
		local Pilled = PillVariants[Variant]
		local IconKind = IconVariants[Variant]

		if not (Variant == "Row" or Wide or Pilled or IconKind) then
			warn(`Fluent:Button: New unknown variant {tostring(Variant)}, using Row`)
			Variant = "Row"
		end

		local Row = Components.Element(
			Config.Title,
			Config.Description,
			self.Container,
			Variant == "Row",
			Config.Icons or Config.Icon,
			Config
		)

		Row.Type = "Button"
		Row.Variant = Variant

		local function Fire()
			Library:SafeCallback(Config.Callback)
		end

		if Variant == "Row" then
			New("ImageLabel", {
				Image = "rbxassetid://82608890491491",
				Size = UDim2.fromOffset(16, 16),
				AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -14, 0.5, 0),
				BackgroundTransparency = 1,
				Parent = Row.Frame,
				ThemeTag = {
					ImageColor3 = "SubText",
				},
			})

			Reserve(Row, 24)
			Creator.AddSignal(Row.Frame.MouseButton1Click, Fire)
		elseif Pilled then
			local Height = PillHeights[Config.ButtonSize or "Md"] or 28
			local Text = Config.ButtonText or "Run"
			local Button = Pill({
				Text = Text,
				Variant = Variant,
				Height = Height,
				TextSize = 12,
				Padding = 14,
				Icon = Config.ButtonIcon,
			})

			Place(Button.Frame, Row)
			Reserve(Row, TextWidth(Text, 12) + 28 + (Button.Icon and 21 or 0) + 8)

			Row.Button = Button

			function Row:SetButtonText(Value)
				Button:SetText(Value)
			end

			Creator.AddSignal(Button.Frame.MouseButton1Click, Fire)
		elseif IconKind then
			local Button = IconButton({
				Icon = Config.ButtonIcon,
				Size = Config.IconSize,
				Tonal = IconKind.Tonal,
				Danger = IconKind.Danger,
			})

			Place(Button.Frame, Row)
			Reserve(Row, IconSizes[Config.IconSize or "Md"] + 8)

			Row.Button = Button

			Creator.AddSignal(Button.Frame.MouseButton1Click, Fire)
		else
			Row.LabelHolder.Visible = false
			Row.Frame.AutomaticSize = Enum.AutomaticSize.None
			Row.Frame.Size = UDim2.new(1, 0, 0, 54)

			if Row.Icon then
				Row.Icon.Visible = false
			end

			local Button = Pill({
				Text = Config.ButtonText or Config.Title,
				Variant = Wide,
				Size = UDim2.new(1, -28, 0, 38),
				Icon = Config.ButtonIcon,
				Parent = Row.Frame,
			})

			Button.Frame.AnchorPoint = Vector2.new(0, 0.5)
			Button.Frame.Position = UDim2.new(0, 14, 0.5, 0)

			Row.Button = Button

			function Row:SetButtonText(Value)
				Button:SetText(Value)
			end

			Creator.AddSignal(Button.Frame.MouseButton1Click, Fire)
		end

		function Row:SetCallback(Func)
			Config.Callback = Func
		end

		return Row
	end

	return Element
end)()

ElementsTable.Colorpicker = (function()
	local New = Creator.New

	local Element = {}
	Element.__index = Element
	Element.__type = "Colorpicker"

	local VariantTable = {}

	local ActiveFormat = "HEX"
	local FormatList = { "HEX", "RGB", "HSV" }
	local RecentColors = {}

	local White = Color3.new(1, 1, 1)
	local Black = Color3.new(0, 0, 0)
	local DialogWidth = 460
	local ContentWidth = 416
	local PopupWidth = 256
	local PopupContentWidth = 224
	local KnobSize = 18
	local RingInner = 0.8
	local TwoPi = math.pi * 2

	local Presets = {
		"#ff3b30", "#ff9500", "#ffcc00", "#34c759", "#00c7be", "#32ade6", "#007aff",
		"#5856d6", "#af52de", "#ff2d55", "#a2845e", "#ffffff", "#8e8e93", "#000000",
	}

	local function Font600(Weight)
		return Font.new("rbxasset://fonts/families/GothamSSm.json", Weight or Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
	end

	local function Corner(Radius)
		return New("UICorner", {
			CornerRadius = Radius and UDim.new(0, Radius) or UDim.new(1, 0),
		})
	end

	local function Outline(Transparency)
		return New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = Transparency or 0.5,
			ThemeTag = {
				Color = "DialogButtonBorder",
			},
		})
	end

	local function Glide(Object, Time, Goal, Style)
		TweenService:Create(
			Object,
			TweenInfo.new(Time, Style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			Goal
		):Play()
	end

	local function Box(Parent, Position, Size, Properties, Children)
		Properties = Properties or {}
		Properties.Position = Position
		Properties.Size = Size
		Properties.Parent = Parent

		if Properties.BackgroundTransparency == nil and Properties.BackgroundColor3 == nil and Properties.ThemeTag == nil then
			Properties.BackgroundTransparency = 1
		end

		return New("Frame", Properties, Children)
	end

	local function Hitbox(Parent, Size, ZIndex)
		return Box(Parent, UDim2.fromScale(0.5, 0.5), Size, {
			AnchorPoint = Vector2.new(0.5, 0.5),
			ZIndex = ZIndex or 6,
		})
	end

	local function Checker(Parent, Radius)
		return New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://98211832714760",
			ImageTransparency = 0.45,
			ScaleType = Enum.ScaleType.Tile,
			TileSize = UDim2.fromOffset(32, 32),
			Parent = Parent,
		}, {
			Corner(Radius),
		})
	end

	local function Knob(Parent, Pill)
		local Width = Pill and Pill.X or KnobSize
		local Height = Pill and Pill.Y or KnobSize
		local Scale = New("UIScale", { Scale = 1 })
		local Dot = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(Width, Height),
			ZIndex = 2,
		}, {
			Corner(),
			New("UIStroke", {
				Thickness = Pill and 2 or 3,
				Color = White,
			}),
		})
		local Holder = Box(Parent, UDim2.fromScale(0, 0), UDim2.fromOffset(0, 0), { ZIndex = 5 }, {
			Scale,
			New("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset(0, 1),
				Size = Pill and UDim2.fromOffset(Width + 4, Height + 4) or UDim2.fromOffset(KnobSize + 10, KnobSize + 10),
				BackgroundColor3 = Black,
				BackgroundTransparency = Pill and 0.78 or 0.72,
				ZIndex = 1,
			}, {
				Corner(),
			}),
			Dot,
		})

		return {
			Move = function(Position)
				Holder.Position = Position
			end,
			Paint = function(Color)
				Dot.BackgroundColor3 = Color
			end,
			Press = function(Value)
				Glide(Scale, 0.24, { Scale = Value }, Enum.EasingStyle.Back)
			end,
		}
	end

	local function Spread(Steps, Resolve)
		local Points = {}

		for Index = 0, Steps do
			table.insert(Points, ColorSequenceKeypoint.new(Index / Steps, Resolve(Index / Steps)))
		end

		return ColorSequence.new(Points)
	end

	local HueSequence = nil

	local function Hues()
		HueSequence = HueSequence or Spread(12, function(Alpha)
			return Color3.fromHSV(Alpha % 1, 1, 1)
		end)

		return HueSequence
	end

	local Context = {}
	Context.__index = Context

	function Context:GetColor()
		return Color3.fromHSV(self.State.Hue, self.State.Sat, self.State.Vib)
	end

	function Context:Bind(Renderer)
		table.insert(self.Renderers, Renderer)
	end

	function Context:Render()
		for _, Renderer in ipairs(self.Renderers) do
			Renderer(self.State)
		end
	end

	function Context:Change(Patch)
		for Key, Value in pairs(Patch) do
			self.State[Key] = Value
		end

		self:Render()

		if self.Live then
			self.Live(self.State)
		end
	end

	function Context:SetColor(Color, Transparency)
		local Hue, Sat, Vib = Color3.toHSV(Color)

		if Vib <= 0 then
			Hue, Sat = self.State.Hue, self.State.Sat
		elseif Sat <= 0 then
			Hue = self.State.Hue
		end

		self:Change({
			Hue = Hue,
			Sat = Sat,
			Vib = Vib,
			Transparency = self.HasAlpha and Transparency or self.State.Transparency,
		})
	end

	function Context:Point(Frame, Position)
		local Size = Frame.AbsoluteSize

		return (Position.X - Frame.AbsolutePosition.X) / math.max(Size.X, 1),
			(Position.Y - Frame.AbsolutePosition.Y) / math.max(Size.Y, 1)
	end

	function Context:Track(Parent, Options)
		local Vertical = Options.Vertical == true
		local Thickness = Vertical and Options.Size.X.Offset or Options.Size.Y.Offset
		local Reach = Options.Reach or (Thickness + 18)
		local Bar = Box(Parent, Options.Position, Options.Size)

		if Options.Checker then
			Checker(Bar)
		end

		local Gradient = New("UIGradient", {
			Rotation = Vertical and 90 or 0,
		})

		if Options.Fade then
			Gradient.Transparency = Options.Fade
		end

		Box(Bar, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), { BackgroundColor3 = White }, {
			Corner(),
			Gradient,
		})

		local PillSize = Vertical and Vector2.new(22, 12) or Vector2.new(12, 22)
		local Along = Vertical and PillSize.Y or PillSize.X
		local Lane = Box(
			Bar,
			Vertical and UDim2.fromOffset(0, Along / 2) or UDim2.fromOffset(Along / 2, 0),
			Vertical and UDim2.new(1, 0, 1, -Along) or UDim2.new(1, -Along, 1, 0),
			{ ZIndex = 3 }
		)
		local Handle = Knob(Lane, PillSize)
		local Hit = Hitbox(Bar, Vertical and UDim2.new(0, Reach, 1, 24) or UDim2.new(1, 24, 0, Reach))
		local Start = 0

		Guard.Slider(Hit, {
			Owner = Bar,
			Axis = Vertical and "Y" or "X",
			Pressed = function()
				Handle.Press(1.12)
			end,
			Began = function()
				Start = Options.Get(self.State)
				Handle.Press(1.22)
			end,
			Update = function(Travel)
				local Length = Vertical and Lane.AbsoluteSize.Y or Lane.AbsoluteSize.X

				Options.Set(math.clamp(Start + Travel / math.max(Length, 1), 0, 1))
			end,
			Ended = function()
				Handle.Press(1)
			end,
		})

		self:Bind(function(State)
			local Fraction = math.clamp(Options.Get(State), 0, 1)

			Handle.Move(Vertical and UDim2.fromScale(0.5, Fraction) or UDim2.fromScale(Fraction, 0.5))
			Handle.Paint(Options.Knob(State))
			Gradient.Color = typeof(Options.Colors) == "function" and Options.Colors(State) or Options.Colors
		end)

		return Bar
	end

	function Context:HueTrack(Parent, Position, Size, Vertical, Reach)
		return self:Track(Parent, {
			Position = Position,
			Size = Size,
			Vertical = Vertical,
			Reach = Reach,
			Colors = Hues(),
			Get = function(State)
				return State.Hue
			end,
			Set = function(Value)
				self:Change({ Hue = Value })
			end,
			Knob = function(State)
				return Color3.fromHSV(State.Hue, 1, 1)
			end,
		})
	end

	function Context:AlphaTrack(Parent, Position, Size, Reach)
		return self:Track(Parent, {
			Position = Position,
			Size = Size,
			Reach = Reach,
			Checker = true,
			Fade = NumberSequence.new(1, 0),
			Colors = function()
				local Color = self:GetColor()

				return ColorSequence.new(Color, Color)
			end,
			Get = function(State)
				return 1 - State.Transparency
			end,
			Set = function(Value)
				self:Change({ Transparency = 1 - Value })
			end,
			Knob = function(State)
				return Color3.fromHSV(State.Hue, 1, 1)
			end,
		})
	end

	function Context:ValueTrack(Parent, Position, Size)
		return self:Track(Parent, {
			Position = Position,
			Size = Size,
			Vertical = true,
			Colors = function(State)
				return ColorSequence.new(Color3.fromHSV(State.Hue, State.Sat, 1), Black)
			end,
			Get = function(State)
				return 1 - State.Vib
			end,
			Set = function(Value)
				self:Change({ Vib = 1 - Value })
			end,
			Knob = function()
				return self:GetColor()
			end,
		})
	end

	function Context:Pad(Surface, Size, Handle, Options)
		local Hit = Hitbox(Surface, Size, Options.ZIndex)

		Guard.Drag(Hit, {
			Owner = Surface,
			Filter = Options.Filter,
			Began = function(Position)
				Handle.Press(1.25)

				if Options.Began then
					Options.Began(self:Point(Surface, Position))
				end
			end,
			Update = function(Position)
				Options.Update(self:Point(Surface, Position))
			end,
			Ended = function()
				Handle.Press(1)
			end,
		})
	end

	function Context:Map(Parent, Position, Size, Padding)
		local Surface = Box(Parent, Position, Size, { BackgroundColor3 = White }, {
			Corner(10),
		})

		New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://71301107511411",
			Parent = Surface,
		}, {
			Corner(10),
		})

		local Handle = Knob(Surface)

		self:Pad(Surface, UDim2.new(1, Padding, 1, Padding), Handle, {
			ZIndex = 7,
			Update = function(X, Y)
				self:Change({ Sat = math.clamp(X, 0, 1), Vib = 1 - math.clamp(Y, 0, 1) })
			end,
		})

		self:Bind(function(State)
			Surface.BackgroundColor3 = Color3.fromHSV(State.Hue, 1, 1)
			Handle.Move(UDim2.fromScale(State.Sat, 1 - State.Vib))
			Handle.Paint(self:GetColor())
		end)

		return Surface
	end

	local function Radial(X, Y)
		local OffsetX, OffsetY = X - 0.5, Y - 0.5

		return math.sqrt(OffsetX * OffsetX + OffsetY * OffsetY) * 2, (math.atan2(-OffsetY, OffsetX) / TwoPi) % 1
	end

	function Context:Disc(Parent, Position, Diameter)
		local Surface = Box(Parent, Position, UDim2.fromOffset(Diameter, Diameter))

		New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://108489210679309",
			Parent = Surface,
		})

		local Shade = Box(
			Surface,
			UDim2.fromScale(0.5, 0.5),
			UDim2.new(1, 1, 1, 1),
			{ AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Black, ZIndex = 2 },
			{ Corner() }
		)
		local Handle = Knob(Surface)

		self:Pad(Surface, UDim2.new(1, 18, 1, 18), Handle, {
			Filter = function(Input)
				return Radial(self:Point(Surface, Input.Position)) <= 1.15
			end,
			Update = function(X, Y)
				local Distance, Turn = Radial(X, Y)

				self:Change({ Hue = Turn, Sat = math.min(Distance, 1) })
			end,
		})

		self:Bind(function(State)
			local Angle = State.Hue * TwoPi
			local Reach = State.Sat * 0.5

			Shade.BackgroundTransparency = 0.2 + 0.8 * State.Vib
			Handle.Move(UDim2.fromScale(0.5 + math.cos(Angle) * Reach, 0.5 - math.sin(Angle) * Reach))
			Handle.Paint(self:GetColor())
		end)
	end

	function Context:Ring(Parent, Position, Diameter)
		local Surface = Box(Parent, Position, UDim2.fromOffset(Diameter, Diameter))

		New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://76949902669585",
			Parent = Surface,
		})

		local Handle = Knob(Surface)
		local StartTurn, StartHue = 0, 0

		self:Pad(Surface, UDim2.new(1, 20, 1, 20), Handle, {
			Filter = function(Input)
				local Distance = Radial(self:Point(Surface, Input.Position))

				return Distance >= 0.76 and Distance <= 1.2
			end,
			Began = function(X, Y)
				local _, Turn = Radial(X, Y)

				StartTurn, StartHue = Turn, self.State.Hue
			end,
			Update = function(X, Y)
				local _, Turn = Radial(X, Y)

				self:Change({ Hue = (StartHue + Turn - StartTurn) % 1 })
			end,
		})

		self:Bind(function(State)
			local Angle = State.Hue * TwoPi
			local Reach = (1 + RingInner) / 4

			Handle.Move(UDim2.fromScale(0.5 + math.cos(Angle) * Reach, 0.5 - math.sin(Angle) * Reach))
			Handle.Paint(Color3.fromHSV(State.Hue, 1, 1))
		end)

		local Side = math.floor(Diameter * 0.53)
		local Inset = math.floor((Diameter - Side) / 2)

		self:Map(Parent, Position + UDim2.fromOffset(Inset, Inset), UDim2.fromOffset(Side, Side), 0).ZIndex = 2
	end

	function Context:Spectrum(Parent, Position, Size)
		local Surface = Box(Parent, Position, Size, { BackgroundColor3 = White }, {
			Corner(10),
		})

		New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://85242894478346",
			Parent = Surface,
		}, {
			Corner(10),
		})

		local Handle = Knob(Surface)

		self:Pad(Surface, UDim2.new(1, 14, 1, 14), Handle, {
			Update = function(X, Y)
				self:Change({ Hue = math.clamp(X, 0, 1), Sat = 1 - math.clamp(Y, 0, 1) })
			end,
		})

		self:Bind(function(State)
			Handle.Move(UDim2.fromScale(State.Hue, 1 - State.Sat))
			Handle.Paint(Color3.fromHSV(State.Hue, State.Sat, 1))
		end)
	end

	function Context:Channels(Parent)
		local function Hsv(Key, Label, Colors)
			return {
				Label = Label,
				Colors = Colors,
				Get = function(State)
					return State[Key]
				end,
				Set = function(Value)
					self:Change({ [Key] = Value })
				end,
			}
		end

		local function Rgb(Label, Compose)
			return {
				Label = Label,
				Colors = function()
					local Color = self:GetColor()

					return ColorSequence.new(Compose(Color, 0), Compose(Color, 1))
				end,
				Get = function()
					return self:GetColor()[Label]
				end,
				Set = function(Value)
					self:SetColor(Compose(self:GetColor(), Value))
				end,
			}
		end

		local List = {
			Hsv("Hue", "H", Hues()),
			Hsv("Sat", "S", function(State)
				return ColorSequence.new(Color3.fromHSV(State.Hue, 0, State.Vib), Color3.fromHSV(State.Hue, 1, State.Vib))
			end),
			Hsv("Vib", "V", function(State)
				return ColorSequence.new(Black, Color3.fromHSV(State.Hue, State.Sat, 1))
			end),
			Rgb("R", function(Color, Value)
				return Color3.new(Value, Color.G, Color.B)
			end),
			Rgb("G", function(Color, Value)
				return Color3.new(Color.R, Value, Color.B)
			end),
			Rgb("B", function(Color, Value)
				return Color3.new(Color.R, Color.G, Value)
			end),
		}

		for Index, Channel in ipairs(List) do
			local Top = (Index - 1) * 34 + 7

			New("TextLabel", {
				Text = Channel.Label,
				FontFace = Font600(),
				TextSize = 12,
				Size = UDim2.fromOffset(14, 12),
				Position = UDim2.fromOffset(0, Top),
				Parent = Parent,
				ThemeTag = {
					TextColor3 = "SubText",
				},
			})

			self:Track(Parent, {
				Position = UDim2.fromOffset(26, Top),
				Size = UDim2.fromOffset(198, 12),
				Reach = 30,
				Colors = Channel.Colors,
				Get = Channel.Get,
				Set = Channel.Set,
				Knob = function(State)
					if Channel.Label == "H" then
						return Color3.fromHSV(State.Hue, 1, 1)
					end

					return self:GetColor()
				end,
			})
		end
	end

	function Context:Swatches(Parent)
		local Columns = { 0, 25, 45, 120, 175, 210, 255, 320 }
		local Shades = { { 0.25, 1 }, { 0.48, 1 }, { 0.72, 1 }, { 0.9, 0.9 }, { 0.9, 0.68 }, { 0.85, 0.46 } }
		local Cells = {}

		local function Add(Column, Row, Color)
			local Ring = New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Color = White,
				Thickness = 2,
				Transparency = 1,
			})
			local Scale = New("UIScale", { Scale = 1 })
			local Cell = New("TextButton", {
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromOffset((Column - 1) * 28 + 12, (Row - 1) * 28 + 12),
				Size = UDim2.fromOffset(23, 23),
				BackgroundColor3 = Color,
				Parent = Parent,
			}, {
				Corner(7),
				Ring,
				Scale,
			})

			Cell.MouseButton1Click:Connect(function()
				self:SetColor(Color)
			end)

			table.insert(Cells, { Hex = Color:ToHex(), Ring = Ring, Scale = Scale })
		end

		for Column, Degrees in ipairs(Columns) do
			for Row, Shade in ipairs(Shades) do
				Add(Column, Row, Color3.fromHSV(Degrees / 360, Shade[1], Shade[2]))
			end

			local Gray = 1 - (Column - 1) / (#Columns - 1)

			Add(Column, #Shades + 1, Color3.new(Gray, Gray, Gray))
		end

		self:Bind(function()
			local Hex = self:GetColor():ToHex()

			for _, Cell in ipairs(Cells) do
				local Selected = Cell.Hex == Hex

				Cell.Ring.Transparency = Selected and 0 or 1
				Glide(Cell.Scale, 0.2, { Scale = Selected and 1.12 or 1 }, Enum.EasingStyle.Back)
			end
		end)
	end

	function Context:Preview(Parent, Position, Size, Radius)
		local Frame = Box(Parent, Position, Size)

		Checker(Frame, Radius)

		local Gradient = New("UIGradient")

		Box(Frame, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), { BackgroundColor3 = White }, {
			Corner(Radius),
			Outline(0.4),
			Gradient,
		})

		local Revert = New("TextButton", {
			Size = UDim2.fromScale(0.5, 1),
			BackgroundTransparency = 1,
			ZIndex = 3,
			Parent = Frame,
		})

		Revert.MouseButton1Click:Connect(function()
			self:Change(table.clone(self.Original))
		end)

		self:Bind(function(State)
			local Old = Color3.fromHSV(self.Original.Hue, self.Original.Sat, self.Original.Vib)
			local Current = self:GetColor()

			Gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Old),
				ColorSequenceKeypoint.new(0.499, Old),
				ColorSequenceKeypoint.new(0.501, Current),
				ColorSequenceKeypoint.new(1, Current),
			})
			Gradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, self.Original.Transparency),
				NumberSequenceKeypoint.new(0.499, self.Original.Transparency),
				NumberSequenceKeypoint.new(0.501, State.Transparency),
				NumberSequenceKeypoint.new(1, State.Transparency),
			})
		end)
	end

	function Context:Describe(Index)
		local State = self.State
		local Color = self:GetColor()

		if Index == 4 then
			return "A", math.floor((1 - State.Transparency) * 100 + 0.5) .. "%"
		elseif ActiveFormat == "HEX" then
			return "HEX", "#" .. string.upper(Color:ToHex())
		elseif ActiveFormat == "RGB" then
			local Channel = ({ "R", "G", "B" })[Index]

			return Channel, tostring(math.floor(Color[Channel] * 255 + 0.5))
		end

		local Values = { State.Hue * 360, State.Sat * 100, State.Vib * 100 }

		return ({ "H", "S", "V" })[Index], tostring(math.floor(Values[Index] + 0.5))
	end

	function Context:Commit(Index, Text)
		Text = string.gsub(Text, "[%s%%]", "")

		if Index ~= 4 and ActiveFormat == "HEX" then
			local Digits = string.gsub(Text, "#", "")

			if (#Digits == 6 or #Digits == 3) and not string.find(Digits, "%X") then
				self:SetColor(Color3.fromHex(Digits))
				return
			end

			self:Render()
			return
		end

		local Number = tonumber(Text)

		if not Number or Number ~= Number then
			self:Render()
		elseif Index == 4 then
			self:Change({ Transparency = 1 - math.clamp(Number, 0, 100) / 100 })
		elseif ActiveFormat == "RGB" then
			local Color = self:GetColor()
			local Values = { Color.R * 255, Color.G * 255, Color.B * 255 }

			Values[Index] = math.clamp(Number, 0, 255)
			self:SetColor(Color3.new(Values[1] / 255, Values[2] / 255, Values[3] / 255))
		else
			local Key = ({ "Hue", "Sat", "Vib" })[Index]
			local Limit = Index == 1 and 360 or 100

			self:Change({ [Key] = math.clamp(Number, 0, Limit) / Limit })
		end
	end

	function Context:Fields(Parent, Position, Width)
		local Holder = Box(Parent, Position, UDim2.fromOffset(Width, 44))
		local Slots = {}

		for Index = 1, 4 do
			local Stroke = Outline(0.55)
			local Input = New("TextBox", {
				Size = UDim2.new(1, 0, 0, 28),
				FontFace = Font600(Enum.FontWeight.Medium),
				TextSize = 12,
				TextXAlignment = Enum.TextXAlignment.Center,
				ClipsDescendants = true,
				ThemeTag = {
					BackgroundColor3 = "DialogInput",
					TextColor3 = "Text",
				},
			}, {
				Corner(8),
				Stroke,
			})
			local Caption = New("TextLabel", {
				Position = UDim2.fromOffset(0, 31),
				Size = UDim2.new(1, 0, 0, 12),
				FontFace = Font600(Enum.FontWeight.Medium),
				TextSize = 10,
				ThemeTag = {
					TextColor3 = "SubText",
				},
			})
			local Frame = Box(Holder, UDim2.fromOffset(0, 0), UDim2.fromOffset(0, 44), nil, { Input, Caption })

			Input.Focused:Connect(function()
				Creator.OverrideTag(Stroke, { Color = "Accent" })
				Stroke.Transparency = 0
			end)
			Input.FocusLost:Connect(function()
				Creator.OverrideTag(Stroke, { Color = "DialogButtonBorder" })
				Stroke.Transparency = 0.55

				local _, Shown = self:Describe(Index)

				if Input.Text ~= Shown then
					self:Commit(Index, Input.Text)
				end
			end)

			Slots[Index] = { Frame = Frame, Input = Input, Caption = Caption }
		end

		self:Bind(function()
			local Hex = ActiveFormat == "HEX"
			local Units = self.HasAlpha and 4 or 3
			local Gap = 6
			local Unit = (Width - Gap * (Units - 1)) / Units
			local Left = 0

			for Index, Slot in ipairs(Slots) do
				local Visible = Index == 4 and self.HasAlpha or Index == 1 or (Index < 4 and not Hex)

				Slot.Frame.Visible = Visible

				if Visible then
					local Span = (Hex and Index == 1) and (Unit * 3 + Gap * 2) or Unit
					local Label, Value = self:Describe(Index)

					Slot.Frame.Position = UDim2.fromOffset(math.floor(Left), 0)
					Slot.Frame.Size = UDim2.fromOffset(math.floor(Span), 44)
					Slot.Caption.Text = Label

					if not Slot.Input:IsFocused() then
						Slot.Input.Text = Value
					end

					Left = Left + Span + Gap
				end
			end
		end)
	end

	local function Chip(Parent, Position, Size, Text)
		return New("TextButton", {
			Position = Position,
			Size = Size,
			Text = Text,
			FontFace = Font600(),
			TextSize = 11,
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = Parent,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})
	end

	local function Segmented(Parent, Position, Width, Minimum, Names, Selected, Callback)
		local Cell = math.max(math.floor((Width - 6) / #Names), Minimum)
		local Bar = New("ScrollingFrame", {
			Position = Position,
			Size = UDim2.fromOffset(Width, 30),
			CanvasSize = UDim2.fromOffset(Cell * #Names + 6, 0),
			ScrollingDirection = Enum.ScrollingDirection.X,
			ScrollBarThickness = 0,
			BorderSizePixel = 0,
			BackgroundTransparency = 0.35,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "DialogInput",
			},
		}, {
			Corner(10),
		})
		local Indicator = Box(Bar, UDim2.fromOffset(3, 3), UDim2.fromOffset(Cell, 24), {
			BackgroundTransparency = 0.7,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(8),
			New("UIStroke", {
				Transparency = 0.4,
				ThemeTag = {
					Color = "Accent",
				},
			}),
		})
		local Labels = {}

		local function Select(Name, Instant)
			local Index = table.find(Names, Name) or 1
			local Goal = UDim2.fromOffset(3 + (Index - 1) * Cell, 3)

			if Instant then
				Indicator.Position = Goal
			else
				Glide(Indicator, 0.34, { Position = Goal }, Enum.EasingStyle.Back)
			end

			for Position, Label in ipairs(Labels) do
				Creator.OverrideTag(Label, { TextColor3 = Position == Index and "Text" or "SubText" })
			end
		end

		for Index, Name in ipairs(Names) do
			local Label = Chip(Bar, UDim2.fromOffset(3 + (Index - 1) * Cell, 3), UDim2.fromOffset(Cell, 24), Name)

			Label.MouseButton1Click:Connect(function()
				Select(Name)
				Callback(Name)
			end)

			Labels[Index] = Label
		end

		Select(Selected, true)
	end

	function Context:Recent(Parent, Position, Width, Count, Size)
		local Gap = (Width - Count * Size) / (Count - 1)
		local Shown = self.Preset and math.min(Count, #self.Preset) or Count

		for Index = 1, Shown do
			local Entry = self.Preset and self.Preset[Index]
				or RecentColors[Index]
				or { Color = Color3.fromHex(Presets[(Index - #RecentColors - 1) % #Presets + 1]), Transparency = 0 }
			local Swatch = New("TextButton", {
				Position = Position + UDim2.fromOffset(math.floor((Index - 1) * (Size + Gap) + 0.5), 0),
				Size = UDim2.fromOffset(Size, Size),
				BackgroundColor3 = Entry.Color,
				Parent = Parent,
			}, {
				Corner(),
				Outline(0.35),
			})

			Swatch.MouseButton1Click:Connect(function()
				self:SetColor(Entry.Color, Entry.Transparency)
			end)
		end
	end

	local Layouts = {}

	function Layouts.Split(Self, Body, Style)
		local Height = Style.Height or 196
		local Total = math.max(Height + (Self.HasAlpha and 26 or 0), 172)
		local Area = Box(Body, UDim2.fromOffset(0, 0), UDim2.fromOffset(224, Height))
		local Side = Box(Body, UDim2.fromOffset(244, 0), UDim2.fromOffset(172, Total))
		local Preview = Total - (Style.NoPreset and 90 or 116)

		Style.Build(Self, Area)

		if Self.HasAlpha then
			Self:AlphaTrack(Body, UDim2.fromOffset(0, Height + 14), UDim2.fromOffset(224, 12))
		end

		Self:Preview(Side, UDim2.fromOffset(0, 0), UDim2.fromOffset(172, Preview), 12)
		Segmented(Side, UDim2.fromOffset(0, Preview + 8), 172, 40, FormatList, ActiveFormat, function(Name)
			ActiveFormat = Name
			Self:Render()
		end)
		Self:Fields(Side, UDim2.fromOffset(0, Preview + 44), 172)
		if not Style.NoPreset then
			Self:Recent(Side, UDim2.fromOffset(0, Total - 18), 172, 8, 18)
		end

		return Total
	end

	function Layouts.Stack(Self, Body, Style)
		local Height = Style.Height or 150
		local Area = Box(Body, UDim2.fromOffset(0, 0), UDim2.fromOffset(ContentWidth, Height))
		local Top = Height + 12

		Style.Build(Self, Area)
		Self:Preview(Body, UDim2.fromOffset(0, Top), UDim2.fromOffset(44, 44), 22)

		if Self.HasAlpha then
			Self:HueTrack(Body, UDim2.fromOffset(62, Top + 6), UDim2.fromOffset(354, 12), false, 22)
			Self:AlphaTrack(Body, UDim2.fromOffset(62, Top + 28), UDim2.fromOffset(354, 12), 22)
		else
			Self:HueTrack(Body, UDim2.fromOffset(62, Top + 16), UDim2.fromOffset(354, 12), false, 30)
		end

		Self:Fields(Body, UDim2.fromOffset(0, Top + 58), 344)

		local Cycle = Chip(Body, UDim2.fromOffset(354, Top + 58), UDim2.fromOffset(62, 28), ActiveFormat .. "  ›")

		Cycle.BackgroundTransparency = 0.35
		Creator.OverrideTag(Cycle, { TextColor3 = "Text", BackgroundColor3 = "DialogInput" })
		Corner(8).Parent = Cycle
		Outline(0.55).Parent = Cycle

		Cycle.MouseButton1Click:Connect(function()
			local Index = table.find(FormatList, ActiveFormat) or 1

			ActiveFormat = FormatList[Index % #FormatList + 1]
			Cycle.Text = ActiveFormat .. "  ›"
			Self:Render()
		end)

		if not Style.NoPreset then
			Self:Recent(Body, UDim2.fromOffset(0, Top + 114), ContentWidth, 14, 20)
		end

		return Top + (Style.NoPreset and 114 or 134)
	end

	function Layouts.Popup(Self, Body, Style)
		local Stacked = Style.Layout == "Stack"
		local Height = Style.Height or (Stacked and 120 or 196)
		local Area = Box(Body, UDim2.fromOffset(0, 0), UDim2.fromOffset(PopupContentWidth, Height))
		local Top = Height + 10

		Style.Build(Self, Area)

		if Stacked then
			Self:HueTrack(Body, UDim2.fromOffset(0, Top), UDim2.fromOffset(PopupContentWidth, 12), false, Self.HasAlpha and 22 or 30)

			Top = Top + 28
		end

		if Self.HasAlpha then
			Self:AlphaTrack(Body, UDim2.fromOffset(0, Top), UDim2.fromOffset(PopupContentWidth, 12), 22)

			Top = Top + 28
		end

		Self:Preview(Body, UDim2.fromOffset(0, Top), UDim2.fromOffset(30, 30), 15)
		Segmented(Body, UDim2.fromOffset(38, Top), PopupContentWidth - 38, 40, FormatList, ActiveFormat, function(Name)
			ActiveFormat = Name
			Self:Render()
		end)

		Top = Top + 40

		Self:Fields(Body, UDim2.fromOffset(0, Top), PopupContentWidth)

		return Top + 44
	end

	local function FindStyle(Name)
		local Requested = string.lower(tostring(Name))

		for Candidate in pairs(VariantTable) do
			if string.lower(Candidate) == Requested then
				return Candidate
			end
		end

		return nil
	end

	VariantTable.Map = {
		Build = function(Self, Area)
			Self:Map(Area, UDim2.fromOffset(0, 0), UDim2.fromOffset(196, 196), 16)
			Self:HueTrack(Area, UDim2.fromOffset(210, 0), UDim2.fromOffset(14, 196), true)
		end,
	}

	VariantTable.Chromium = {
		Layout = "Stack",
		Build = function(Self, Area)
			Self:Map(Area, UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1), 12)
		end,
	}

	VariantTable.Disc = {
		Build = function(Self, Area)
			Self:Disc(Area, UDim2.fromOffset(0, 0), 196)
			Self:ValueTrack(Area, UDim2.fromOffset(210, 0), UDim2.fromOffset(14, 196))
		end,
	}

	VariantTable.Ring = {
		Build = function(Self, Area)
			Self:Ring(Area, UDim2.fromOffset(14, 0), 196)
		end,
	}

	VariantTable.Spectrum = {
		Build = function(Self, Area)
			Self:Spectrum(Area, UDim2.fromOffset(0, 0), UDim2.fromOffset(196, 196))
			Self:ValueTrack(Area, UDim2.fromOffset(210, 0), UDim2.fromOffset(14, 196))
		end,
	}

	VariantTable.Sliders = {
		Height = 202,
		Build = function(Self, Area)
			Self:Channels(Area)
		end,
	}

	VariantTable.Swatches = {
		NoPreset = true,
		Build = function(Self, Area)
			Self:Swatches(Area)
		end,
	}

	local function Remember(Color, Transparency)
		local Hex = Color:ToHex()

		for Index = #RecentColors, 1, -1 do
			if RecentColors[Index].Color:ToHex() == Hex then
				table.remove(RecentColors, Index)
			end
		end

		table.insert(RecentColors, 1, { Color = Color, Transparency = Transparency })
		RecentColors[15] = nil
	end

	local function ResolvePreset(Source)
		if type(Source) ~= "table" then
			return nil
		end

		local List = {}

		for _, Value in ipairs(Source) do
			local Color = Value

			if type(Value) == "string" then
				local Success, Result = pcall(Color3.fromHex, Value)

				Color = Success and Result or nil
			end

			if typeof(Color) == "Color3" then
				table.insert(List, { Color = Color, Transparency = 0 })
			end
		end

		return #List > 0 and List or nil
	end

	local function OpenDialog(Picker, Config)
		local HasAlpha = Config.Transparency and true or false
		local State = {
			Hue = Picker.Hue,
			Sat = Picker.Sat,
			Vib = Picker.Vib,
			Transparency = HasAlpha and Picker.Transparency or 0,
		}
		local Name = FindStyle(Picker.Style) or "Map"
		local Style = VariantTable[Name]
		local Self = setmetatable({
			State = State,
			Original = table.clone(State),
			HasAlpha = HasAlpha,
			Renderers = {},
			Preset = ResolvePreset(Config.Preset or Config.Presets),
		}, Context)
		local Height = 0

		local Dialog = Components.Dialog:Create({
			Title = Picker.Title,
			Width = DialogWidth,
			Fit = true,
			Build = function(Holder)
				local Content = Box(Holder, UDim2.fromOffset(0, 0), UDim2.fromOffset(ContentWidth, 0))
				local Body = Box(Content, UDim2.fromOffset(0, 4), UDim2.fromOffset(ContentWidth, 0))
				local Build = Layouts[Style.Layout] or Layouts.Split
				local Result = Build(Self, Body, Style)

				Height = Result + 14
				Body.Size = UDim2.fromOffset(ContentWidth, Result)
				Content.Size = UDim2.fromOffset(ContentWidth, Height)
				Self:Render()
			end,
		})

		Dialog:Fit(DialogWidth, 130 + Height)
		Dialog:Button("Cancel", nil, { Style = "Ghost", Align = "left" })
		Dialog:Button("Apply color", function()
			Remember(Color3.fromHSV(State.Hue, State.Sat, State.Vib), State.Transparency)
			Picker:SetValue({ State.Hue, State.Sat, State.Vib }, State.Transparency)
		end, { Style = "Primary" })
		Dialog:Open()

		return Dialog
	end

	local function OpenPopup(Picker, Config, Target)
		local HasAlpha = Config.Transparency and true or false
		local State = {
			Hue = Picker.Hue,
			Sat = Picker.Sat,
			Vib = Picker.Vib,
			Transparency = HasAlpha and Picker.Transparency or 0,
		}
		local Name = FindStyle(Picker.Style) or "Map"
		local Style = VariantTable[Name]
		local Self = setmetatable({
			State = State,
			Original = table.clone(State),
			HasAlpha = HasAlpha,
			Renderers = {},
		}, Context)

		Self.Live = function(Current)
			Picker:SetValue({ Current.Hue, Current.Sat, Current.Vib }, Current.Transparency)
		end

		local Popup = Library.Window:Popup({
			Width = PopupWidth,
			Target = Target,
			Compact = true,
			OnClose = function()
				Remember(Color3.fromHSV(State.Hue, State.Sat, State.Vib), State.Transparency)
			end,
			Build = function(Holder)
				local Content = Box(Holder, UDim2.fromOffset(0, 0), UDim2.fromOffset(PopupContentWidth, 0))
				local Result = Layouts.Popup(Self, Content, Style)

				Content.Size = UDim2.fromOffset(PopupContentWidth, Result)
				Self:Render()
			end,
		})

		Picker.Popup = Popup

		return Popup
	end

	function Element:New(Idx, Config)
		local Library = self.Library
		assert(Config.Title, "Colorpicker - Missing Title")
		assert(Config.Default, "AddColorPicker: Missing default value.")

		local Colorpicker = {
			Value = Config.Default,
			Transparency = Config.Transparency or 0,
			Type = "Colorpicker",
			Title = type(Config.Title) == "string" and Config.Title or "Colorpicker",
			Style = Config.Variant or Config.Style,
			UsePopup = Config.UsePopup == true,
			Callback = Config.Callback or function(Color) end,
		}

		function Colorpicker:SetHSVFromRGB(Color)
			local H, S, V = Color3.toHSV(Color)
			Colorpicker.Hue = H
			Colorpicker.Sat = S
			Colorpicker.Vib = V
		end

		Colorpicker:SetHSVFromRGB(Colorpicker.Value)

		local ColorpickerFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config.Icons or Config.Icon, Config)

		Colorpicker.SetTitle = ColorpickerFrame.SetTitle
		Colorpicker.SetDesc = ColorpickerFrame.SetDesc

		local SwatchMode = string.lower(tostring(Config.Swatch or Config.SwatchStyle or "Square"))
		local IsPill = SwatchMode == "pill"
		local SwatchRadius = IsPill and UDim.new(1, 0) or UDim.new(0, 5)

		local DefaultLabelSize = ColorpickerFrame.LabelHolder.Size
		local DefaultDescSize = ColorpickerFrame.DescLabel.Size
		local DefaultTruncate = ColorpickerFrame.TitleLabel.TextTruncate
		local SwatchCorners = {}

		local function SwatchCorner()
			local Corner = New("UICorner", {
				CornerRadius = SwatchRadius,
			})

			table.insert(SwatchCorners, Corner)

			return Corner
		end

		if IsPill then
			Reserve(ColorpickerFrame, 66)
		end

		local DisplayFrameColor = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundColor3 = Colorpicker.Value,
			Parent = ColorpickerFrame.Frame,
		}, {
			SwatchCorner(),
		})

		local Checker = New("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = "rbxassetid://98211832714760",
			ImageTransparency = (Colorpicker.Transparency or 0) > 0 and 0.45 or 1,
			ScaleType = Enum.ScaleType.Tile,
			TileSize = UDim2.fromOffset(40, 40),
		}, {
			SwatchCorner(),
		})

		local DisplayFrame = New("Frame", {
			Size = IsPill and UDim2.fromOffset(58, 28) or UDim2.fromOffset(26, 26),
			Position = UDim2.new(1, -10, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundTransparency = 1,
			Parent = ColorpickerFrame.Frame,
		}, {
			SwatchCorner(),
			New("UIStroke", {
				Transparency = 0.4,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "InElementBorder",
				},
			}),
			Checker,
			DisplayFrameColor,
		})

		local SwatchGlyph

		local function MakeGlyph()
			SwatchGlyph = New("ImageLabel", {
				AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 11, 0.5, 0),
				Size = UDim2.fromOffset(16, 16),
				BackgroundTransparency = 1,
				ZIndex = 3,
				Parent = DisplayFrame,
			})

			if Config.SwatchIcons then
				IconService.Apply(SwatchGlyph, Config.SwatchIcons)
			else
				SwatchGlyph.Image = "rbxassetid://81124923204428"
			end
		end

		local function PaintGlyph()
			if SwatchGlyph and not (type(Config.SwatchIcons) == "table" and Config.SwatchIcons.ImageColor) then
				SwatchGlyph.ImageColor3 = Colorpicker.Transparency > 0.5 and Color3.new(1, 1, 1) or Contrast(Colorpicker.Value)
			end
		end

		if IsPill then
			MakeGlyph()
		end

		local SwatchScale = New("UIScale", { Scale = 1, Parent = DisplayFrame })
		local _, SetSwatch = Creator.SpringMotor(1, SwatchScale, "Scale", true)

		HoverGate.Bind(ColorpickerFrame.Frame, function()
			SetSwatch(1.1)
		end, function()
			SetSwatch(1)
		end)
		Creator.AddSignal(ColorpickerFrame.Frame.MouseButton1Down, function()
			SetSwatch(0.92)
		end)
		Creator.AddSignal(ColorpickerFrame.Frame.MouseButton1Up, function()
			SetSwatch(1.1)
		end)

		function Colorpicker:Display()
			Colorpicker.Value = Color3.fromHSV(Colorpicker.Hue, Colorpicker.Sat, Colorpicker.Vib)

			DisplayFrameColor.BackgroundColor3 = Colorpicker.Value
			DisplayFrameColor.BackgroundTransparency = Colorpicker.Transparency
			Checker.ImageTransparency = Colorpicker.Transparency > 0 and 0.45 or 1

			PaintGlyph()

			Element.Library:SafeCallback(Colorpicker.Callback, Colorpicker.Value)
			Element.Library:SafeCallback(Colorpicker.Changed, Colorpicker.Value)
		end

		function Colorpicker:SetSwatch(Mode)
			local Pill = string.lower(tostring(Mode)) == "pill"

			if Pill == IsPill then
				return
			end

			IsPill = Pill
			SwatchRadius = Pill and UDim.new(1, 0) or UDim.new(0, 5)

			for _, Corner in ipairs(SwatchCorners) do
				Corner.CornerRadius = SwatchRadius
			end

			DisplayFrame.Size = Pill and UDim2.fromOffset(58, 28) or UDim2.fromOffset(26, 26)

			if Pill then
				if not SwatchGlyph then
					MakeGlyph()
				end

				SwatchGlyph.Visible = true
				PaintGlyph()
				Reserve(ColorpickerFrame, 66)
			else
				if SwatchGlyph then
					SwatchGlyph.Visible = false
				end

				ColorpickerFrame.LabelHolder.Size = DefaultLabelSize
				ColorpickerFrame.DescLabel.Size = DefaultDescSize
				ColorpickerFrame.TitleLabel.TextTruncate = DefaultTruncate
			end
		end

		function Colorpicker:SetValue(HSV, Transparency)
			Colorpicker.Transparency = Transparency or 0
			Colorpicker.Hue, Colorpicker.Sat, Colorpicker.Vib = HSV[1], HSV[2], HSV[3]
			Colorpicker:Display()
		end

		function Colorpicker:SetValueRGB(Color, Transparency)
			Colorpicker.Transparency = Transparency or 0
			Colorpicker:SetHSVFromRGB(Color)
			Colorpicker:Display()
		end

		function Colorpicker:OnChanged(Func)
			Colorpicker.Changed = Func
			Func(Colorpicker.Value)
		end

		function Colorpicker:Destroy()
			ColorpickerFrame:Destroy()
			Library.Options[Idx] = nil
		end

		function Colorpicker:SetUsePopup(Value)
			Colorpicker.UsePopup = Value == true
		end

		function Colorpicker:SetPreset(List)
			Config.Preset = List
			Config.Presets = nil
		end

		Creator.AddSignal(ColorpickerFrame.Frame.MouseButton1Click, function()
			if Colorpicker.UsePopup then
				local Last = Colorpicker.Popup

				if Last and (Last:IsOpen() or os.clock() - (Last.ClosedAt or 0) < 0.3) then
					return
				end

				OpenPopup(Colorpicker, Config, DisplayFrame)
			else
				OpenDialog(Colorpicker, Config)
			end
		end)

		Colorpicker:Display()

		Library.Options[Idx] = Colorpicker
		return Colorpicker
	end

	return Element
end)()

ElementsTable.Dropdown = (function()
	local New = Creator.New

	local Element = {}
	Element.__index = Element
	Element.__type = "Dropdown"

	local VariantTable = {}

	VariantTable.Default = function(Context)
		return { Width = 160, Height = 30, Radius = 5 }
	end

	VariantTable.Compact = function(Context)
		Compact(Context.Element)

		return { Width = 140, Height = 26, Radius = 5 }
	end

	VariantTable.Pill = function(Context)
		return { Width = 160, Height = 30, Radius = 15 }
	end

	VariantTable.Menu = function(Context)
		return {
			Width = 160,
			Height = 34,
			Radius = 9,
			Menu = true,
			Fill = 0.94,
			PanelRadius = 10,
			ItemRadius = 7,
			Inset = 4,
		}
	end

	VariantTable.Field = function(Context)
		return {
			Width = 170,
			Height = 32,
			Radius = 10,
			Menu = true,
			Field = true,
			Fill = 0.93,
			PanelRadius = 12,
			ItemRadius = 9,
			Inset = 6,
		}
	end

	function Element:New(Idx, Config)
		local Library = self.Library
		local Meta = {}

		local function Normalize(List)
			table.clear(Meta)

			if type(List) ~= "table" then
				return List
			end

			local Plain = true

			for _, Entry in next, List do
				if type(Entry) == "table" then
					Plain = false
					break
				end
			end

			if Plain then
				return List
			end

			local Names = {}

			for _, Entry in ipairs(List) do
				if type(Entry) == "table" then
					local Name = Entry.Value or Entry.Name or Entry.Title or Entry[1]

					if Name ~= nil then
						Name = tostring(Name)
						Meta[Name] = Entry
						table.insert(Names, Name)
					end
				else
					table.insert(Names, Entry)
				end
			end

			return Names
		end

		local function Detail(Value)
			local Description, Icon
			local Extra = type(Config.Details) == "table" and Config.Details[Value] or nil
			local Entry = Meta[Value]

			if type(Extra) == "string" then
				Description = Extra
			elseif type(Extra) == "table" then
				Description = Extra.Description or Extra.Desc
				Icon = Extra.Icon or Extra.Icons
			end

			if Entry then
				Description = Entry.Description or Entry.Desc or Description
				Icon = Entry.Icon or Entry.Icons or Icon
			end

			return Description, Icon
		end

		local Dropdown = {
			Values = Normalize(Config.Values),
			Value = Config.Default,
			Multi = Config.Multi,
			Buttons = {},
			Opened = false,
			Type = "Dropdown",
			Callback = Config.Callback or function() end,
		}

		local DropdownFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Dropdown", Config.Variant)
		local Shape = Builder({
			Element = DropdownFrame,
			Config = Config,
		})

		Reserve(DropdownFrame, Shape.Width)
		Dropdown.Variant = Variant

		Dropdown.SetTitle = DropdownFrame.SetTitle
		Dropdown.SetDesc = DropdownFrame.SetDesc

		local IsMenu = Shape.Menu == true
		local IsField = Shape.Field == true
		local MenuGap = 4
		local MenuMaxHeight = 260
		local PanelRadius = Shape.PanelRadius or 7
		local ItemRadius = Shape.ItemRadius or 7
		local ListInset = Shape.Inset or 5
		local RestFill = Shape.Fill or 0.9

		local DropdownDisplay = New("TextLabel", {
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal),
			Text = "Value",
			TextColor3 = Color3.fromRGB(240, 240, 240),
			TextSize = IsMenu and 12 or 13,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = IsMenu and UDim2.new(1, -38, 0, 14) or UDim2.new(1, -30, 0, 14),
			Position = UDim2.new(0, IsMenu and 12 or 8, 0.5, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			BackgroundColor3 = Color3.fromRGB(255, 255, 255),
			BackgroundTransparency = 1,
			TextTruncate = Enum.TextTruncate.AtEnd,
			ThemeTag = {
				TextColor3 = "Text",
			},
		})

		local DropdownIco = New("ImageLabel", {
			Image = "rbxassetid://115013195412611",
			Size = IsMenu and UDim2.fromOffset(14, 14) or UDim2.fromOffset(16, 16),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, IsMenu and -12 or -8, 0.5, 0),
			BackgroundTransparency = 1,
			ImageTransparency = (IsMenu and not IsField) and 0.4 or 0,
			ThemeTag = {
				ImageColor3 = (IsMenu and not IsField) and "Text" or "SubText",
			},
		})

		if IsField then
			IconService.Apply(DropdownIco, "chevrons-up-down")
		end

		local IcoScale = New("UIScale", { Scale = 1, Parent = DropdownIco })

		local InnerStroke

		if IsField then
			InnerStroke = New("UIStroke", {
				Transparency = 1,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "Accent",
				},
			})
		elseif not IsMenu then
			InnerStroke = New("UIStroke", {
				Transparency = 0.5,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "InElementBorder",
				},
			})
		end

		local DropdownInner = New("TextButton", {
			Size = UDim2.fromOffset(Shape.Width, Shape.Height),
			Position = UDim2.new(1, -10, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			BackgroundTransparency = IsMenu and RestFill or 0.9,
			Parent = DropdownFrame.Frame,
			ThemeTag = {
				BackgroundColor3 = IsMenu and "Text" or "DropdownFrame",
			},
		}, {
			New("UICorner", {
				CornerRadius = UDim.new(0, Shape.Radius),
			}),
			InnerStroke,
			DropdownIco,
			DropdownDisplay,
		})

		local InnerHover = false

		local function PaintInner()
			if not IsMenu then
				return
			end

			local Hot = InnerHover or (IsField and Dropdown.Opened)

			Glide(DropdownInner, 0.18, { BackgroundTransparency = Hot and 0.9 or RestFill })

			if IsField and InnerStroke then
				Glide(InnerStroke, 0.18, { Transparency = Dropdown.Opened and 0.6 or 1 })
			end
		end

		if IsMenu then
			HoverGate.Bind(DropdownInner, function()
				InnerHover = true
				PaintInner()
			end, function()
				InnerHover = false
				PaintInner()
			end)
		end

		local DropdownListLayout = New("UIListLayout", {
			Padding = UDim.new(0, IsMenu and 2 or 3),
		})

		local SearchOffset = Config.Search and 38 or 0

		local DropdownScrollFrame = New("ScrollingFrame", {
			Size = UDim2.new(1, -ListInset, 1, -(ListInset * 2 + SearchOffset)),
			Position = UDim2.fromOffset(ListInset, ListInset + SearchOffset),
			BackgroundTransparency = 1,
			BottomImage = "rbxassetid://6889812791",
			MidImage = "rbxassetid://6889812721",
			TopImage = "rbxassetid://6276641225",
			ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255),
			ScrollBarImageTransparency = 0.85,
			ScrollBarThickness = 4,
			BorderSizePixel = 0,
			CanvasSize = UDim2.fromScale(0, 0),
			ThemeTag = {
				ScrollBarImageColor3 = "Text",
			},
		}, {
			DropdownListLayout,
		})

		local PanelAnchorX = IsField and 1 or 0
		local PanelScale = IsMenu and New("UIScale", { Scale = 1 }) or nil
		local PanelShadow = New("ImageLabel", {
			BackgroundTransparency = 1,
			Image = "http://www.roblox.com/asset/?id=5554236805",
			ScaleType = Enum.ScaleType.Slice,
			SliceCenter = Rect.new(23, 23, 277, 277),
			Size = UDim2.fromScale(1, 1) + UDim2.fromOffset(30, 30),
			Position = UDim2.fromOffset(-15, -15),
			ImageColor3 = Color3.fromRGB(0, 0, 0),
			ImageTransparency = 0.1,
			ThemeTag = {
				ImageTransparency = "ShadowTransparency",
			},
		})
		local ShadowGoal = PanelShadow.ImageTransparency
		local OpensUp = false

		local DropdownHolderFrame = New("Frame", {
			Size = IsMenu and UDim2.fromScale(1, 1) or UDim2.fromScale(1, 0.6),
			AnchorPoint = IsMenu and Vector2.new(PanelAnchorX, 0) or Vector2.zero,
			Position = IsMenu and UDim2.fromScale(PanelAnchorX, 0) or UDim2.fromOffset(0, 0),
			ThemeTag = {
				BackgroundColor3 = "DropdownHolder",
			},
		}, {
			DropdownScrollFrame,
			New("UICorner", {
				CornerRadius = UDim.new(0, PanelRadius),
			}),
			not IsMenu and New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				ThemeTag = {
					Color = "DropdownBorder",
				},
			}) or nil,
			PanelShadow,
			PanelScale,
		})

		local function PanelPosition(OffsetY)
			return UDim2.new(PanelAnchorX, 0, OpensUp and 1 or 0, OffsetY)
		end

		local SearchField
		local EmptyLabel

		if Config.Search then
			SearchField = Components.SearchField(DropdownHolderFrame, {
				Position = UDim2.fromOffset(5, 5),
				Size = UDim2.new(1, -10, 0, 28),
				Radius = 6,
				ZIndex = 23,
			})

			EmptyLabel = New("TextLabel", {
				Text = "No results",
				Position = UDim2.fromOffset(0, 8 + SearchOffset),
				Size = UDim2.new(1, 0, 0, 24),
				BackgroundTransparency = 1,
				Visible = false,
				FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
				TextSize = 12,
				ZIndex = 23,
				Parent = DropdownHolderFrame,
				ThemeTag = {
					TextColor3 = "SubText",
				},
			})
		end

		local DropdownHolderCanvas = New("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.fromOffset(170, 300),
			Parent = self.Library.GUI,
			Visible = false,
		}, {
			DropdownHolderFrame,
			New("UISizeConstraint", {
				MinSize = Vector2.new(IsMenu and Shape.Width or 170, 0),
			}),
		})
		table.insert(Library.OpenFrames, DropdownHolderCanvas)

		local function RecalculateListPosition()
			local Anchor = DropdownInner.AbsolutePosition - Library.GUI.AbsolutePosition

			if IsMenu then
				local Width = DropdownHolderCanvas.Size.X.Offset
				local Height = DropdownHolderCanvas.Size.Y.Offset
				local Left = Anchor.X
				local Below = Anchor.Y + DropdownInner.AbsoluteSize.Y + MenuGap

				if IsField then
					Left = Anchor.X + DropdownInner.AbsoluteSize.X - Width
				end

				Left = math.max(4, math.min(Left, Camera.ViewportSize.X - Width - 4))

				local Up = false

				if Below + Height > Camera.ViewportSize.Y - 4 and Anchor.Y - MenuGap - Height >= 4 then
					Below = Anchor.Y - MenuGap - Height
					Up = true
				end

				if Up ~= OpensUp then
					OpensUp = Up
					DropdownHolderFrame.AnchorPoint = Vector2.new(PanelAnchorX, Up and 1 or 0)
					DropdownHolderFrame.Position = PanelPosition(0)
				end

				DropdownHolderCanvas.Position = UDim2.fromOffset(Left, Below)

				return
			end

			local Add = 0
			if Camera.ViewportSize.Y - Anchor.Y < DropdownHolderCanvas.AbsoluteSize.Y - 5 then
				Add = DropdownHolderCanvas.AbsoluteSize.Y
					- 5
					- (Camera.ViewportSize.Y - Anchor.Y)
					+ 40
			end
			DropdownHolderCanvas.Position = UDim2.fromOffset(Anchor.X - 1, Anchor.Y - 5 - Add)
		end

		local ListSizeX = 0
		local function RecalculateListSize()
			local Content = DropdownListLayout.AbsoluteContentSize.Y + (IsMenu and ListInset * 2 or 10) + SearchOffset

			if IsMenu then
				local Width = math.max(ListSizeX, DropdownInner.AbsoluteSize.X)

				if SearchField and SearchField.Needle() ~= "" then
					DropdownHolderCanvas.Size = UDim2.fromOffset(Width, math.clamp(Content, SearchOffset + 40, MenuMaxHeight))
				else
					DropdownHolderCanvas.Size = UDim2.fromOffset(Width, math.min(Content, MenuMaxHeight))
				end

				RecalculateListPosition()

				return
			end

			if SearchField and SearchField.Needle() ~= "" then
				DropdownHolderCanvas.Size = UDim2.fromOffset(ListSizeX, math.clamp(Content, SearchOffset + 40, 392))
			elseif #Dropdown.Values > 10 then
				DropdownHolderCanvas.Size = UDim2.fromOffset(ListSizeX, 392)
			else
				DropdownHolderCanvas.Size = UDim2.fromOffset(ListSizeX, Content)
			end
		end

		local function RecalculateCanvasSize()
			DropdownScrollFrame.CanvasSize = UDim2.fromOffset(0, DropdownListLayout.AbsoluteContentSize.Y)
		end

		RecalculateListPosition()
		RecalculateListSize()

		if SearchField then
			Creator.AddSignal(DropdownListLayout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
				RecalculateCanvasSize()
				RecalculateListSize()
			end)
		end

		Creator.AddSignal(DropdownInner:GetPropertyChangedSignal("AbsolutePosition"), RecalculateListPosition)

		Creator.AddSignal(DropdownInner.MouseButton1Click, function()
			if IsMenu and Dropdown.Opened then
				Dropdown:Close()
			else
				Dropdown:Open()
			end
		end)

		Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if
				Input.UserInputType == Enum.UserInputType.MouseButton1
				or Input.UserInputType == Enum.UserInputType.Touch
			then
				local AbsPos, AbsSize = DropdownHolderFrame.AbsolutePosition, DropdownHolderFrame.AbsoluteSize

				if IsMenu then
					local Point = Vector2.new(Input.Position.X, Input.Position.Y)
					local InnerPos, InnerSize = DropdownInner.AbsolutePosition, DropdownInner.AbsoluteSize
					local OverInner = Point.X >= InnerPos.X
						and Point.X <= InnerPos.X + InnerSize.X
						and Point.Y >= InnerPos.Y
						and Point.Y <= InnerPos.Y + InnerSize.Y
					local OverList = Point.X >= AbsPos.X
						and Point.X <= AbsPos.X + AbsSize.X
						and Point.Y >= AbsPos.Y
						and Point.Y <= AbsPos.Y + AbsSize.Y

					if not OverInner and not OverList then
						Dropdown:Close()
					end

					return
				end

				if
					Mouse.X < AbsPos.X
					or Mouse.X > AbsPos.X + AbsSize.X
					or Mouse.Y < (AbsPos.Y - 20 - 1)
					or Mouse.Y > AbsPos.Y + AbsSize.Y
				then
					Dropdown:Close()
				end
			end
		end)

		local ScrollFrame = self.ScrollFrame
		local OpenToken = 0
		local Options = {}

		function Dropdown:Open()
			OpenToken = OpenToken + 1

			local Token = OpenToken

			Dropdown.Opened = true
			ScrollFrame.ScrollingEnabled = false

			if IsMenu and not DropdownHolderCanvas.Visible then
				ShadowGoal = PanelShadow.ImageTransparency
			end

			DropdownHolderCanvas.Visible = true

			if IsMenu then
				RecalculateListSize()
				PaintInner()

				local Start = OpensUp and 6 or -6

				DropdownHolderFrame.Position = PanelPosition(Start)
				DropdownHolderFrame.Size = UDim2.fromScale(1, 0.55)
				DropdownHolderFrame.BackgroundTransparency = 1
				PanelScale.Scale = 0.96
				PanelShadow.ImageTransparency = 1

				Glide(PanelScale, 0.5, { Scale = 1 })
				Glide(DropdownHolderFrame, 0.5, { Position = PanelPosition(0), Size = UDim2.fromScale(1, 1) })
				Glide(DropdownHolderFrame, 0.22, { BackgroundTransparency = 0 })
				Glide(PanelShadow, 0.45, { ImageTransparency = ShadowGoal })

				if IsField then
					Glide(IcoScale, 0.12, { Scale = 1.25 })
					task.delay(0.12, function()
						if Token == OpenToken then
							Glide(IcoScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back)
						end
					end)
				else
					Glide(DropdownIco, 0.45, { Rotation = 180 }, Enum.EasingStyle.Back)
				end

				for Order, Option in ipairs(Options) do
					Option:Enter(0.05 + math.min(Order - 1, 8) * 0.03)
				end

				return
			end

			DropdownHolderFrame.Size = UDim2.fromScale(1, 0.45)
			DropdownHolderFrame.BackgroundTransparency = 0.7

			TweenService:Create(DropdownIco, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Rotation = 180 }):Play()
			TweenService:Create(
				DropdownHolderFrame,
				TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0 }
			):Play()

			for Order, Option in ipairs(Options) do
				Option:Enter(math.min(Order - 1, 10) * 0.028)
			end
		end

		function Dropdown:Close()
			OpenToken = OpenToken + 1

			local Token = OpenToken

			Dropdown.Opened = false
			ScrollFrame.ScrollingEnabled = true

			if SearchField then
				SearchField.Box:ReleaseFocus()
				SearchField:Clear()
			end

			if IsMenu then
				if not IsField then
					Glide(DropdownIco, 0.35, { Rotation = 0 }, Enum.EasingStyle.Back)
				end
			else
				TweenService:Create(DropdownIco, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), { Rotation = 0 }):Play()
			end

			PaintInner()

			if not DropdownHolderCanvas.Visible then
				return
			end

			for _, Option in ipairs(Options) do
				Option:Exit()
			end

			if IsMenu then
				Glide(PanelScale, 0.16, { Scale = 0.97 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
				Glide(
					DropdownHolderFrame,
					0.16,
					{
						Position = PanelPosition(OpensUp and 4 or -4),
						Size = UDim2.fromScale(1, 0.75),
						BackgroundTransparency = 1,
					},
					Enum.EasingStyle.Quad,
					Enum.EasingDirection.In
				)
				Glide(PanelShadow, 0.16, { ImageTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			else
				TweenService:Create(
					DropdownHolderFrame,
					TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
					{ Size = UDim2.fromScale(1, 0.7), BackgroundTransparency = 0.7 }
				):Play()
			end

			task.delay(IsMenu and 0.16 or 0.14, function()
				if Token == OpenToken then
					DropdownHolderCanvas.Visible = false

					if IsMenu then
						PanelShadow.ImageTransparency = ShadowGoal
					end
				end
			end)
		end

		function Dropdown:Display()
			local Values = Dropdown.Values
			local Str = ""

			if Config.Multi then
				for Idx, Value in next, Values do
					if Dropdown.Value[Value] then
						Str = Str .. Value .. ", "
					end
				end
				Str = Str:sub(1, #Str - 2)
			else
				Str = Dropdown.Value or ""
			end

			Creator.SetText(DropdownDisplay, Str == "" and "--" or Str)
		end

		function Dropdown:GetActiveValues()
			if Config.Multi then
				local T = {}

				for Value, Bool in next, Dropdown.Value do
					table.insert(T, Value)
				end

				return T
			else
				return Dropdown.Value and 1 or 0
			end
		end

		function Dropdown:ApplySearch(Needle)
			local Count = 0

			for _, Option in ipairs(Options) do
				if Option:Filter(Needle) then
					Count = Count + 1
				end
			end

			if EmptyLabel then
				EmptyLabel.Visible = Needle ~= "" and Count == 0
			end

			DropdownScrollFrame.CanvasPosition = Vector2.zero
			RecalculateCanvasSize()
			RecalculateListSize()
		end

		if SearchField then
			SearchField.Changed = function(Needle)
				Dropdown:ApplySearch(Needle)
			end
		end

		function Dropdown:BuildDropdownList()
			local Values = Dropdown.Values
			local Buttons = {}

			for _, Element in next, DropdownScrollFrame:GetChildren() do
				if not Element:IsA("UIListLayout") then
					Element:Destroy()
				end
			end

			local Count = 0

			table.clear(Options)

			for Idx, Value in next, Values do
				local Table = {}

				Count = Count + 1

				local Description, IconSource = Detail(Value)
				local HasDesc = Description ~= nil and Description ~= ""
				local ItemHeight = HasDesc and 46 or 32
				local TextBase = IconSource and 38 or 10
				local TextRight = 34
				local TitleY = HasDesc and 7 or 0

				local function Layer(ColorTag)
					return New("Frame", {
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.fromScale(0.5, 0.5),
						Size = UDim2.fromScale(1, 1),
						BackgroundTransparency = 1,
						ThemeTag = {
							BackgroundColor3 = ColorTag,
						},
					}, {
						New("UICorner", {
							CornerRadius = UDim.new(0, ItemRadius),
						}),
					})
				end

				local HoverFill = Layer("Text")
				local SelectFill = Layer("Accent")

				local ItemIcon

				if IconSource then
					ItemIcon = New("ImageLabel", {
						AnchorPoint = Vector2.new(0, 0.5),
						Position = UDim2.new(0, 10, 0.5, 0),
						Size = UDim2.fromOffset(18, 18),
						BackgroundTransparency = 1,
						ZIndex = 3,
						ThemeTag = {
							ImageColor3 = "SubText",
						},
					})

					IconService.Apply(ItemIcon, IconSource)
				end

				local ButtonLabel = New("TextLabel", {
					FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
					Text = Value,
					TextSize = IsMenu and 12 or 13,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd,
					BackgroundTransparency = 1,
					Size = HasDesc and UDim2.new(1, -(TextBase + TextRight), 0, 16)
						or UDim2.new(1, -(TextBase + TextRight), 1, 0),
					Position = UDim2.fromOffset(TextBase, TitleY),
					ZIndex = 3,
					ThemeTag = {
						TextColor3 = "Text",
					},
				})

				local DescLabel

				if HasDesc then
					DescLabel = New("TextLabel", {
						FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json"),
						Text = Description,
						TextSize = 11,
						TextXAlignment = Enum.TextXAlignment.Left,
						TextTruncate = Enum.TextTruncate.AtEnd,
						BackgroundTransparency = 1,
						Size = UDim2.new(1, -(TextBase + TextRight), 0, 14),
						Position = UDim2.fromOffset(TextBase, 25),
						ZIndex = 3,
						ThemeTag = {
							TextColor3 = "SubText",
						},
					})
				end

				local CheckScale = New("UIScale", { Scale = 0.4 })

				local CheckMark = New("ImageLabel", {
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.fromOffset(3, 7),
					Size = UDim2.fromOffset(14, 14),
					BackgroundTransparency = 1,
					ImageTransparency = 1,
					Rotation = -20,
					ZIndex = 3,
					ThemeTag = {
						ImageColor3 = "Text",
					},
				}, {
					CheckScale,
				})

				local CheckClip = New("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(1, -24, 0.5, 0),
					Size = UDim2.fromOffset(0, 14),
					BackgroundTransparency = 1,
					ClipsDescendants = true,
					ZIndex = 3,
				}, {
					CheckMark,
				})

				IconService.Apply(CheckMark, "check")

				local Button = New("TextButton", {
					Size = UDim2.new(1, -ListInset, 0, ItemHeight),
					BackgroundTransparency = 1,
					ZIndex = 23,
					Text = "",
					LayoutOrder = Count,
					Parent = DropdownScrollFrame,
				}, {
					HoverFill,
					SelectFill,
					ItemIcon,
					ButtonLabel,
					DescLabel,
					CheckClip,
				})

				local Selected
				local Hovering = false

				if Config.Multi then
					Selected = Dropdown.Value[Value]
				else
					Selected = Dropdown.Value == Value
				end

				local function Goals(Shift, Hidden, Lift)
					Lift = Lift or 0

					local Inset = UDim2.fromScale(1, 1)
					local Center = UDim2.new(0.5, Shift, 0.5, 0)
					local Indent = TextBase + ((not IsMenu and Hovering) and 3 or 0)
					local Shown = Selected and not Hidden
					local HoverShade = 1
					local SelectShade = 1

					if not Hidden then
						if Hovering then
							HoverShade = IsMenu and 0.94 or 0.93
						end

						if Selected then
							SelectShade = Hovering and 0.8 or 0.85
						end
					end

					local Result = {
						{ HoverFill, { Position = Center, Size = Inset, BackgroundTransparency = HoverShade } },
						{ SelectFill, { Position = Center, Size = Inset, BackgroundTransparency = SelectShade } },
						{
							ButtonLabel,
							{
								Position = UDim2.fromOffset(Indent + Shift, TitleY + Lift),
								TextTransparency = Hidden and 1 or 0,
							},
						},
						{
							CheckClip,
							{
								Position = UDim2.new(1, -24 + Shift, 0.5, Lift),
								Size = UDim2.fromOffset(Shown and 14 or 0, 14),
							},
						},
						{
							CheckMark,
							{
								Position = UDim2.fromOffset(Shown and 7 or 3, 7),
								ImageTransparency = Shown and 0 or 1,
								Rotation = Shown and 0 or -20,
							},
						},
						{ CheckScale, { Scale = Shown and 1 or 0.4 } },
					}

					if ItemIcon then
						table.insert(Result, {
							ItemIcon,
							{
								Position = UDim2.new(0, 10 + Shift, 0.5, Lift),
								ImageTransparency = Hidden and 1 or 0,
							},
						})
					end

					if DescLabel then
						table.insert(Result, {
							DescLabel,
							{
								Position = UDim2.fromOffset(Indent + Shift, 25 + Lift),
								TextTransparency = Hidden and 1 or 0,
							},
						})
					end

					return Result
				end

				local function Paint(Time, Delay, Style, Direction, Shift, Hidden)
					local Info = TweenInfo.new(
						Time,
						Style or Enum.EasingStyle.Quint,
						Direction or Enum.EasingDirection.Out,
						0,
						false,
						Delay or 0
					)
					local PopInfo = TweenInfo.new(
						Time + 0.12,
						Enum.EasingStyle.Back,
						Enum.EasingDirection.Out,
						0,
						false,
						Delay or 0
					)

					for _, Goal in ipairs(Goals(Shift or 0, Hidden)) do
						local Pop = Goal[1] == CheckScale or Goal[1] == CheckMark

						TweenService:Create(Goal[1], Pop and PopInfo or Info, Goal[2]):Play()
					end
				end

				function Table:Enter(Delay)
					Hovering = false

					for _, Goal in ipairs(Goals(IsMenu and 0 or 16, true, IsMenu and 8 or 0)) do
						for Property, Target in pairs(Goal[2]) do
							Goal[1][Property] = Target
						end
					end

					Paint(IsMenu and 0.5 or 0.38, Delay)
				end

				function Table:Exit()
					Paint(0.14, 0, Enum.EasingStyle.Quad, Enum.EasingDirection.In, IsMenu and 0 or 10, true)
				end

				HoverGate.Bind(Button, function()
					Hovering = true
					Paint(0.28)
				end, function()
					Hovering = false
					Paint(0.28)
				end)

				function Table:Filter(Needle)
					local Hit = Components.SearchMatch(tostring(Value), Needle)

					Button.Visible = Hit
					Components.SearchHighlight({ ButtonLabel }, Hit and Needle or "")

					return Hit
				end

				Table.Button = Button

				function Table:UpdateButton()
					if Config.Multi then
						Selected = Dropdown.Value[Value]
					else
						Selected = Dropdown.Value == Value
					end

					Paint(0.34)
				end

				table.insert(Options, Table)

				Creator.AddSignal(Button.MouseButton1Click, function()
					local Try = not Selected

					if Dropdown:GetActiveValues() == 1 and not Try and not Config.AllowNull then
						return
					end

					if Config.Multi then
						Selected = Try
						Dropdown.Value[Value] = Selected and true or nil
					else
						Selected = Try
						Dropdown.Value = Selected and Value or nil

						for _, OtherButton in next, Buttons do
							OtherButton:UpdateButton()
						end
					end

					Table:UpdateButton()
					Dropdown:Display()

					Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
					Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
				end)

				Table:UpdateButton()
				Dropdown:Display()

				Table.ButtonLabel = ButtonLabel
				Table.DescLabel = DescLabel
				Table.TextBase = TextBase
				Buttons[Button] = Table
			end

			if SearchField then
				Dropdown:ApplySearch(SearchField.Needle())
			end

			ListSizeX = 0
			for Button, Table in next, Buttons do
				if Table.ButtonLabel then
					local Need = Table.TextBase + Table.ButtonLabel.TextBounds.X

					if Table.DescLabel then
						Need = math.max(Need, Table.TextBase + Table.DescLabel.TextBounds.X)
					end

					if Need > ListSizeX then
						ListSizeX = Need
					end
				end
			end

			if IsMenu then
				ListSizeX = ListSizeX + 34 + ListInset * 2
			else
				ListSizeX = ListSizeX - 10 + 36
			end

			RecalculateCanvasSize()
			RecalculateListSize()
		end

		function Dropdown:SetValues(NewValues)
			if NewValues then
				Dropdown.Values = Normalize(NewValues)
			end

			Dropdown:BuildDropdownList()
		end

		function Dropdown:OnChanged(Func)
			Dropdown.Changed = Func
			Func(Dropdown.Value)
		end

		function Dropdown:SetValue(Val)
			if Dropdown.Multi then
				local nTable = {}

				for Value, Bool in next, Val do
					if table.find(Dropdown.Values, Value) then
						nTable[Value] = true
					end
				end

				Dropdown.Value = nTable
			else
				if not Val then
					Dropdown.Value = nil
				elseif table.find(Dropdown.Values, Val) then
					Dropdown.Value = Val
				end
			end

			Dropdown:BuildDropdownList()

			Library:SafeCallback(Dropdown.Callback, Dropdown.Value)
			Library:SafeCallback(Dropdown.Changed, Dropdown.Value)
		end

		function Dropdown:Destroy()
			DropdownFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Dropdown:BuildDropdownList()
		Dropdown:Display()

		local Defaults = {}

		if type(Config.Default) == "string" then
			local Idx = table.find(Dropdown.Values, Config.Default)
			if Idx then
				table.insert(Defaults, Idx)
			end
		elseif type(Config.Default) == "table" then
			for _, Value in next, Config.Default do
				local Idx = table.find(Dropdown.Values, Value)
				if Idx then
					table.insert(Defaults, Idx)
				end
			end
		elseif type(Config.Default) == "number" and Dropdown.Values[Config.Default] ~= nil then
			table.insert(Defaults, Config.Default)
		end

		if next(Defaults) then
			for i = 1, #Defaults do
				local Index = Defaults[i]
				if Config.Multi then
					Dropdown.Value[Dropdown.Values[Index]] = true
				else
					Dropdown.Value = Dropdown.Values[Index]
				end

				if not Config.Multi then
					break
				end
			end

			Dropdown:BuildDropdownList()
			Dropdown:Display()
		end

		Library.Options[Idx] = Dropdown
		return Dropdown
	end

	return Element
end)()

ElementsTable.Keybind = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Keybind"
	local VariantTable = {}

	local New = Creator.New

	local function Plain(Parent, Properties, Children)
		Properties.Parent = Parent

		return New("TextButton", Properties, Children)
	end

	local function Pulser(Object, Property)
		local Pulse = nil

		return function(Active)
			if Active and not Pulse then
				Object[Property] = 0
				Pulse = TweenService:Create(
					Object,
					TweenInfo.new(0.7, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
					{ [Property] = 0.45 }
				)
				Pulse:Play()
			elseif not Active and Pulse then
				Pulse:Cancel()
				Pulse = nil
				Object[Property] = 0
			end
		end
	end

	local function IconButton(Parent, Icon)
		local Image = New("ImageLabel", {
			Image = Icon,
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(12, 12),
			ThemeTag = {
				ImageColor3 = "SubText",
			},
		})
		local Button = Plain(Parent, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1,
			Visible = false,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(8),
			Image,
		})

		HoverGate.Bind(Button, function()
			Glide(Button, 0.18, { BackgroundTransparency = 0.92 })
		end, function()
			Glide(Button, 0.18, { BackgroundTransparency = 1 })
		end)

		return Button
	end

	local function ActionKey(Context, ActionIcon, Waiting)
		local Host = Context.Element

		Reserve(Host, 196)

		local Round = New("UICorner", {
			CornerRadius = UDim.new(0, 8),
		})
		local Label = New("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = Typeface(Enum.FontWeight.SemiBold),
			TextSize = 12,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})
		local Press = New("UIScale", { Scale = 1 })
		local Button = Plain(Host.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(64, 28),
			BackgroundTransparency = 0.92,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Round,
			Press,
			Label,
		})
		local Action = Context.Config.Clearable ~= false and IconButton(Host.Frame, ActionIcon) or nil
		local Pulse = Pulser(Label, "TextTransparency")
		local Primary, Hovering = false, false

		local function Shade(Time)
			local Transparency = 0.92

			if Primary then
				Transparency = Hovering and 0.08 or 0
			elseif Hovering then
				Transparency = 0.88
			end

			Glide(Button, Time, { BackgroundTransparency = Transparency })
		end

		HoverGate.Bind(Button, function()
			Hovering = true
			Shade(0.18)
		end, function()
			Hovering = false
			Shade(0.18)
			Glide(Press, 0.18, { Scale = 1 })
		end)
		Button.MouseButton1Down:Connect(function()
			Glide(Press, 0.1, { Scale = 0.985 })
		end)
		Button.MouseButton1Up:Connect(function()
			Glide(Press, 0.18, { Scale = 1 })
		end)

		return {
			Button = Button,
			Action = Action,
			Render = function(State)
				local Text = State.Picking and Waiting or (State.Set and State.Text or "Not set")
				local Shown = Action ~= nil and not State.Picking
					and ((ActionIcon == "rbxassetid://92797399974388" and State.Set) or (ActionIcon ~= "rbxassetid://92797399974388" and State.Changed))
				local Width = TextWidth(Text, 12) + 24

				Primary = State.Set and not State.Picking
				Label.Text = Text
				Round.CornerRadius = UDim.new(0, Primary and 9 or 8)

				if State.Picking then
					Creator.OverrideTag(Button, { BackgroundColor3 = "Accent" })
					Creator.OverrideTag(Label, { TextColor3 = "Accent" })
					Glide(Button, 0.18, { BackgroundTransparency = 0.9 })
				elseif Primary then
					Creator.OverrideTag(Button, { BackgroundColor3 = "Accent" })
					Creator.OverrideTag(Label, { TextColor3 = "OnAccent" })
					Shade(0.18)
				else
					Creator.OverrideTag(Button, { BackgroundColor3 = "Text" })
					Creator.OverrideTag(Label, { TextColor3 = "SubText" })
					Shade(0.18)
				end

				Pulse(State.Picking)

				if Action then
					Action.Visible = Shown
				end

				Glide(Button, 0.25, {
					Size = UDim2.fromOffset(math.max(Width, 44), 28),
					Position = UDim2.new(1, Shown and -38 or -10, 0.5, 0),
				})
			end,
		}
	end

	VariantTable.Default = function(Context)
		return ActionKey(Context, "rbxassetid://92797399974388", "Press key or mouse button…")
	end

	VariantTable.Reset = function(Context)
		local View = ActionKey(Context, "rbxassetid://121375079578379", "Press keys…")

		View.ActionKind = "Reset"

		return View
	end

	local function ChipKey(Context, Style)
		local Host = Context.Element

		Reserve(Host, Style.Reserve)

		local Button = Plain(Host.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(40, Style.Height),
			BackgroundTransparency = 1,
		})
		local Chips = {}
		local Pulses = {}

		local function Chip(Text, Left, Separator)
			local Width = TextWidth(Text, Style.TextSize) + (Separator and 6 or Style.Padding * 2)

			if not Separator then
				Width = math.max(Width, Style.Height)
			end

			local Label = New("TextLabel", {
				Position = UDim2.fromOffset(Left, 0),
				Size = UDim2.fromOffset(Width, Style.Height),
				Text = Text,
				FontFace = Typeface(),
				TextSize = Style.TextSize,
				BackgroundTransparency = Separator and 1 or Style.Fill,
				Parent = Button,
				ThemeTag = {
					BackgroundColor3 = Style.Surface,
					TextColor3 = "SubText",
				},
			}, {
				Corner(Style.Radius),
			})

			if Style.Border and not Separator then
				New("UIStroke", {
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					Transparency = 0.55,
					Parent = Label,
					ThemeTag = {
						Color = "InElementBorder",
					},
				})
			end

			table.insert(Chips, Label)

			return Width
		end

		return {
			Button = Button,
			Render = function(State)
				for _, Pulse in ipairs(Pulses) do
					Pulse(false)
				end

				for _, Label in ipairs(Chips) do
					Label:Destroy()
				end

				table.clear(Chips)
				table.clear(Pulses)

				local Parts = State.Parts

				if State.Picking then
					Parts = { Style.Waiting }
				elseif not State.Set then
					Parts = { "Not set" }
				end

				if Style.Joined then
					Parts = { table.concat(Parts, Style.Joined) }
				end

				local Left = 0

				for Index, Part in ipairs(Parts) do
					if Index > 1 then
						Left = Left + Chip("+", Left, true) + 2
					end

					Left = Left + Chip(Part, Left, false) + 2
				end

				local Lit = State.Picking or State.Down

				for _, Label in ipairs(Chips) do
					if Lit then
						Creator.OverrideTag(Label, { BackgroundColor3 = "Accent", TextColor3 = "Accent" })

						if Label.BackgroundTransparency < 1 then
							Label.BackgroundTransparency = Style.Joined == " + " and 1 or 0.88
						end
					end

					if State.Picking then
						local Pulse = Pulser(Label, "TextTransparency")

						table.insert(Pulses, Pulse)
						Pulse(true)
					end
				end

				Button.Size = UDim2.fromOffset(math.max(Left - 2, 20), Style.Height)
			end,
		}
	end

	VariantTable.Keys = function(Context)
		return ChipKey(Context, {
			Reserve = 170,
			Height = 26,
			TextSize = 12,
			Padding = 11,
			Radius = 6,
			Fill = 0.93,
			Surface = "Text",
			Waiting = "Press keys…",
		})
	end

	VariantTable.Kbd = function(Context)
		return ChipKey(Context, {
			Reserve = 140,
			Height = 22,
			TextSize = 11,
			Padding = 7,
			Radius = 6,
			Fill = 0,
			Surface = "DropdownHolder",
			Border = true,
			Joined = "+",
			Waiting = "Press keys…",
		})
	end

	VariantTable.Soft = function(Context)
		return ChipKey(Context, {
			Reserve = 140,
			Height = 20,
			TextSize = 11,
			Padding = 6,
			Radius = 5,
			Fill = 0.91,
			Surface = "Text",
			Joined = "+",
			Waiting = "Press keys…",
		})
	end

	VariantTable.Text = function(Context)
		return ChipKey(Context, {
			Reserve = 150,
			Height = 22,
			TextSize = 11,
			Padding = 2,
			Radius = 6,
			Fill = 1,
			Surface = "Text",
			Joined = " + ",
			Waiting = "Press keys…",
		})
	end

	local ShortNames = {
		LeftControl = "LCtrl",
		RightControl = "RCtrl",
		LeftShift = "LShift",
		RightShift = "RShift",
		LeftAlt = "LAlt",
		RightAlt = "RAlt",
		MouseLeft = "LMB",
		MouseRight = "RMB",
		Return = "Enter",
		CapsLock = "Caps",
		PageUp = "PgUp",
		PageDown = "PgDn",
		Backquote = "`",
		Zero = "0",
		One = "1",
		Two = "2",
		Three = "3",
		Four = "4",
		Five = "5",
		Six = "6",
		Seven = "7",
		Eight = "8",
		Nine = "9",
	}

	local Families = {
		LeftControl = "Ctrl",
		RightControl = "Ctrl",
		LeftShift = "Shift",
		RightShift = "Shift",
		LeftAlt = "Alt",
		RightAlt = "Alt",
	}

	local Sides = {
		Ctrl = { "LeftControl", "RightControl" },
		Shift = { "LeftShift", "RightShift" },
		Alt = { "LeftAlt", "RightAlt" },
	}

	function Element:New(Idx, Config)
		local Library = self.Library
		assert(Config.Title, "KeyBind - Missing Title")
		assert(Config.Default, "KeyBind - Missing default value.")

		local Keybind = {
			Value = Config.Default,
			Toggled = false,
			Mode = Config.Mode or "Toggle",
			Type = "Keybind",
			Callback = Config.Callback or function(Value) end,
			ChangedCallback = Config.ChangedCallback or function(New) end,
		}

		local Picking = false
		local Down = false
		local PickLock = nil
		local Connections = {}

		local Combo = Config.Combo == true
		local KeybindFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Keybind", Config.Variant)
		local View

		Keybind.Variant = Variant
		Keybind.SetTitle = KeybindFrame.SetTitle

		local function IsActive()
			if Keybind.Mode == "Always" then
				return true
			elseif Keybind.Mode == "Hold" then
				return Down
			end

			return Keybind.Toggled
		end

		local function Split(Value)
			return string.split(tostring(Value), "+")
		end

		local function Refresh()
			if not View then
				return
			end

			local Parts = {}
			local Keys = Split(Keybind.Value)

			for _, Key in ipairs(Keys) do
				if #Keys > 1 and Families[Key] then
					table.insert(Parts, Families[Key])
				else
					table.insert(Parts, ShortNames[Key] or Key)
				end
			end

			View.Render({
				Text = table.concat(Parts, "+"),
				Parts = Parts,
				Set = Keybind.Value ~= "None",
				Changed = Keybind.Value ~= Config.Default,
				Key = Keybind.Value,
				Mode = Keybind.Mode,
				Picking = Picking,
				Down = Down,
				Active = IsActive(),
			})
		end

		local function IsHeld(Key)
			if Key == "MouseLeft" then
				return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
			elseif Key == "MouseRight" then
				return UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
			end

			local Family = Families[Key]

			if Family then
				local Names = Sides[Family]

				return UserInputService:IsKeyDown(Enum.KeyCode[Names[1]])
					or UserInputService:IsKeyDown(Enum.KeyCode[Names[2]])
			end

			return UserInputService:IsKeyDown(Enum.KeyCode[Key])
		end

		function Keybind:GetState()
			if UserInputService:GetFocusedTextBox() and Keybind.Mode ~= "Always" then
				return false
			end

			if Keybind.Mode == "Always" then
				return true
			elseif Keybind.Mode == "Hold" then
				if Keybind.Value == "None" then
					return false
				end

				for _, Key in ipairs(Split(Keybind.Value)) do
					if not IsHeld(Key) then
						return false
					end
				end

				return true
			end

			return Keybind.Toggled
		end

		function Keybind:Matches(Input)
			if Keybind.Value == "None" then
				return false
			end

			local Keys = Split(Keybind.Value)
			local Main = table.remove(Keys)

			if Main == "MouseLeft" then
				if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
					return false
				end
			elseif Main == "MouseRight" then
				if Input.UserInputType ~= Enum.UserInputType.MouseButton2 then
					return false
				end
			elseif Input.UserInputType ~= Enum.UserInputType.Keyboard or Input.KeyCode.Name ~= Main then
				return false
			end

			for _, Key in ipairs(Keys) do
				if not IsHeld(Key) then
					return false
				end
			end

			return true
		end

		function Keybind:SetValue(Key, Mode)
			Key = Key or Keybind.Value
			Mode = Mode or Keybind.Mode

			if Mode ~= Keybind.Mode then
				Keybind.Toggled = false
			end

			Down = false
			Keybind.Value = Key
			Keybind.Mode = Mode
			Refresh()
		end

		function Keybind:SetMode(Mode)
			Keybind:SetValue(nil, Mode)
		end

		function Keybind:OnClick(Callback)
			Keybind.Clicked = Callback
		end

		function Keybind:OnChanged(Callback)
			Keybind.Changed = Callback
			Callback(Keybind.Value)
		end

		function Keybind:DoClick(State)
			if State == nil then
				State = Keybind.Toggled

				if Keybind.Mode == "Hold" then
					State = Down
				end
			end

			Library:SafeCallback(Keybind.Callback, State)
			Library:SafeCallback(Keybind.Clicked, State)
		end

		local function Disconnect()
			for _, Connection in ipairs(Connections) do
				Creator.RemoveSignal(Connection)
			end

			table.clear(Connections)

			if PickLock then
				PickLock:Release()
			end
		end

		function Keybind:Destroy()
			Disconnect()
			KeybindFrame:Destroy()
			Library.Options[Idx] = nil
		end

		View = Builder({
			Element = KeybindFrame,
			Config = Config,
		})

		Keybind.SetDesc = KeybindFrame.SetDesc

		local function IsOverButton(Input)
			local Position, Size = View.Button.AbsolutePosition, View.Button.AbsoluteSize

			return Input.Position.X >= Position.X
				and Input.Position.X <= Position.X + Size.X
				and Input.Position.Y >= Position.Y
				and Input.Position.Y <= Position.Y + Size.Y
		end

		local function IsNearHolder(Input)
			local Position, Size = KeybindFrame.Frame.AbsolutePosition, KeybindFrame.Frame.AbsoluteSize
			local Margin = 24

			return Input.Position.X >= Position.X - Margin
				and Input.Position.X <= Position.X + Size.X + Margin
				and Input.Position.Y >= Position.Y - Margin
				and Input.Position.Y <= Position.Y + Size.Y + Margin
		end

		local function Announce(Raw)
			Library:SafeCallback(Keybind.ChangedCallback, Raw)
			Library:SafeCallback(Keybind.Changed, Raw)
		end

		local function Pick()
			if Picking then
				PickLock:Release()
				return
			end

			local Held = Guard.Acquire(KeybindFrame, { Channel = "Keyboard", Priority = "High" })

			if not Held then
				return
			end

			local Pending = nil
			local Final = false

			PickLock = Held
			Picking = true
			Down = false

			Held:OnRelease(function()
				Picking = false
				PickLock = nil
				Refresh()
			end)

			Held:Connect(UserInputService.InputBegan, function(Input)
				if Final then
					return
				end

				local Type = Input.UserInputType

				if Type == Enum.UserInputType.Keyboard then
					local Name = Input.KeyCode.Name

					if Name == "Escape" then
						Held:Release()
					elseif Combo and Families[Name] then
						Pending = { Name = Name, Value = Name }
					else
						local Value = Name

						if Combo then
							local Parts = {}

							for _, Family in ipairs({ "Ctrl", "Shift", "Alt" }) do
								for _, Side in ipairs(Sides[Family]) do
									if UserInputService:IsKeyDown(Enum.KeyCode[Side]) then
										table.insert(Parts, Side)
										break
									end
								end
							end

							table.insert(Parts, Name)
							Value = table.concat(Parts, "+")
						end

						Pending = { Name = Name, Value = Value }
						Final = true
					end
				elseif Type == Enum.UserInputType.MouseButton1 then
					if not IsOverButton(Input) then
						if IsNearHolder(Input) then
							Held:Release()
						else
							Pending = { Name = "MouseLeft", Value = "MouseLeft" }
							Final = true
						end
					end
				elseif Type == Enum.UserInputType.MouseButton2 then
					Pending = { Name = "MouseRight", Value = "MouseRight" }
					Final = true
				elseif Type == Enum.UserInputType.Touch and not IsOverButton(Input) then
					if IsNearHolder(Input) then
						Held:Release()
					end
				end
			end)

			Held:Connect(UserInputService.InputEnded, function(Input)
				local Type = Input.UserInputType
				local Matched = Pending
					and (
						(Type == Enum.UserInputType.Keyboard and Input.KeyCode.Name == Pending.Name)
						or (Pending.Name == "MouseLeft" and Type == Enum.UserInputType.MouseButton1)
						or (Pending.Name == "MouseRight" and Type == Enum.UserInputType.MouseButton2)
					)

				if not Matched then
					return
				end

				local Value = Pending.Value

				if Value == "Backspace" or Value == "Delete" then
					Value = "None"
				end

				local Raw = Type == Enum.UserInputType.Keyboard and Input.KeyCode or Type

				Keybind.Value = Value
				Held:Release()
				Announce(Raw)
			end)

			Refresh()
		end

		local function Lift()
			if not Down then
				return
			end

			Down = false

			if Keybind.Mode == "Hold" then
				Keybind:DoClick(false)
			end

			Refresh()
		end

		Creator.AddSignal(View.Button.MouseButton1Click, Pick)

		if View.Action then
			Creator.AddSignal(View.Action.MouseButton1Click, function()
				local Value = View.ActionKind == "Reset" and Config.Default or "None"

				Keybind:SetValue(Value)

				local Success, Code = pcall(function()
					return Enum.KeyCode[Value]
				end)

				Announce(Success and Code or Enum.KeyCode.Unknown)
			end)
		end

		table.insert(Connections, Creator.AddSignal(UserInputService.InputBegan, function(Input)
			if Picking or Guard.IsBusy(KeybindFrame, "Keyboard") or Guard.Typing() or not Keybind:Matches(Input) then
				return
			end

			Down = true

			if Keybind.Mode == "Toggle" then
				Keybind.Toggled = not Keybind.Toggled
				Keybind:DoClick()
			elseif Keybind.Mode == "Hold" then
				Keybind:DoClick(true)
			end

			Refresh()
		end))

		table.insert(Connections, Creator.AddSignal(UserInputService.InputEnded, function(Input)
			if not Down then
				return
			end

			for _, Key in ipairs(Split(Keybind.Value)) do
				local Family = Families[Key]
				local Name = Input.UserInputType == Enum.UserInputType.Keyboard and Input.KeyCode.Name

				if
					Name == Key
					or (Family and Families[Name] == Family)
					or (Key == "MouseLeft" and Input.UserInputType == Enum.UserInputType.MouseButton1)
					or (Key == "MouseRight" and Input.UserInputType == Enum.UserInputType.MouseButton2)
				then
					Lift()
					break
				end
			end
		end))

		table.insert(Connections, Creator.AddSignal(UserInputService.WindowFocusReleased, Lift))

		KeybindFrame.Frame.Destroying:Once(Disconnect)

		Refresh()

		Library.Options[Idx] = Keybind
		return Keybind
	end

	return Element
end)()

ElementsTable.Paragraph = (function()
	local Paragraph = {}
	Paragraph.__index = Paragraph
	Paragraph.__type = "Paragraph"

	local VariantTable = {}

	local DefaultIcons = {
		Info = "info",
		Success = "circle-check",
		Warning = "triangle-alert",
		Danger = "circle-x",
	}

	local function Callout(Context, Color)
		local Host = Context.Element

		Creator.OverrideTag(Host.Frame, { BackgroundColor3 = Color })
		Host.Frame.BackgroundTransparency = 0.88
		Creator.OverrideTag(Host.Border, { Color = Color })
		Host.Border.Transparency = 0.6

		if Host.Icon and not (type(Context.Config.Icons) == "table" and Context.Config.Icons.ImageColor) then
			Creator.OverrideTag(Host.Icon, { ImageColor3 = Color })
		end

		Creator.New("Frame", {
			Position = UDim2.fromOffset(0, 8),
			Size = UDim2.new(0, 3, 1, -16),
			BorderSizePixel = 0,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = Color,
			},
		}, {
			Corner(),
		})
	end

	VariantTable.Default = function(Context)
		Context.Element.Frame.BackgroundTransparency = 0.92
		Context.Element.Border.Transparency = 0.6
	end

	VariantTable.Info = function(Context)
		Callout(Context, "Accent")
	end

	VariantTable.Success = function(Context)
		Callout(Context, "SuccessBackground")
	end

	VariantTable.Warning = function(Context)
		Callout(Context, "WarningBackground")
	end

	VariantTable.Danger = function(Context)
		Callout(Context, "DangerBackground")
	end

	function Paragraph:New(Config)
		assert(Config.Title, "Paragraph - Missing Title")

		local Builder, Variant = ResolveVariant(VariantTable, "Paragraph", Config.Variant)
		local Content = Config.Content or Config.Description or ""
		local Holderless = Config.Holderless == true
		local Frame = Components.Element(
			Config.Title,
			Content,
			Paragraph.Container,
			false,
			Config.Icons or Config.Icon or DefaultIcons[Variant],
			Config
		)

		if Holderless then
			Creator.OverrideTag(Frame.Frame, {})
			Creator.OverrideTag(Frame.Border, {})
			Frame.Frame.BackgroundTransparency = 1
			Frame.Frame.Active = false
			Frame.Border.Transparency = 1

			local Padding = Frame.LabelHolder:FindFirstChildOfClass("UIPadding")

			if Padding then
				Padding.PaddingTop = UDim.new(0, 6)
				Padding.PaddingBottom = UDim.new(0, 6)
			end

			Frame.LabelHolder.Position = UDim2.fromOffset(2 + Frame.IconOffset, 0)
			Frame.LabelHolder.Size = UDim2.new(1, -(4 + Frame.IconOffset), 0, 0)

			if Frame.Icon then
				Frame.Icon.Position = UDim2.new(0, -Frame.IconOffset, 0.5, 0)
			end
		else
			Builder({
				Element = Frame,
				Config = Config,
			})
		end

		Frame.Holderless = Holderless
		Frame.Variant = Variant

		return Frame
	end

	return Paragraph
end)()

ElementsTable.Space = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Space"

	function Element:New(Config)
		if type(Config) == "number" then
			Config = { Height = Config }
		end

		Config = Config or {}

		local Space = {
			Type = "Space",
			Height = Config.Height or 12,
		}

		Space.Frame = Creator.New("Frame", {
			Size = UDim2.new(1, 0, 0, Space.Height),
			BackgroundTransparency = 1,
			LayoutOrder = 7,
			Parent = self.Container,
		})

		function Space:SetHeight(Height)
			Space.Height = Height
			Space.Frame.Size = UDim2.new(1, 0, 0, Height)
		end

		function Space:Destroy()
			Space.Frame:Destroy()
		end

		return Space
	end

	return Element
end)()

ElementsTable.Divider = (function()
	local New = Creator.New

	local Element = {}
	Element.__index = Element
	Element.__type = "Divider"

	local Positions = { Left = "Left", Center = "Center", Right = "Right" }

	local function ResolvePosition(Value)
		if Value == nil then
			return "Center"
		end

		local Name = string.upper(string.sub(tostring(Value), 1, 1)) .. string.lower(string.sub(tostring(Value), 2))

		if Positions[Name] then
			return Positions[Name]
		end

		warn(`Fluent:Divider: New unknown TextPosition {tostring(Value)}, using Center`)

		return "Center"
	end

	function Element:New(Config)
		if type(Config) == "string" then
			Config = { Text = Config }
		end

		Config = Config or {}

		local Divider = {
			Type = "Divider",
			Text = Config.Text or "",
			TextPosition = ResolvePosition(Config.TextPosition or Config.Position),
			TextOffset = Config.TextOffset or 12,
			TextSize = Config.TextSize or 12,
			Gap = Config.Gap or 8,
			Thickness = Config.Thickness or 1,
			Height = Config.Height or 20,
		}

		local function Line(Order)
			return New("Frame", {
				BackgroundTransparency = Config.Transparency or 0.4,
				LayoutOrder = Order,
				ThemeTag = {
					BackgroundColor3 = "InElementBorder",
				},
			})
		end

		local LeftLine = Line(1)
		local RightLine = Line(3)

		local Label = New("TextLabel", {
			FontFace = Typeface(),
			TextSize = Divider.TextSize,
			TextTruncate = Enum.TextTruncate.AtEnd,
			LayoutOrder = 2,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		Divider.Frame = New("Frame", {
			Size = UDim2.new(1, 0, 0, Divider.Height),
			BackgroundTransparency = 1,
			Parent = self.Container,
		}, {
			New("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
			LeftLine,
			Label,
			RightLine,
		})

		--// Divider Layout \\--
		local function Update()
			local Thickness = Divider.Thickness
			local HasText = Divider.Text ~= ""

			Divider.Frame.Size = UDim2.new(1, 0, 0, Divider.Height)
			Label.Visible = HasText
			Label.TextSize = Divider.TextSize
			RightLine.Visible = HasText

			if not HasText then
				LeftLine.Size = UDim2.new(1, 0, 0, Thickness)

				return
			end

			local Width = TextWidth(Divider.Text, Divider.TextSize) + Divider.Gap * 2
			local Offset = Divider.TextOffset

			Creator.SetText(Label, Divider.Text)
			Label.Size = UDim2.fromOffset(Width, Divider.Height)

			if Divider.TextPosition == "Left" then
				LeftLine.Size = UDim2.fromOffset(Offset, Thickness)
				RightLine.Size = UDim2.new(1, -(Offset + Width), 0, Thickness)
			elseif Divider.TextPosition == "Right" then
				LeftLine.Size = UDim2.new(1, -(Offset + Width), 0, Thickness)
				RightLine.Size = UDim2.fromOffset(Offset, Thickness)
			else
				LeftLine.Size = UDim2.new(0.5, -Width / 2, 0, Thickness)
				RightLine.Size = UDim2.new(0.5, -Width / 2, 0, Thickness)
			end
		end

		function Divider:SetText(Text)
			Divider.Text = Text or ""
			Update()
		end

		function Divider:SetTextPosition(Position)
			Divider.TextPosition = ResolvePosition(Position)
			Update()
		end

		function Divider:SetTextOffset(Offset)
			Divider.TextOffset = Offset or 12
			Update()
		end

		function Divider:SetThickness(Thickness)
			Divider.Thickness = Thickness or 1
			Update()
		end

		function Divider:SetHeight(Height)
			Divider.Height = Height or 20
			Update()
		end

		function Divider:SetColor(Color)
			if Color then
				Creator.OverrideTag(LeftLine, {})
				Creator.OverrideTag(RightLine, {})
				LeftLine.BackgroundColor3 = Color
				RightLine.BackgroundColor3 = Color
			else
				Creator.OverrideTag(LeftLine, { BackgroundColor3 = "InElementBorder" })
				Creator.OverrideTag(RightLine, { BackgroundColor3 = "InElementBorder" })
			end
		end

		function Divider:SetTextColor(Color)
			if Color then
				Creator.OverrideTag(Label, {})
				Label.TextColor3 = Color
			else
				Creator.OverrideTag(Label, { TextColor3 = "SubText" })
			end
		end

		function Divider:Destroy()
			Divider.Frame:Destroy()
		end

		if Config.Color then
			Divider:SetColor(Config.Color)
		end

		if Config.TextColor then
			Divider:SetTextColor(Config.TextColor)
		end

		Update()

		return Divider
	end

	return Element
end)()

ElementsTable.Viewport = (function()
	local New = Creator.New

	local Element = {}
	Element.__index = Element
	Element.__type = "Viewport"

	local Handler = {}
	Handler.__index = Handler

	local Defaults = {
		Camera = {
			FieldOfView = 50,
			Yaw = math.pi,
			Pitch = -0.15,
			Distance = 10,
			MinDistance = 1,
			MaxDistance = 500,
			MinPitch = -1.4,
			MaxPitch = 1.4,
			Padding = 1.1,
			Smoothing = 14,
		},
		Controls = {
			Enabled = true,
			Orbit = true,
			Zoom = true,
			Pan = true,
			Inertia = true,
			DoubleClick = true,
			LockScroll = true,
			Sensitivity = 0.01,
			ZoomSpeed = 0.1,
		},
	}

	local ClickDistance = 6
	local DoubleClickTime = 0.35
	local InertiaDecay = 4
	local MaxVelocity = 12
	local FullTurn = math.pi * 2

	local function Merge(Base, Values)
		local Result = table.clone(Base)

		if type(Values) == "table" then
			for Key, Value in pairs(Values) do
				Result[Key] = Value
			end
		end

		return Result
	end

	local function IsRig(Target)
		return Target:FindFirstChildWhichIsA("Humanoid", true) ~= nil
			or Target:FindFirstChildWhichIsA("AnimationController", true) ~= nil
	end

	local function Strip(Root)
		for _, Descendant in ipairs(Root:GetDescendants()) do
			if Descendant:IsA("LuaSourceContainer") or Descendant:IsA("Sound") then
				Descendant:Destroy()
			end
		end
	end

	local function Duplicate(Source, Temporary)
		if Temporary then
			Strip(Source)

			return Source
		end

		local Archivable = Source.Archivable

		pcall(function()
			Source.Archivable = true
		end)

		local Success, Clone = pcall(Source.Clone, Source)

		pcall(function()
			Source.Archivable = Archivable
		end)

		if not Success or not Clone then
			return nil
		end

		Strip(Clone)

		return Clone
	end

	local function Anchor(Target)
		if Target:IsA("BasePart") then
			Target.Anchored = true
		end

		for _, Descendant in ipairs(Target:GetDescendants()) do
			if Descendant:IsA("BasePart") then
				Descendant.Anchored = true
			end
		end
	end

	local function BuildPose(Model)
		local Humanoid = Model:FindFirstChildWhichIsA("Humanoid", true)
		local Root = Humanoid and Humanoid.RootPart or Model.PrimaryPart or Model:FindFirstChild("HumanoidRootPart", true)

		if not Root or not Root:IsA("BasePart") then
			return nil
		end

		local Pending = {}

		for _, Descendant in ipairs(Model:GetDescendants()) do
			if Descendant:IsA("JointInstance") and Descendant.Enabled then
				local Part0, Part1 = Descendant.Part0, Descendant.Part1

				if Part0 and Part1 and Part0:IsA("BasePart") and Part1:IsA("BasePart") then
					table.insert(Pending, Descendant)
				end
			end
		end

		local Known = { [Root] = true }
		local Order = {}
		local Progress = true

		while Progress and #Pending > 0 do
			Progress = false

			local Remaining = {}

			for _, Joint in ipairs(Pending) do
				local Part0, Part1 = Joint.Part0, Joint.Part1

				if Known[Part0] and not Known[Part1] then
					Known[Part1] = true
					Progress = true
					table.insert(Order, { Joint = Joint, Forward = true, Motor = Joint:IsA("Motor6D") })
				elseif Known[Part1] and not Known[Part0] then
					Known[Part0] = true
					Progress = true
					table.insert(Order, { Joint = Joint, Forward = false, Motor = Joint:IsA("Motor6D") })
				elseif not (Known[Part0] and Known[Part1]) then
					table.insert(Remaining, Joint)
				end
			end

			Pending = Remaining
		end

		return Order
	end

	local function ApplyPose(Order)
		for _, Step in ipairs(Order) do
			local Joint = Step.Joint
			local Transform = Step.Motor and Joint.Transform or CFrame.identity

			if Step.Forward then
				Joint.Part1.CFrame = Joint.Part0.CFrame * Joint.C0 * Transform * Joint.C1:Inverse()
			else
				Joint.Part0.CFrame = Joint.Part1.CFrame * Joint.C1 * Transform:Inverse() * Joint.C0:Inverse()
			end
		end
	end

	local function AnimationId(Value)
		if type(Value) == "number" or tonumber(Value) then
			return "rbxassetid://" .. tostring(Value)
		end

		return tostring(Value)
	end

	local function Flat(Input)
		return Vector2.new(Input.Position.X, Input.Position.Y)
	end

	local function Listener(List, Callback)
		assert(type(Callback) == "function", "Listener expects a function")

		table.insert(List, Callback)

		return {
			Disconnect = function()
				local Index = table.find(List, Callback)

				if Index then
					table.remove(List, Index)
				end
			end,
		}
	end

	local function Bounds(Targets)
		local Low, High

		for _, Target in ipairs(Targets) do
			local Center, Size

			if Target:IsA("Model") then
				Center, Size = Target:GetBoundingBox()
			elseif Target:IsA("BasePart") then
				Center, Size = Target.CFrame, Target.Size
			end

			if Center then
				local Extent = Vector3.one * (Size.Magnitude / 2)
				local Min, Max = Center.Position - Extent, Center.Position + Extent

				Low = Low and Low:Min(Min) or Min
				High = High and High:Max(Max) or Max
			end
		end

		if not Low then
			return nil
		end

		local Span = High - Low

		return (Low + High) / 2, math.max(math.max(Span.X, Span.Y, Span.Z) / 2, 0.5)
	end

	local function Resolve(Source, Options)
		if typeof(Source) == "Instance" then
			if Source:IsA("Player") then
				return Source.Character, false
			end

			if Source:IsA("HumanoidDescription") then
				local Success, Result = pcall(
					Players.CreateHumanoidModelFromDescription,
					Players,
					Source,
					Options.RigType or Enum.HumanoidRigType.R15
				)

				return Success and Result or nil, true
			end

			return Source, false
		end

		local UserId = tonumber(Source)

		if UserId then
			local Success, Result = pcall(Players.CreateHumanoidModelFromUserId, Players, UserId)

			return Success and Result or nil, true
		end

		return nil, false
	end

	local function ParseRotate(Value)
		if type(Value) == "table" then
			return tonumber(Value.Speed) or 20, tonumber(Value.Delay) or 1.5
		end

		if Value == true then
			return 20, 1.5
		end

		return tonumber(Value) or 0, 1.5
	end

	function Handler.New(Frame, Config, Context)
		local CameraConfig = Merge(Defaults.Camera, Config.Camera)
		local Controls = Merge(Defaults.Controls, Config.Controls)
		local Speed, Delay = ParseRotate(Config.AutoRotate)

		local Pivot = {
			Yaw = CameraConfig.Yaw,
			Pitch = CameraConfig.Pitch,
			Distance = CameraConfig.Distance,
			Target = CameraConfig.Target or Vector3.zero,
		}

		local Self = setmetatable({
			Frame = Frame,
			ScrollFrame = Context and Context.ScrollFrame,
			Entries = {},
			Lookup = {},
			Updates = {},
			Clicks = {},
			Connections = {},
			Drag = {},
			Controls = Controls,
			Initial = table.clone(Pivot),
			View = table.clone(Pivot),
			Goal = Pivot,
			Limits = {
				MinDistance = CameraConfig.MinDistance,
				MaxDistance = CameraConfig.MaxDistance,
				MinPitch = CameraConfig.MinPitch,
				MaxPitch = CameraConfig.MaxPitch,
			},
			Padding = CameraConfig.Padding,
			Smoothing = CameraConfig.Smoothing,
			Fit = not (type(Config.Camera) == "table" and (Config.Camera.Distance ~= nil or Config.Camera.Fit == false)),
			Free = false,
			Focused = false,
			Dragging = false,
			Hovering = false,
			Locked = false,
			Destroyed = false,
			Simulate = Config.Simulate == true,
			AutoRotate = Speed,
			AutoRotateDelay = Delay,
			Quiet = Delay,
			Velocity = Vector2.zero,
		}, Handler)

		Self.World = New("WorldModel", { Parent = Frame })
		Self.Camera = New("Camera", {
			FieldOfView = CameraConfig.FieldOfView,
			Parent = Frame,
		})

		Frame.CurrentCamera = Self.Camera
		Frame.Active = Controls.Enabled

		Self:SetLight(Config.Light)
		Self:Bind()
		Self:Place()

		return Self
	end

	function Handler:Connect(Signal, Function)
		local Connection = Creator.AddSignal(Signal, Function)

		table.insert(self.Connections, Connection)

		return Connection
	end

	function Handler:Bind()
		local Frame = self.Frame
		local Drag = self.Drag
		local LastClick = { Time = 0, Position = Vector2.zero }
		local PinchStart

		local function Inside(Positions)
			local Sum = Vector2.zero

			for _, Position in ipairs(Positions) do
				Sum += Position
			end

			local Center = Sum / math.max(#Positions, 1)
			local Origin, Size = Frame.AbsolutePosition, Frame.AbsoluteSize

			return Center.X >= Origin.X
				and Center.X <= Origin.X + Size.X
				and Center.Y >= Origin.Y
				and Center.Y <= Origin.Y + Size.Y
		end

		local function Finish(Cancelled)
			local Mode, Moved, Position, Type = Drag.Mode, Drag.Moved, Drag.Last, Drag.Type

			Drag.Mode = nil
			Drag.Input = nil
			Drag.Type = nil
			self.Dragging = false

			Guard.Release(self, "Pointer")

			if Mode ~= "Orbit" or not self.Controls.Inertia or os.clock() - Drag.Time > 0.08 then
				self.Velocity = Vector2.zero
			end

			if not Mode or Cancelled or Moved >= ClickDistance or Type == Enum.UserInputType.MouseButton2 then
				return
			end

			self:Click(Position)

			local Now = os.clock()

			if
				self.Controls.DoubleClick
				and Now - LastClick.Time <= DoubleClickTime
				and (Position - LastClick.Position).Magnitude <= ClickDistance * 2
			then
				LastClick.Time = 0
				self:Reset()
			else
				LastClick.Time = Now
				LastClick.Position = Position
			end
		end

		self.CancelDrag = function()
			Finish(true)
		end

		self:Connect(Frame.InputBegan, function(Input)
			local Controls = self.Controls

			if self.Destroyed or not Controls.Enabled or Drag.Mode then
				return
			end

			if Guard.IsBusy(self, "Pointer") or HoverGate.Covered(Frame) then
				return
			end

			local Type = Input.UserInputType
			local Mode

			if Type == Enum.UserInputType.MouseButton1 then
				Mode = Controls.Pan and UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) and "Pan"
					or Controls.Orbit and "Orbit"
					or "Click"
			elseif Type == Enum.UserInputType.MouseButton2 then
				Mode = Controls.Pan and "Pan" or nil
			elseif Type == Enum.UserInputType.Touch then
				Mode = Controls.Orbit and "Orbit" or "Click"
			end

			if not Mode then
				return
			end

			if not Guard.Acquire(self, { Channel = "Pointer", Input = Input }) then
				return
			end

			Drag.Mode = Mode
			Drag.Type = Type
			Drag.Input = Input
			Drag.Last = Flat(Input)
			Drag.Moved = 0
			Drag.Time = os.clock()

			self.Dragging = true
			self.Quiet = 0
			self.Velocity = Vector2.zero
		end)

		self:Connect(Frame.InputChanged, function(Input)
			local Controls = self.Controls

			if
				Input.UserInputType == Enum.UserInputType.MouseWheel
				and Controls.Enabled
				and Controls.Zoom
				and not Guard.IsBusy(self, "Wheel")
				and not HoverGate.Covered(Frame)
			then
				self:Zoom(-Input.Position.Z * Controls.ZoomSpeed)
			end
		end)

		self:Connect(UserInputService.InputChanged, function(Input)
			if self.Destroyed or not Drag.Mode then
				return
			end

			local Type = Input.UserInputType

			if Type ~= Enum.UserInputType.MouseMovement and Input ~= Drag.Input then
				return
			end

			if Drag.Type ~= Enum.UserInputType.Touch and not UserInputService:IsMouseButtonPressed(Drag.Type) then
				Finish(true)

				return
			end

			local Position = Flat(Input)
			local Delta = Position - Drag.Last
			local Now = os.clock()
			local Elapsed = math.max(Now - Drag.Time, 1 / 240)

			Drag.Last = Position
			Drag.Time = Now
			Drag.Moved += Delta.Magnitude

			if Drag.Mode == "Orbit" then
				local Sensitivity = self.Controls.Sensitivity

				self:Rotate(-Delta.X * Sensitivity, -Delta.Y * Sensitivity)
				self.Velocity = self.Velocity:Lerp(Vector2.new(-Delta.X, -Delta.Y) * Sensitivity / Elapsed, 0.5)

				if self.Velocity.Magnitude > MaxVelocity then
					self.Velocity = self.Velocity.Unit * MaxVelocity
				end
			elseif Drag.Mode == "Pan" then
				local Tangent = math.tan(math.rad(self.Camera.FieldOfView) / 2)
				local Scale = 2 * self.Goal.Distance * Tangent / math.max(Frame.AbsoluteSize.Y, 1)

				self:Pan(-Delta.X * Scale, Delta.Y * Scale)
			end
		end)

		self:Connect(UserInputService.InputEnded, function(Input)
			if not Drag.Mode then
				return
			end

			local Type = Input.UserInputType

			if Input == Drag.Input or (Type == Drag.Type and Type ~= Enum.UserInputType.Touch) then
				Finish(false)
			end
		end)

		self:Connect(UserInputService.TouchPinch, function(Positions, Scale, _, State)
			local Controls = self.Controls

			if self.Destroyed or not Controls.Enabled or not Controls.Zoom then
				return
			end

			if State == Enum.UserInputState.Begin then
				PinchStart = Inside(Positions) and self.Goal.Distance or nil

				if PinchStart and Drag.Mode then
					Finish(true)
				end
			elseif State == Enum.UserInputState.Change then
				if PinchStart then
					self.Quiet = 0
					self.Fit = false
					self.Goal.Distance = math.clamp(PinchStart / Scale, self.Limits.MinDistance, self.Limits.MaxDistance)
				end
			else
				PinchStart = nil
			end
		end)

		HoverGate.Bind(Frame, function()
			self.Hovering = true
			self:LockScroll(true)
		end, function()
			self.Hovering = false
			self:LockScroll(false)
		end)

		self:Connect(Frame:GetPropertyChangedSignal("AbsoluteSize"), function()
			if self.Fit and not self.Free and #self.Entries > 0 then
				self:Focus(self.FocusTarget, self.FocusPadding, true)
			end
		end)

		self:Connect(RenderStepped, function(DeltaTime)
			self:Step(DeltaTime)
		end)
	end

	function Handler:LockScroll(Value)
		local Scroll = self.ScrollFrame

		if typeof(Scroll) ~= "Instance" or not Scroll:IsA("ScrollingFrame") then
			return
		end

		local Controls = self.Controls

		if Value then
			if not self.Locked and Controls.Enabled and Controls.Zoom and Controls.LockScroll then
				self.Locked = true
				self.ScrollState = Scroll.ScrollingEnabled
				Scroll.ScrollingEnabled = false
			end
		elseif self.Locked then
			self.Locked = false
			Scroll.ScrollingEnabled = self.ScrollState ~= false
		end
	end

	function Handler:Place()
		if self.Free then
			return
		end

		local View = self.View
		local Rotation = CFrame.Angles(0, View.Yaw, 0) * CFrame.Angles(View.Pitch, 0, 0)

		self.Camera.CFrame = CFrame.new(View.Target) * Rotation * CFrame.new(0, 0, View.Distance)
	end

	function Handler:Snap()
		local View, Goal = self.View, self.Goal

		View.Yaw, View.Pitch, View.Distance, View.Target = Goal.Yaw, Goal.Pitch, Goal.Distance, Goal.Target

		self:Place()
	end

	function Handler:Advance(DeltaTime)
		local View, Goal = self.View, self.Goal
		local Yaw = Goal.Yaw - View.Yaw
		local Pitch = Goal.Pitch - View.Pitch
		local Distance = Goal.Distance - View.Distance
		local Target = Goal.Target - View.Target

		if Yaw == 0 and Pitch == 0 and Distance == 0 and Target == Vector3.zero then
			return
		end

		if
			self.Smoothing <= 0
			or (math.abs(Yaw) < 1e-4 and math.abs(Pitch) < 1e-4 and math.abs(Distance) < 1e-3 and Target.Magnitude < 1e-3)
		then
			self:Snap()

			return
		end

		local Alpha = 1 - math.exp(-self.Smoothing * DeltaTime)

		View.Yaw += Yaw * Alpha
		View.Pitch += Pitch * Alpha
		View.Distance += Distance * Alpha
		View.Target = View.Target + Target * Alpha

		self:Place()
	end

	function Handler:Rotate(Yaw, Pitch)
		local Goal, Limits = self.Goal, self.Limits

		Goal.Yaw += Yaw or 0
		Goal.Pitch = math.clamp(Goal.Pitch + (Pitch or 0), Limits.MinPitch, Limits.MaxPitch)
		self.Quiet = 0
	end

	function Handler:Zoom(Delta)
		local Goal, Limits = self.Goal, self.Limits

		self.Fit = false
		self.Quiet = 0
		Goal.Distance = math.clamp(Goal.Distance * (1 + (Delta or 0)), Limits.MinDistance, Limits.MaxDistance)
	end

	function Handler:Pan(Right, Up)
		local Goal = self.Goal
		local Frame = self.Camera.CFrame
		local Target = Goal.Target + Frame.RightVector * (Right or 0) + Frame.UpVector * (Up or 0)
		local Bound = self.Bound

		if Bound then
			local Offset = Target - Bound.Center
			local Reach = Bound.Radius * 3

			if Offset.Magnitude > Reach then
				Target = Bound.Center + Offset.Unit * Reach
			end
		end

		self.Fit = false
		self.Quiet = 0
		Goal.Target = Target
	end

	function Handler:SetView(Values, Instant)
		assert(type(Values) == "table", "SetView expects a table")

		local Goal, Limits = self.Goal, self.Limits

		for Key in pairs(Limits) do
			if Values[Key] ~= nil then
				Limits[Key] = Values[Key]
			end
		end

		for _, Key in ipairs({ "Yaw", "Pitch", "Distance", "Target" }) do
			if Values[Key] ~= nil then
				Goal[Key] = Values[Key]
			end
		end

		Goal.Pitch = math.clamp(Goal.Pitch, Limits.MinPitch, Limits.MaxPitch)
		Goal.Distance = math.clamp(Goal.Distance, Limits.MinDistance, Limits.MaxDistance)

		self.Fit = false
		self.Free = false

		if Instant then
			self:Snap()
		end
	end

	function Handler:GetView()
		return Merge(self.Limits, self.Goal)
	end

	function Handler:SetFieldOfView(Value)
		self.Camera.FieldOfView = Value

		if self.Fit and not self.Free and #self.Entries > 0 then
			self:Focus(self.FocusTarget, self.FocusPadding, true)
		end
	end

	function Handler:SetCFrame(Value)
		assert(typeof(Value) == "CFrame", "SetCFrame expects a CFrame")

		self.Free = true
		self.Camera.CFrame = Value
	end

	function Handler:Focus(Target, Padding, Instant)
		local Targets = Target and { Target } or self:GetModels()
		local Center, Radius = Bounds(Targets)

		if not Center then
			return
		end

		local Absolute = self.Frame.AbsoluteSize
		local Aspect = (Absolute.X > 0 and Absolute.Y > 0) and Absolute.X / Absolute.Y or 1.5
		local HalfVertical = math.rad(self.Camera.FieldOfView) / 2
		local HalfHorizontal = math.atan(math.tan(HalfVertical) * Aspect)
		local Distance = Radius / math.sin(math.min(HalfVertical, HalfHorizontal)) * (Padding or self.Padding)
		local Goal, Limits = self.Goal, self.Limits

		self.FocusTarget = Target
		self.FocusPadding = Padding
		self.Fit = true
		self.Free = false
		self.Bound = { Center = Center, Radius = Radius }

		Goal.Target = Center
		Goal.Distance = Distance
		Limits.MinDistance = math.max(Distance * 0.15, 0.5)
		Limits.MaxDistance = Distance * 6

		if Instant == nil then
			Instant = not self.Focused
		end

		self.Focused = true

		if Instant then
			self:Snap()
		end
	end

	function Handler:Reset(Instant)
		local Goal, View, Initial = self.Goal, self.View, self.Initial
		local Turns = math.round((Goal.Yaw - Initial.Yaw) / FullTurn) * FullTurn

		View.Yaw -= Turns
		Goal.Yaw = Initial.Yaw
		Goal.Pitch = Initial.Pitch

		self.Free = false
		self.Fit = true
		self.Velocity = Vector2.zero

		if #self.Entries > 0 then
			self:Focus(self.FocusTarget, self.FocusPadding, Instant)

			if Instant then
				self:Snap()
			end

			return
		end

		Goal.Target = Initial.Target
		Goal.Distance = Initial.Distance

		if Instant then
			self:Snap()
		end
	end

	function Handler:SetLight(Values)
		if type(Values) ~= "table" then
			return
		end

		local Frame = self.Frame

		if Values.Ambient then
			Frame.Ambient = Values.Ambient
		end

		if Values.Color then
			Frame.LightColor = Values.Color
		end

		if Values.Direction then
			Frame.LightDirection = Values.Direction
		end
	end

	function Handler:SetControls(Values)
		assert(type(Values) == "table", "SetControls expects a table")

		for Key, Value in pairs(Values) do
			self.Controls[Key] = Value
		end

		self.Frame.Active = self.Controls.Enabled

		if not self.Controls.Enabled then
			self.CancelDrag()
			self:LockScroll(false)
		end
	end

	function Handler:SetAutoRotate(Speed, Delay)
		local Value, Resume = ParseRotate(Speed)

		self.AutoRotate = Value
		self.AutoRotateDelay = Delay or Resume
	end

	function Handler:SetSimulation(Value)
		self.Simulate = Value == true
	end

	function Handler:Add(Source, Options)
		if self.Destroyed then
			return nil
		end

		Options = Options or {}

		local Model, Temporary = Resolve(Source, Options)

		assert(Model, "Add could not resolve a model from " .. typeof(Source) .. " " .. tostring(Source))

		local Clone = Duplicate(Model, Temporary)

		assert(Clone, "Add could not clone " .. Model:GetFullName())

		if Options.Name then
			Clone.Name = Options.Name
		end

		if Options.Anchor ~= false then
			Anchor(Clone)
		end

		if Options.Position then
			Clone:PivotTo(typeof(Options.Position) == "CFrame" and Options.Position or CFrame.new(Options.Position))
		elseif Options.Keep ~= true then
			Clone:PivotTo(CFrame.new(0, 0, 0))
		end

		Clone.Parent = self.World

		local Entry = {
			Model = Clone,
			Tracks = {},
			Loaded = {},
			Spin = 0,
			Move = nil,
			Posed = Options.Anchor ~= false and Options.Pose ~= false,
			Pose = nil,
			Animated = false,
		}

		table.insert(self.Entries, Entry)

		self.Lookup[Clone] = Entry

		local Focus = Options.Focus

		if Focus == "All" then
			self:Focus()
		elseif Focus == true or (Focus == nil and #self.Entries == 1) then
			self:Focus(Clone)
		end

		return Clone
	end

	function Handler:SetModel(Source, Options)
		self:Clear()

		return self:Add(Source, Options)
	end

	function Handler:Remove(Target)
		local Entry = self.Lookup[Target]

		if not Entry then
			return
		end

		self:StopMove(Target)
		self:StopAnimations(Target, 0)

		table.remove(self.Entries, table.find(self.Entries, Entry))

		self.Lookup[Target] = nil

		Target:Destroy()

		if self.FocusTarget == Target then
			self.FocusTarget = nil
		end
	end

	function Handler:Clear()
		for Index = #self.Entries, 1, -1 do
			self:Remove(self.Entries[Index].Model)
		end
	end

	function Handler:GetModels()
		local Models = {}

		for Index, Entry in ipairs(self.Entries) do
			Models[Index] = Entry.Model
		end

		return Models
	end

	function Handler:Find(Object)
		while Object and Object ~= self.World do
			local Entry = self.Lookup[Object]

			if Entry then
				return Entry
			end

			Object = Object.Parent
		end

		return nil
	end

	function Handler:Pick(Position)
		local Frame = self.Frame
		local Size = Frame.AbsoluteSize

		if Size.X <= 0 or Size.Y <= 0 then
			return nil
		end

		local Relative = Position - Frame.AbsolutePosition
		local X = Relative.X / Size.X * 2 - 1
		local Y = 1 - Relative.Y / Size.Y * 2
		local Camera = self.Camera
		local Origin = Camera.CFrame
		local Tangent = math.tan(math.rad(Camera.FieldOfView) / 2)
		local Direction = Origin.LookVector
			+ Origin.RightVector * (X * Tangent * Size.X / Size.Y)
			+ Origin.UpVector * (Y * Tangent)
		local Result = self.World:Raycast(Origin.Position, Direction.Unit * 2048)

		if not Result then
			return nil
		end

		local Entry = self:Find(Result.Instance)

		return Entry and Entry.Model, Result
	end

	function Handler:Click(Position)
		if #self.Clicks == 0 then
			return
		end

		local Model, Result = self:Pick(Position)

		for Index = #self.Clicks, 1, -1 do
			local Success, Error = pcall(self.Clicks[Index], Model, Result, self)

			if not Success then
				warn(`Fluent:Viewport: OnClick callback failed and was removed: {Error}`)
				table.remove(self.Clicks, Index)
			end
		end
	end

	function Handler:OnClick(Callback)
		return Listener(self.Clicks, Callback)
	end

	function Handler:OnUpdate(Callback)
		return Listener(self.Updates, Callback)
	end

	function Handler:GetAnimator(Target)
		local Controller = Target:FindFirstChildWhichIsA("Humanoid", true)
			or Target:FindFirstChildWhichIsA("AnimationController", true)

		if not Controller then
			return nil
		end

		return Controller:FindFirstChildWhichIsA("Animator") or New("Animator", { Parent = Controller })
	end

	function Handler:Load(Target, Animation)
		local Entry = assert(self.Lookup[Target], "Load target is not part of this viewport")
		local Animator = assert(self:GetAnimator(Target), "Load target has no Humanoid or AnimationController")

		local Key = typeof(Animation) == "Instance" and Animation or AnimationId(Animation)
		local Track = Entry.Loaded[Key]

		if Track then
			return Track
		end

		local Source = Animation

		if typeof(Source) ~= "Instance" then
			Source = New("Animation", { AnimationId = Key, Parent = Animator })
		end

		local Success, Loaded = pcall(Animator.LoadAnimation, Animator, Source)

		assert(Success and Loaded, "Load failed for " .. tostring(Animation) .. " - " .. tostring(Loaded))

		Entry.Loaded[Key] = Loaded

		return Loaded
	end

	function Handler:PlayAnimation(Target, Animation, Options)
		Options = Options or {}

		local Track = self:Load(Target, Animation)

		if Options.Exclusive then
			self:StopAnimations(Target, Options.FadeTime)
		end

		if Options.Looped ~= nil then
			Track.Looped = Options.Looped
		end

		if Options.Priority then
			Track.Priority = Options.Priority
		end

		Track:Play(Options.FadeTime or 0.1, Options.Weight or 1, Options.Speed or 1)

		if Options.Time then
			Track.TimePosition = Options.Time
		end

		local Entry = self.Lookup[Target]

		if Entry.Posed and not Entry.Pose then
			Entry.Pose = BuildPose(Entry.Model)
		end

		Entry.Animated = true
		Entry.Tracks[Track] = true

		return Track
	end

	function Handler:StopAnimation(Target, Track, FadeTime)
		local Entry = self.Lookup[Target]

		if Entry and Entry.Tracks[Track] then
			Track:Stop(FadeTime or 0.1)
			Entry.Tracks[Track] = nil
		end
	end

	function Handler:StopAnimations(Target, FadeTime)
		for _, Entry in ipairs(self.Entries) do
			if not Target or Entry.Model == Target then
				for Track in pairs(Entry.Tracks) do
					Track:Stop(FadeTime or 0.1)
				end

				table.clear(Entry.Tracks)
			end
		end
	end

	function Handler:GetTracks(Target)
		local Entry = self.Lookup[Target]
		local List = {}

		if Entry then
			for Track in pairs(Entry.Tracks) do
				if Track.IsPlaying then
					table.insert(List, Track)
				end
			end
		end

		return List
	end

	function Handler:MoveTo(Target, Goal, Options, Callback)
		local Entry = assert(self.Lookup[Target], "MoveTo target is not part of this viewport")

		assert(typeof(Goal) == "Vector3" or typeof(Goal) == "CFrame", "MoveTo expects a Vector3 or CFrame goal")

		if type(Options) == "function" then
			Callback = Options
			Options = nil
		elseif type(Options) == "number" then
			Options = { Speed = Options }
		end

		Options = Options or {}

		self:StopMove(Target)

		if typeof(Goal) == "CFrame" then
			Goal = Goal.Position
		end

		local Move = {
			Goal = Goal,
			Speed = Options.Speed or 8,
			Turn = Options.Turn or 12,
			Face = Options.Face ~= false and IsRig(Target),
			Idle = Options.Idle,
			IdleSpeed = Options.IdleSpeed,
			Callback = Callback or Options.Callback,
		}

		if Options.Walk then
			Move.Walk = self:PlayAnimation(Target, Options.Walk, {
				Looped = true,
				Speed = Options.WalkSpeed,
				Exclusive = true,
				FadeTime = 0.15,
			})
		end

		Entry.Move = Move
	end

	function Handler:FinishMove(Entry, Completed)
		local Move = Entry.Move

		if not Move then
			return
		end

		Entry.Move = nil

		if Move.Walk then
			Move.Walk:Stop(0.15)
			Entry.Tracks[Move.Walk] = nil
		end

		if not Completed then
			return
		end

		if Move.Idle then
			self:PlayAnimation(Entry.Model, Move.Idle, {
				Looped = true,
				Speed = Move.IdleSpeed,
				Exclusive = true,
				FadeTime = 0.15,
			})
		end

		if Move.Callback then
			task.defer(Move.Callback, Entry.Model)
		end
	end

	function Handler:StopMove(Target)
		local Entry = self.Lookup[Target]

		if Entry then
			self:FinishMove(Entry, false)
		end
	end

	function Handler:Spin(Target, Speed)
		local Entry = assert(self.Lookup[Target], "Spin target is not part of this viewport")

		Entry.Spin = tonumber(Speed) or 0
	end

	function Handler:Travel(Entry, DeltaTime)
		local Move = Entry.Move
		local Model = Entry.Model
		local Pivot = Model:GetPivot()
		local Offset = Move.Goal - Pivot.Position
		local Distance = Move.Speed * DeltaTime

		if Offset.Magnitude <= Distance then
			Model:PivotTo(CFrame.new(Move.Goal) * Pivot.Rotation)
			self:FinishMove(Entry, true)

			return
		end

		local Position = Pivot.Position + Offset.Unit * Distance
		local Heading = Vector3.new(Offset.X, 0, Offset.Z)

		if Move.Face and Heading.Magnitude > 0.001 then
			local Look = CFrame.lookAt(Position, Position + Heading).Rotation
			local Alpha = 1 - math.exp(-Move.Turn * DeltaTime)

			Model:PivotTo(CFrame.new(Position) * Pivot.Rotation:Lerp(Look, Alpha))
		else
			Model:PivotTo(CFrame.new(Position) * Pivot.Rotation)
		end
	end

	function Handler:Step(DeltaTime)
		if self.Destroyed then
			return
		end

		DeltaTime = math.min(DeltaTime, 0.1)

		if self.Dragging then
			self.Quiet = 0
		else
			self.Quiet += DeltaTime
		end

		local Goal, Limits = self.Goal, self.Limits

		if not self.Dragging and self.Velocity.Magnitude > 0.01 then
			Goal.Yaw += self.Velocity.X * DeltaTime
			Goal.Pitch = math.clamp(Goal.Pitch + self.Velocity.Y * DeltaTime, Limits.MinPitch, Limits.MaxPitch)
			self.Velocity *= math.exp(-InertiaDecay * DeltaTime)
		elseif not self.Dragging and self.Velocity ~= Vector2.zero then
			self.Velocity = Vector2.zero
		end

		if self.AutoRotate ~= 0 and not self.Dragging and not self.Free and self.Quiet >= self.AutoRotateDelay then
			Goal.Yaw += math.rad(self.AutoRotate) * DeltaTime
		end

		self:Advance(DeltaTime)

		for _, Entry in ipairs(self.Entries) do
			local Model = Entry.Model

			if Model.Parent then
				if Entry.Spin ~= 0 then
					Model:PivotTo(Model:GetPivot() * CFrame.Angles(0, math.rad(Entry.Spin) * DeltaTime, 0))
				end

				if Entry.Move then
					self:Travel(Entry, DeltaTime)
				end

				if Entry.Animated and Entry.Pose then
					ApplyPose(Entry.Pose)
				end
			end
		end

		if self.Simulate then
			pcall(self.World.StepPhysics, self.World, DeltaTime)
		end

		for Index = #self.Updates, 1, -1 do
			local Success, Error = pcall(self.Updates[Index], DeltaTime, self)

			if not Success then
				warn(`Fluent:Viewport: OnUpdate callback failed and was removed: {Error}`)
				table.remove(self.Updates, Index)
			end
		end
	end

	function Handler:Destroy()
		if self.Destroyed then
			return
		end

		self.CancelDrag()
		self:LockScroll(false)
		Guard.Release(self)
		self:StopAnimations(nil, 0)

		self.Destroyed = true

		for _, Connection in ipairs(self.Connections) do
			Creator.RemoveSignal(Connection)
		end

		table.clear(self.Connections)
		table.clear(self.Updates)
		table.clear(self.Clicks)
		table.clear(self.Entries)
		table.clear(self.Lookup)
	end

	Handler.AddHumanoid = Handler.Add
	Handler.ResetCamera = Handler.Reset
	Handler.SetOrbit = Handler.SetView
	Handler.GetOrbit = Handler.GetView
	Handler.SetLighting = Handler.SetLight
	Handler.SetCameraCFrame = Handler.SetCFrame

	function Element:New(Idx, Config)
		if type(Idx) == "table" and Config == nil then
			Config = Idx
			Idx = nil
		end

		Config = Config or {}

		local Height = Config.Height or 180
		local Titleless = Config.Title == nil and Config.Description == nil
		local Host = Components.Element(
			Config.Title or "",
			Config.Description,
			self.Container,
			false,
			Config.Icons or Config.Icon,
			Config
		)

		local Padding = Host.LabelHolder:FindFirstChildOfClass("UIPadding")

		Host.TitleLabel.Visible = not Titleless and Config.Title ~= ""

		if Titleless and Padding then
			Padding.PaddingTop = UDim.new(0, 5)
			Padding.PaddingBottom = UDim.new(0, 8)
		end

		local Content = Below(Host, Height)
		local View = New("ViewportFrame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = Config.Transparency or 0.9,
			Parent = Content,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(Config.Corner or 4),
		})

		if Config.Background then
			Creator.OverrideTag(View, {})
			View.BackgroundColor3 = Config.Background
		end

		local ViewportHandler = Handler.New(View, Config, { ScrollFrame = self.ScrollFrame })
		local Forwarded = {}

		local Viewport = setmetatable({
			Type = "Viewport",
			Frame = Host.Frame,
			ViewportFrame = View,
			Handler = ViewportHandler,
		}, {
			__index = function(_, Key)
				local Value = ViewportHandler[Key]

				if type(Value) ~= "function" then
					return Value
				end

				local Wrapper = Forwarded[Key]

				if not Wrapper then
					Wrapper = function(_, ...)
						return Value(ViewportHandler, ...)
					end

					Forwarded[Key] = Wrapper
				end

				return Wrapper
			end,
		})

		function Viewport:SetTitle(Text)
			Host:SetTitle(Text)
			Host.TitleLabel.Visible = Text ~= nil and Text ~= ""
		end

		function Viewport:SetDesc(Text)
			Host:SetDesc(Text)
		end

		function Viewport:SetHeight(Value)
			Height = Value
			Content.Size = UDim2.new(1, 0, 0, Value)
			Content.Parent.Size = UDim2.new(1, 8, 0, Value + 8)
		end

		function Viewport:Destroy()
			ViewportHandler:Destroy()
			Host:Destroy()

			if Idx ~= nil and Library.Options[Idx] == Viewport then
				Library.Options[Idx] = nil
			end
		end

		if Config.Model ~= nil then
			task.spawn(function()
				ViewportHandler:Add(Config.Model, { Focus = true })
			end)
		end

		for _, Model in ipairs(Config.Models or {}) do
			task.spawn(function()
				ViewportHandler:Add(Model, { Focus = "All", Keep = true })
			end)
		end

		if Config.Setup then
			local Success, Error = pcall(Config.Setup, ViewportHandler, Viewport)

			if not Success then
				warn(`Fluent:Viewport: Setup callback failed: {Error}`)
			end
		end

		if Idx ~= nil then
			Library.Options[Idx] = Viewport
		end

		return Viewport
	end

	return Element
end)()

ElementsTable.Slider = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Slider"
	local VariantTable = {}

	local New = Creator.New

	local function CreateBubble(Options)
		local Bubble = {}
		local Shown = false
		local Token = 0
		local Follow = nil
		local Lean = 0
		local LastX = nil
		local Tail = 5
		local Lift = 6

		local Scale = New("UIScale", { Scale = 0.8 })
		local Label = New("TextLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
			TextSize = 13,
			ZIndex = 202,
			ThemeTag = {
				TextColor3 = "OnAccent",
			},
		})
		local Tip = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0.5, 0, 1, -2),
			Size = UDim2.fromOffset(10, 10),
			Rotation = 45,
			ZIndex = 201,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(2),
		})
		local Frame = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 1),
			Size = UDim2.fromOffset(38, 28),
			Visible = false,
			Active = false,
			ZIndex = 200,
			Parent = Options.Library.GUI,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(14),
			Scale,
			Tip,
			Label,
		})

		local function IsReachable()
			local Anchor = Options.Anchor
			local Object = Anchor

			while Object do
				if Object:IsA("GuiObject") and not Object.Visible then
					return false
				end

				if Object:IsA("ScreenGui") then
					if not Object.Enabled then
						return false
					end

					break
				end

				Object = Object.Parent
			end

			if not Object or Options.Library.DialogOpen then
				return false
			end

			local Scroller = Options.ScrollFrame

			if Scroller then
				local Y = Anchor.AbsolutePosition.Y + Anchor.AbsoluteSize.Y / 2

				if Y < Scroller.AbsolutePosition.Y or Y > Scroller.AbsolutePosition.Y + Scroller.AbsoluteSize.Y then
					return false
				end
			end

			return true
		end

		local function Place(Offset)
			local Anchor = Options.Anchor
			local GUI = Options.Library.GUI
			local Origin = GUI.AbsolutePosition
			local Half = Frame.AbsoluteSize.X / 2 + 4
			local X = Anchor.AbsolutePosition.X - Origin.X + Anchor.AbsoluteSize.X / 2
			local Y = Anchor.AbsolutePosition.Y - Origin.Y - Tail - Lift + (Offset or 0)

			return UDim2.fromOffset(
				math.floor(math.clamp(X, Half, math.max(GUI.AbsoluteSize.X - Half, Half))),
				math.floor(Y)
			)
		end

		local function Tint(Value, Time)
			Glide(Frame, Time, { BackgroundTransparency = Value })
			Glide(Tip, Time, { BackgroundTransparency = Value })
			Glide(Label, Time, { TextTransparency = Value })
		end

		local function Vanish()
			if Follow then
				Follow:Disconnect()
				Follow = nil
			end

			Frame.Visible = false
			Frame.Rotation = 0
			Lean = 0
			LastX = nil
		end

		function Bubble:Refresh()
			Label.Text = Options.Text()
			Frame.Size = UDim2.fromOffset(math.max(38, TextWidth(Label.Text, 13) + 24), 28)
		end

		function Bubble:Show()
			Token = Token + 1

			if not IsReachable() then
				return
			end

			Bubble:Refresh()

			if Shown then
				return
			end

			Shown = true
			Lean = 0
			LastX = nil
			Frame.Visible = true
			Frame.Rotation = 0
			Frame.Position = Place(8)
			Scale.Scale = 0.7
			Frame.BackgroundTransparency = 1
			Tip.BackgroundTransparency = 1
			Label.TextTransparency = 1

			Glide(Scale, 0.32, { Scale = 1 }, Enum.EasingStyle.Back)
			Tint(0, 0.16)

			local Elapsed = 0

			if Follow then
				Follow:Disconnect()
			end

			Follow = RunService.RenderStepped:Connect(function(Delta)
				if not IsReachable() then
					Shown = false
					Vanish()
					return
				end

				Delta = math.max(Delta or 0.016, 0.001)
				Elapsed = math.min(Elapsed + Delta / 0.25, 1)

				local X = Options.Anchor.AbsolutePosition.X

				if LastX then
					local Target = math.clamp((X - LastX) / Delta * 0.012, -14, 14)

					Lean += (Target - Lean) * math.min(Delta * 16, 1)
				end

				LastX = X
				Frame.Rotation = Lean
				Frame.Position = Place(8 * (1 - Elapsed) ^ 3)
			end)
		end

		function Bubble:Hide()
			if not Shown then
				return
			end

			Token = Token + 1
			Shown = false

			local Current = Token

			Glide(Scale, 0.16, { Scale = 0.8 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
			Tint(1, 0.14)

			task.delay(0.17, function()
				if Current == Token and not Shown then
					Vanish()
				end
			end)
		end

		function Bubble:Destroy()
			Token = Token + 1
			Shown = false
			Vanish()
			Frame:Destroy()
		end

		return Bubble
	end

	local function SampleColor(Sequence, Time)
		local Points = Sequence.Keypoints

		for Index = 1, #Points - 1 do
			local From, To = Points[Index], Points[Index + 1]

			if Time <= To.Time then
				local Range = To.Time - From.Time
				local Alpha = Range > 0 and math.clamp((Time - From.Time) / Range, 0, 1) or 0

				return From.Value:Lerp(To.Value, Alpha)
			end
		end

		return Points[#Points].Value
	end

	local function Track(Parent, Options)
		local IdleWidth = Options.Idle.X.Offset
		local Inset = Options.Inset or IdleWidth / 2

		local function Grow(Size)
			if Size.X.Offset <= 0 then
				return Size
			end

			return Size + UDim2.fromOffset(4, 4)
		end

		local Thumb = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = Options.Idle,
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 2,
		}, {
			Corner(),
			New("UIStroke", {
				Transparency = 0.88,
				Color = Color3.new(0, 0, 0),
			}),
		})

		if Options.AccentThumb then
			Creator.OverrideTag(Thumb, { BackgroundColor3 = "Accent" })
		end

		local Shadow = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(0, 1),
			Size = Grow(Options.Idle),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.78,
		}, {
			Corner(),
		})
		local Knob = New("Frame", {
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			ZIndex = 3,
		}, {
			Shadow,
			Thumb,
		})
		local Rail = New("Frame", {
			Position = UDim2.fromOffset(Inset, 0),
			Size = UDim2.new(1, -Inset * 2, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 3,
		}, {
			Knob,
		})
		local Fill = New("Frame", {
			Size = UDim2.new(0, Inset, 1, 0),
			Visible = Options.Fill == true,
			ZIndex = 2,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
		})
		local Line = New("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.new(1, 0, 0, Options.Thickness),
			BackgroundTransparency = 0.88,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(),
			Fill,
		})

		if Options.Alpha then
			Creator.OverrideTag(Line, {})
			Line.BackgroundTransparency = 1
			Fill.Visible = false

			New("ImageLabel", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Image = "rbxassetid://98211832714760",
				ImageTransparency = 0.45,
				ScaleType = Enum.ScaleType.Tile,
				TileSize = UDim2.fromOffset(Options.Thickness * 2, Options.Thickness * 2),
				Parent = Line,
			}, {
				Corner(),
			})

			local Shade = {
				Size = UDim2.fromScale(1, 1),
				Parent = Line,
			}

			if typeof(Options.Color) == "Color3" then
				Shade.BackgroundColor3 = Options.Color
			else
				Shade.ThemeTag = {
					BackgroundColor3 = Options.ColorTag or "Accent",
				}
			end

			New("Frame", Shade, {
				Corner(),
				New("UIGradient", {
					Transparency = Options.Invert and NumberSequence.new(1, 0) or NumberSequence.new(0, 1),
				}),
			})

			New("Frame", {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Parent = Line,
			}, {
				Corner(),
				New("UIStroke", {
					Transparency = 0.82,
					ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
					ThemeTag = {
						Color = "Text",
					},
				}),
			})
		end

		local Reveal = nil

		if Options.Gradient then
			Creator.OverrideTag(Line, {})
			Line.BackgroundColor3 = Color3.new(1, 1, 1)
			Line.BackgroundTransparency = 0.72

			New("UIGradient", {
				Color = Options.Gradient,
				Parent = Line,
			})

			Creator.OverrideTag(Fill, {})
			Fill.BackgroundColor3 = Color3.new(1, 1, 1)
			Reveal = New("UIGradient", {
				Color = Options.Gradient,
				Parent = Fill,
			})
		end

		local function Uncover(Fraction)
			local Width = Line.AbsoluteSize.X
			local Covered = Fraction

			if Width > 0 then
				Covered = math.clamp((Fraction * (Width - Inset * 2) + Inset) / Width, 0, 1)
			end

			local Points = {}

			for Index = 0, 12 do
				local Time = Index / 12

				table.insert(Points, ColorSequenceKeypoint.new(Time, SampleColor(Options.Gradient, Time * Covered)))
			end

			Reveal.Color = ColorSequence.new(Points)
		end

		local Hitbox = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, 24, 0, 40),
			BackgroundTransparency = 1,
			ZIndex = 6,
		})

		New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Parent = Parent,
		}, {
			Line,
			Rail,
			Hitbox,
		})

		local Shapes = {
			Idle = Options.Idle,
			Hover = Options.Hover or Options.Idle,
			Active = Options.Active,
		}

		return {
			Hitbox = Hitbox,
			Rail = Rail,
			Anchor = Thumb,
			Render = function(Fraction, Instant)
				local Position = UDim2.fromScale(Fraction, 0.5)
				local Size = UDim2.new(Fraction, Inset - Inset * 2 * Fraction, 1, 0)
				local Time = 0.12

				if Reveal then
					Uncover(Fraction)
				end

				if Instant then
					Knob.Position = Position
					Fill.Size = Size
				else
					Glide(Knob, Time, { Position = Position }, Enum.EasingStyle.Quad)
					Glide(Fill, Time, { Size = Size }, Enum.EasingStyle.Quad)
				end
			end,
			SetShape = function(Name)
				local Size = Shapes[Name]

				Glide(Thumb, 0.18, { Size = Size })
				Glide(Shadow, 0.18, { Size = Grow(Size) })
			end,
		}
	end

	local function WithBox(View, Box)
		local Render = View.Render

		View.Input = Box
		View.Render = function(Fraction, _, Instant)
			Render(Fraction, Instant)
		end

		return View
	end

	local function ValueBox(Parent, Width, Solid)
		local Stroke = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 1,
			ThemeTag = {
				Color = "Accent",
			},
		})
		local Box = New("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.fromScale(1, 0.5),
			Size = UDim2.fromOffset(Width, 26),
			BackgroundTransparency = Solid and 0.93 or 1,
			FontFace = Typeface(),
			TextSize = 12,
			TextXAlignment = Solid and Enum.TextXAlignment.Center or Enum.TextXAlignment.Right,
			ClipsDescendants = true,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "Text",
				TextColor3 = Solid and "Text" or "SubText",
			},
		}, {
			Corner(7),
			Stroke,
			New("UIPadding", {
				PaddingLeft = UDim.new(0, 5),
				PaddingRight = UDim.new(0, 5),
			}),
		})

		Box.Focused:Connect(function()
			Stroke.Transparency = 0.2
			Glide(Box, 0.18, { BackgroundTransparency = 0.9 })
		end)
		Box.FocusLost:Connect(function()
			Stroke.Transparency = 1
			Glide(Box, 0.18, { BackgroundTransparency = Solid and 0.93 or 1 })
		end)

		return Box
	end

	local function ValueText(Parent, Position, Width, Height)
		local Box = ValueBox(Parent, Width, false)

		Box.Position = Position
		Box.Size = UDim2.fromOffset(Width, Height or 22)

		return Box
	end

	local function Area(Parent, Position, Size)
		return New("Frame", {
			Position = Position,
			Size = Size,
			BackgroundTransparency = 1,
			Parent = Parent,
		})
	end

	local function PillTrack(Parent, Options)
		local Merged = {
			Thickness = 4,
			Fill = true,
			Idle = UDim2.fromOffset(22, 14),
			Active = UDim2.fromOffset(28, 15),
		}

		for Key, Value in pairs(Options or {}) do
			Merged[Key] = Value
		end

		return Track(Parent, Merged)
	end

	local function MaxText(Config)
		local Suffix = Config.Suffix or ""
		local Digits = math.max(Config.Rounding or 0, 0)
		local Widest = 0

		for _, Value in ipairs({ Config.Min, Config.Max }) do
			local Text = string.format("%." .. Digits .. "f", Value) .. Suffix

			Widest = math.max(Widest, TextWidth(Text, 12))
		end

		return Widest
	end

	local function Fit(Config, Padding, Minimum, Maximum)
		return math.clamp(MaxText(Config) + Padding, Minimum, Maximum)
	end

	VariantTable.Pill = function(Context)
		local Host = Context.Element
		local Width = Fit(Context.Config, 14, 48, 90)

		Reserve(Host, 130 + Width)

		local Frame = Holder(Host, 130 + Width, 24)

		return WithBox(
			PillTrack(Area(Frame, UDim2.fromOffset(0, 0), UDim2.new(0, 120, 1, 0))),
			ValueText(Frame, UDim2.fromScale(1, 0.5), Width)
		)
	end

	VariantTable.Alpha = function(Context)
		local Host = Context.Element
		local Config = Context.Config
		local Width = Fit(Config, 14, 48, 90)

		Reserve(Host, 130 + Width)

		local Frame = Holder(Host, 130 + Width, 24)

		return WithBox(
			PillTrack(Area(Frame, UDim2.fromOffset(0, 0), UDim2.new(0, 120, 1, 0)), {
				Thickness = 10,
				Alpha = true,
				Color = Config.Color,
				ColorTag = Config.ColorTag,
				Invert = Config.Invert,
			}),
			ValueText(Frame, UDim2.fromScale(1, 0.5), Width)
		)
	end

	VariantTable.Bubble = function(Context)
		local View = VariantTable.Pill(Context)

		View.Bubble = true

		return View
	end

	VariantTable.Input = function(Context)
		local Host = Context.Element
		local Width = Fit(Context.Config, 18, 48, 90)

		Reserve(Host, 142 + Width)

		local Frame = Holder(Host, 142 + Width, 26)

		return WithBox(
			PillTrack(Area(Frame, UDim2.fromOffset(0, 0), UDim2.new(0, 130, 1, 0)), {
				Active = UDim2.fromOffset(25, 16),
			}),
			ValueBox(Frame, Width, true)
		)
	end

	local function Glyph(Parent, Position, Icon)
		local Image = New("ImageLabel", {
			Image = "rbxassetid://79774394584270",
			AnchorPoint = Vector2.new(0, 0.5),
			Position = Position,
			Size = UDim2.fromOffset(13, 13),
			Parent = Parent,
			ThemeTag = {
				ImageColor3 = "SubText",
			},
		})

		if Icon then
			IconService.Apply(Image, Icon)
		end

		return Image
	end

	VariantTable.Labeled = function(Context)
		local Host = Context.Element
		local Config = Context.Config
		local Row = Below(Host, 22)
		local Caption = Config.Label or "Value"
		local Left = math.clamp(TextWidth(Caption, 11) + 24, 52, 120)

		Glyph(Row, UDim2.new(0, 0, 0.5, 0), Config.Glyph)

		New("TextLabel", {
			Position = UDim2.fromOffset(18, 0),
			Size = UDim2.new(0, Left - 18, 1, 0),
			Text = Caption,
			FontFace = Typeface(),
			TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = Row,
			ThemeTag = {
				TextColor3 = "SubText",
			},
		})

		return WithBox(
			PillTrack(Area(Row, UDim2.fromOffset(Left + 10, 0), UDim2.new(1, -(Left + 62), 1, 0)), {
				Active = UDim2.fromOffset(28, 15),
			}),
			ValueText(Row, UDim2.fromScale(1, 0.5), 44)
		)
	end

	VariantTable.Inline = function(Context)
		local Host = Context.Element

		Compact(Host)
		Host.LabelHolder.Size = UDim2.fromOffset(92, 0)
		Host.TitleLabel.TextSize = 12
		Host.TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
		Creator.OverrideTag(Host.TitleLabel, { TextColor3 = "SubText" })

		return WithBox(
			PillTrack(Area(Host.Frame, UDim2.new(0, 110 + Host.IconOffset, 0.5, -9), UDim2.new(1, -(174 + Host.IconOffset), 0, 18)), {
				Active = UDim2.fromOffset(28, 15),
			}),
			ValueText(Host.Frame, UDim2.new(1, -10, 0.5, 0), 46, 20)
		)
	end

	VariantTable.Stat = function(Context)
		local Host = Context.Element
		local Config = Context.Config
		local Row = Below(Host, 24)
		local Width = math.clamp(MaxText(Config) + 20, 74, 130)
		local Box = ValueText(Row, UDim2.fromScale(1, 0.5), Width, 24)

		Box.FontFace = Typeface(Enum.FontWeight.Bold)
		Box.TextSize = 14
		Creator.OverrideTag(Box, { TextColor3 = "Text", BackgroundColor3 = "Text" })

		local View = WithBox(
			PillTrack(Area(Row, UDim2.fromOffset(0, 0), UDim2.new(1, -(Width + 14), 1, 0)), {
				Active = UDim2.fromOffset(26, 15),
			}),
			Box
		)

		if Config.ResetText ~= false then
			local Text = Config.ResetText or "Reset"
			local Size = TextWidth(Text, 11) + 20

			Host.TitleLabel.Size = UDim2.new(1, -(Size + 12), 0, 14)
			Host.TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd
			Host.DescLabel.Size = UDim2.new(1, -(Size + 12), 0, 14)

			local Button = New("TextButton", {
				AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -10, 0, 9),
				Size = UDim2.fromOffset(Size, 24),
				BackgroundTransparency = 0.92,
				Text = Text,
				FontFace = Typeface(Enum.FontWeight.SemiBold),
				TextSize = 11,
				Parent = Host.Frame,
				ThemeTag = {
					BackgroundColor3 = "Text",
					TextColor3 = "SubText",
				},
			}, {
				Corner(7),
			})

			HoverGate.Bind(Button, function()
				Glide(Button, 0.18, { BackgroundTransparency = 0.86 })
			end, function()
				Glide(Button, 0.18, { BackgroundTransparency = 0.92 })
			end)

			View.Action = Button
		end

		return View
	end

	local function BuildColors(Colors)
		if type(Colors) == "table" and #Colors > 1 then
			local Points = {}

			for Index, Color in ipairs(Colors) do
				table.insert(Points, ColorSequenceKeypoint.new((Index - 1) / (#Colors - 1), Color))
			end

			Colors = ColorSequence.new(Points)
		elseif typeof(Colors) ~= "ColorSequence" then
			local Points = {}
			local Rainbow = {
				"#ff453a", "#ff9f0a", "#ffd60a", "#32d74b", "#64d2ff", "#5e5ce6", "#bf5af2", "#ff453a",
			}

			for Index, Hex in ipairs(Rainbow) do
				table.insert(Points, ColorSequenceKeypoint.new((Index - 1) / (#Rainbow - 1), Color3.fromHex(Hex)))
			end

			Colors = ColorSequence.new(Points)
		end

		return Colors
	end

	VariantTable.Gradient = function(Context)
		local Host = Context.Element
		local Colors = BuildColors(Context.Config.Colors)
		local Row = Below(Host, 20)

		return WithBox(
			PillTrack(Area(Row, UDim2.fromOffset(0, 0), UDim2.new(1, -50, 1, 0)), {
				Thickness = 5,
				Gradient = Colors,
				Active = UDim2.fromOffset(28, 14),
			}),
			ValueText(Row, UDim2.fromScale(1, 0.5), 42)
		)
	end

	VariantTable.Accent = function(Context)
		local Host = Context.Element

		Reserve(Host, 170)

		local Frame = Holder(Host, 170, 20)

		return WithBox(
			Track(Area(Frame, UDim2.fromOffset(0, 0), UDim2.new(0, 120, 1, 0)), {
				Thickness = 4,
				Fill = true,
				AccentThumb = true,
				Idle = UDim2.fromOffset(14, 14),
				Hover = UDim2.fromOffset(16, 16),
				Active = UDim2.fromOffset(18, 18),
			}),
			ValueText(Frame, UDim2.fromScale(1, 0.5), 44)
		)
	end

	VariantTable.Compact = function(Context)
		local Host = Context.Element

		Compact(Host)
		Reserve(Host, 150)

		local Frame = Holder(Host, 150, 18)
		local Area = New("Frame", {
			Size = UDim2.new(0, 100, 1, 0),
			BackgroundTransparency = 1,
			Parent = Frame,
		})

		return WithBox(
			Track(Area, {
				Thickness = 3,
				Fill = true,
				Idle = UDim2.fromOffset(12, 12),
				Hover = UDim2.fromOffset(14, 14),
				Active = UDim2.fromOffset(16, 16),
			}),
			ValueText(Frame, UDim2.fromScale(1, 0.5), 44, 20)
		)
	end

	local WideStyles = {
		Default = function()
			return {
				Thickness = 4,
				Fill = true,
				Idle = UDim2.fromOffset(22, 14),
				Active = UDim2.fromOffset(28, 16),
			}
		end,
		Alpha = function(Config)
			return {
				Thickness = 10,
				Alpha = true,
				Color = Config.Color,
				ColorTag = Config.ColorTag,
				Invert = Config.Invert,
				Idle = UDim2.fromOffset(22, 14),
				Active = UDim2.fromOffset(28, 16),
				Height = 24,
			}
		end,
		Accent = function()
			return {
				Thickness = 4,
				Fill = true,
				AccentThumb = true,
				Idle = UDim2.fromOffset(14, 14),
				Hover = UDim2.fromOffset(16, 16),
				Active = UDim2.fromOffset(18, 18),
			}
		end,
		Compact = function()
			return {
				Thickness = 3,
				Fill = true,
				Idle = UDim2.fromOffset(12, 12),
				Hover = UDim2.fromOffset(14, 14),
				Active = UDim2.fromOffset(16, 16),
				Shrink = true,
			}
		end,
		Input = function()
			return {
				Thickness = 4,
				Fill = true,
				Idle = UDim2.fromOffset(22, 14),
				Active = UDim2.fromOffset(25, 16),
				Solid = true,
			}
		end,
	}

	WideStyles.Pill = WideStyles.Default
	WideStyles.Bubble = WideStyles.Default
	WideStyles.Labeled = WideStyles.Default
	WideStyles.Inline = WideStyles.Default

	local function Widen(Context, Name)
		local Host = Context.Element
		local Style = WideStyles[Name](Context.Config)
		local Height = Style.Height or 20

		if Style.Shrink then
			Compact(Host)
		end

		Host.TitleLabel.Size = UDim2.new(1, -80, 0, 14)
		Host.TitleLabel.TextTruncate = Enum.TextTruncate.AtEnd

		local Area = Below(Host, Height)
		local Box

		if Style.Solid then
			Box = ValueBox(Host.Frame, 70, true)
			Box.Position = UDim2.new(1, -10, 0, 20)
			Box.Size = UDim2.fromOffset(70, 18)
		else
			Box = ValueText(Host.Frame, UDim2.new(1, -10, 0, 20), 70, 18)
		end

		Style.Height = nil
		Style.Solid = nil
		Style.Shrink = nil

		local View = WithBox(Track(Area, Style), Box)

		View.Bubble = string.sub(Name, -6) == "Bubble"

		return View
	end

	VariantTable.Default = function(Context)
		local Host = Context.Element

		Reserve(Host, 196)

		local IdleSize = UDim2.fromOffset(14, 22)
		local ActiveSize = UDim2.fromOffset(15, 28)

		local function Grow(Size)
			return Size + UDim2.fromOffset(4, 4)
		end

		local Shadow = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(0, 1),
			Size = Grow(IdleSize),
			BackgroundColor3 = Color3.new(0, 0, 0),
			BackgroundTransparency = 0.78,
		}, {
			Corner(),
		})
		local Thumb = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = IdleSize,
			BackgroundColor3 = Color3.new(1, 1, 1),
			ZIndex = 2,
		}, {
			Corner(),
			New("UIStroke", {
				Transparency = 0.88,
				Color = Color3.new(0, 0, 0),
			}),
		})
		local Knob = New("Frame", {
			Position = UDim2.fromScale(0, 0.5),
			Size = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 1,
			ZIndex = 2,
		}, {
			Shadow,
			Thumb,
		})
		local Rail = New("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.fromOffset(7, 0),
			Size = UDim2.new(1, -14, 1, 0),
			ZIndex = 2,
		}, {
			Knob,
		})
		local Fill = New("Frame", {
			Size = UDim2.new(0, 7, 1, 0),
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
			New("UIGradient", {
				Transparency = NumberSequence.new(0.55, 0),
			}),
		})
		local Display = New("TextBox", {
			FontFace = Typeface(),
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Center,
			BackgroundTransparency = 0.82,
			ClipsDescendants = true,
			Size = UDim2.fromOffset(36, 22),
			Position = UDim2.new(0, -12, 0.5, 0),
			AnchorPoint = Vector2.new(1, 0.5),
			ThemeTag = {
				TextColor3 = "Text",
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
		})
		local Outline = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 0.55,
			Parent = Display,
			ThemeTag = {
				Color = "Accent",
			},
		})

		local function Resize()
			local Width = math.clamp(TextWidth(Display.Text, 12) + 18, 36, 76)

			Display.Size = UDim2.fromOffset(Width, 22)
		end

		Display:GetPropertyChangedSignal("Text"):Connect(Resize)
		Display.Focused:Connect(function()
			Outline.Transparency = 0
			Glide(Display, 0.18, { BackgroundTransparency = 0.7 })
		end)
		Display.FocusLost:Connect(function()
			Outline.Transparency = 0.55
			Glide(Display, 0.18, { BackgroundTransparency = 0.82 })
		end)

		local Hitbox = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.new(1, 20, 0, 44),
			BackgroundTransparency = 1,
			ZIndex = 3,
		})

		New("Frame", {
			Size = UDim2.new(0, 142, 0, 6),
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -12, 0.5, 0),
			BackgroundTransparency = 0.6,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = "SliderRail",
			},
		}, {
			Corner(),
			Display,
			Fill,
			Rail,
			Hitbox,
		})

		local Shapes = {
			Idle = IdleSize,
			Hover = IdleSize,
			Active = ActiveSize,
		}

		return {
			Hitbox = Hitbox,
			Rail = Rail,
			Anchor = Thumb,
			Input = Display,
			Render = function(Fraction, _, Instant)
				local Position = UDim2.fromScale(Fraction, 0.5)
				local Size = UDim2.new(Fraction, 7 - 14 * Fraction, 1, 0)

				if Instant then
					Knob.Position = Position
					Fill.Size = Size
				else
					Glide(Knob, 0.12, { Position = Position }, Enum.EasingStyle.Quad)
					Glide(Fill, 0.12, { Size = Size }, Enum.EasingStyle.Quad)
				end
			end,
			SetShape = function(Name)
				local Shape = Shapes[Name]

				Glide(Thumb, 0.18, { Size = Shape })
				Glide(Shadow, 0.18, { Size = Grow(Shape) })
			end,
		}
	end

	for _, Name in ipairs({ "Default", "Alpha", "Input", "Labeled", "Inline", "Stat", "Gradient", "Accent", "Compact" }) do
		local Base = VariantTable[Name]

		if Base then
			VariantTable[Name .. "Bubble"] = function(Context)
				local View = Base(Context)

				View.Bubble = View.Anchor ~= nil

				return View
			end

			if WideStyles[Name] then
				WideStyles[Name .. "Bubble"] = WideStyles[Name]
			end
		end
	end

	function Element:New(Idx, Config)
		local Library = self.Library
		local ScrollFrame = self.ScrollFrame
		assert(Config.Title, "Slider - Missing Title.")
		assert(Config.Default, "Slider - Missing default value.")
		assert(Config.Min, "Slider - Missing minimum value.")
		assert(Config.Max, "Slider - Missing maximum value.")
		assert(Config.Rounding, "Slider - Missing rounding value.")

		local Slider = {
			Value = nil,
			Min = Config.Min,
			Max = Config.Max,
			Rounding = Config.Rounding,
			AutoSensitivity = Config.AutoSensitivity == true,
			Suffix = Config.Suffix or "",
			Callback = Config.Callback or function(Value) end,
			Type = "Slider",
		}

		local SliderFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Slider", Config.Variant)

		if Config.Wide == true and WideStyles[Variant] then
			Builder = function(Context)
				return Widen(Context, Variant)
			end
		end

		local View = Builder({
			Element = SliderFrame,
			Config = Config,
		})

		Slider.Variant = Variant
		Slider.SetTitle = SliderFrame.SetTitle
		Slider.SetDesc = SliderFrame.SetDesc

		local Bubble = nil
		local Hovering = false
		local StartFraction = 0
		local Travelled = 0
		local LastTravel = 0
		local LastClock = 0

		local function GetFraction()
			local Range = Slider.Max - Slider.Min

			if Range == 0 then
				return 0
			end

			return math.clamp((Slider.Value - Slider.Min) / Range, 0, 1)
		end

		local function Parse(Text)
			local Cleaned = string.gsub(string.gsub(Text, ",", "."), "[^%d%.%-]", "")
			local Number = tonumber(Cleaned)

			if Number and Number == Number then
				Slider:SetValue(Number)
			end
		end

		local function Display()
			return tostring(Slider.Value) .. Slider.Suffix
		end

		local function Mirror()
			if View.Input and not View.Input:IsFocused() then
				View.Input.Text = Display()
			end
		end

		if View.Bubble then
			Bubble = CreateBubble({
				Library = Library,
				Anchor = View.Anchor,
				ScrollFrame = ScrollFrame,
				Text = Display,
			})
		end

		if View.Input then
			Creator.AddSignal(View.Input.Focused, function()
				View.Input.Text = tostring(Slider.Value)

				task.defer(function()
					if View.Input:IsFocused() then
						View.Input.CursorPosition = #View.Input.Text + 1
						View.Input.SelectionStart = 1
					end
				end)
			end)
			Creator.AddSignal(View.Input.FocusLost, function()
				Parse(View.Input.Text)
				View.Input.Text = Display()
			end)
		end

		if View.Action then
			Creator.AddSignal(View.Action.MouseButton1Click, function()
				Slider:SetValue(Config.Default)
			end)
		end

		local function SetShape(Name)
			if View.SetShape then
				View.SetShape(Name)
			end
		end

		local function IsTouchOnly()
			return UserInputService.TouchEnabled and not UserInputService.MouseEnabled
		end

		Guard.Slider(View.Hitbox, {
			Owner = View.Rail,
			Freeze = { ScrollFrame },
			Filter = function()
				return not Library.DialogOpen
			end,
			Pressed = function()
				SetShape("Hover")
			end,
			Began = function()
				StartFraction = GetFraction()
				Travelled = 0
				LastTravel = 0
				LastClock = os.clock()
				SetShape("Active")

				if Bubble then
					Bubble:Show()
				end
			end,
			Update = function(Travel)
				local Width = math.max(View.Rail.AbsoluteSize.X, 1)

				if Slider.AutoSensitivity then
					local Now = os.clock()
					local Delta = Travel - LastTravel
					local Elapsed = math.max(Now - LastClock, 1 / 240)
					local Steps = math.max((Slider.Max - Slider.Min) * 10 ^ Slider.Rounding, 1)
					local Fine = math.clamp(Width / Steps, 0.12, 1)
					local Speed = math.clamp(math.abs(Delta) / Elapsed / (Width * 1.5), 0, 1)

					Travelled += Delta * (Fine + (1 - Fine) * Speed)
					LastTravel = Travel
					LastClock = Now
				else
					Travelled = Travel
				end

				local Fraction = math.clamp(StartFraction + Travelled / Width, 0, 1)
				local Value = Library:Round(Slider.Min + (Slider.Max - Slider.Min) * Fraction, Slider.Rounding)

				if Value ~= Slider.Value then
					Slider:SetValue(Value)
				end
			end,
			Ended = function()
				SetShape(Hovering and "Hover" or "Idle")

				if Bubble then
					Bubble:Hide()
				end
			end,
		})

		HoverGate.Bind(View.Hitbox, function()
			if IsTouchOnly() then
				return
			end

			Hovering = true

			if not Guard.Current() then
				SetShape("Hover")
			end
		end, function()
			Hovering = false

			if not Guard.Current() then
				SetShape("Idle")
			end
		end)

		function Slider:OnChanged(Func)
			Slider.Changed = Func
			Func(Slider.Value)
		end

		function Slider:SetValue(Value)
			Value = tonumber(Value)

			if not Value then
				return
			end

			local First = Slider.Value == nil

			Slider.Value = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Rounding)
			View.Render(GetFraction(), Display(), First)
			Mirror()

			if Bubble then
				Bubble:Refresh()
			end

			Library:SafeCallback(Slider.Callback, Slider.Value)
			Library:SafeCallback(Slider.Changed, Slider.Value)
		end

		function Slider:Destroy()
			if Bubble then
				Bubble:Destroy()
			end

			SliderFrame:Destroy()
			Library.Options[Idx] = nil
		end

		if Bubble then
			SliderFrame.Frame.Destroying:Once(function()
				Bubble:Destroy()
			end)
		end

		Slider:SetValue(Config.Default)

		Library.Options[Idx] = Slider
		return Slider
	end

	return Element
end)()

ElementsTable.Toggle = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Toggle"
	local VariantTable = {}

	local New = Creator.New

	local Unit = 22
	local TrackWidth = 40
	local Inset = 3

	VariantTable.Switch = function(Context)
		local Host = Context.Element
		local Pressed, On = false, false
		local RestWidth, PressWidth, KnobHeight = 20, 25, 16

		Reserve(Host, TrackWidth + 6)

		local Knob = New("Frame", {
			Size = UDim2.fromOffset(RestWidth, KnobHeight),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, Inset, 0.5, 0),
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(),
			New("UIStroke", {
				Color = Color3.new(0, 0, 0),
				Transparency = 0.88,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}),
		})
		local Track = New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(TrackWidth, Unit),
			BackgroundTransparency = 0.72,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = "ToggleSlider",
			},
		}, {
			Corner(),
			Knob,
		})

		local function Visual()
			local Width = Pressed and PressWidth or RestWidth
			local X = On and (TrackWidth - Inset - Width) or Inset

			Creator.OverrideTag(Track, { BackgroundColor3 = On and "Accent" or "ToggleSlider" })
			Creator.OverrideTag(Knob, { BackgroundColor3 = On and "OnAccent" or "Text" })
			Glide(Knob, 0.3, {
				Position = UDim2.new(0, X, 0.5, 0),
				Size = UDim2.fromOffset(Width, KnobHeight),
			}, Enum.EasingStyle.Back)
			Glide(Track, 0.22, { BackgroundTransparency = On and 0 or 0.72 })
		end

		local function Release()
			if Pressed then
				Pressed = false
				Visual()
			end
		end

		Creator.AddSignal(Host.Frame.MouseButton1Down, function()
			Pressed = true
			Visual()
		end)
		Creator.AddSignal(Host.Frame.MouseLeave, Release)
		Creator.AddSignal(Host.Frame.MouseButton1Up, Release)

		return {
			Frame = Track,
			Render = function(Value)
				On = Value
				Visual()
			end,
		}
	end

	VariantTable.Simplefield = function(Context)
		local Host = Context.Element

		local KnobSize = 16

		Reserve(Host, TrackWidth + 6)

		local Knob = New("Frame", {
			Size = UDim2.fromOffset(KnobSize, KnobSize),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, Inset, 0.5, 0),
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(),
		})
		local Track = New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(TrackWidth, Unit),
			BackgroundTransparency = 0.72,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = "ToggleSlider",
			},
		}, {
			Corner(),
			Knob,
		})

		return {
			Frame = Track,
			Render = function(Value)
				Creator.OverrideTag(Track, { BackgroundColor3 = Value and "Accent" or "ToggleSlider" })
				Creator.OverrideTag(Knob, { BackgroundColor3 = Value and "OnAccent" or "Text" })
				Glide(Knob, 0.2, { Position = UDim2.new(0, Value and (TrackWidth - KnobSize - Inset) or Inset, 0.5, 0) }, Enum.EasingStyle.Back)
				Glide(Track, 0.18, { BackgroundTransparency = Value and 0 or 0.72 })
			end,
		}
	end

	VariantTable.Radio = function(Context)
		local Host = Context.Element

		Reserve(Host, 24)

		local Dot = New("Frame", {
			Size = UDim2.fromOffset(0, 0),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
		})
		local Ring = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Thickness = 1.5,
			Transparency = 0.78,
			ThemeTag = {
				Color = "ToggleSlider",
			},
		})
		local Circle = New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1,
			Parent = Host.Frame,
		}, {
			Corner(),
			Ring,
			Dot,
		})

		return {
			Frame = Circle,
			Render = function(Value)
				Creator.OverrideTag(Ring, { Color = Value and "Accent" or "ToggleSlider" })
				Glide(Dot, 0.22, { Size = UDim2.fromOffset(Value and 10 or 0, Value and 10 or 0) }, Enum.EasingStyle.Back)
				Glide(Ring, 0.15, { Transparency = Value and 0 or 0.78 })
			end,
		}
	end

	local function Tick(Context, Small)
		local Host = Context.Element
		local Size = Unit

		Reserve(Host, Size + 4)

		local Mark = New("ImageLabel", {
			Image = "rbxassetid://83267915504210",
			Size = UDim2.fromOffset(13, 13),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			BackgroundTransparency = 1,
			ImageTransparency = 1,
			ThemeTag = {
				ImageColor3 = "OnAccent",
			},
		})
		local Border

		if Small then
			Border = New("UIStroke", {
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
				Thickness = 1.5,
				Transparency = 0.78,
				ThemeTag = {
					Color = "ToggleSlider",
				},
			})
		end

		local Box = New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(Size, Size),
			BackgroundTransparency = Small and 1 or 0.96,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = "ToggleSlider",
			},
		}, {
			Corner(7),
			Border,
			Mark,
		})

		return {
			Frame = Box,
			Render = function(Value)
				Creator.OverrideTag(Box, { BackgroundColor3 = Value and "Accent" or "ToggleSlider" })

				if Border then
					Creator.OverrideTag(Border, { Color = Value and "Accent" or "ToggleSlider" })
					Glide(Border, 0.15, { Transparency = Value and 0 or 0.78 })
				end

				Glide(Box, 0.15, { BackgroundTransparency = Value and 0 or (Small and 1 or 0.96) })
				Glide(Mark, 0.15, { ImageTransparency = Value and 0 or 1 })
			end,
		}
	end

	VariantTable.Check = function(Context)
		return Tick(Context, true)
	end

	VariantTable.Box = function(Context)
		return Tick(Context, false)
	end

	VariantTable.Pill = function(Context)
		local Host = Context.Element

		Reserve(Host, PillWidth + 6)

		return CreatePill(Host.Frame)
	end

	local function Mount(Host, Width, Height)
		return New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -10, 0.5, 0),
			Size = UDim2.fromOffset(Width, Height),
			BackgroundTransparency = 0.88,
			Parent = Host.Frame,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(),
		})
	end

	VariantTable.Dual = function(Context)
		local Host = Context.Element
		local Pressed, On = false, false
		local Width, Height = 48, 26
		local RestWidth, PressWidth, KnobHeight, Edge = 26, 31, 20, 3
		local LeftCenter = (Width - RestWidth) / 2
		local RightCenter = (Width + RestWidth) / 2

		Reserve(Host, Width + 6)

		local Rim = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 0.9,
			ThemeTag = {
				Color = "Text",
			},
		})
		local Knob = New("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, Edge, 0.5, 0),
			Size = UDim2.fromOffset(RestWidth, KnobHeight),
			ZIndex = 2,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(),
			New("UIStroke", {
				Color = Color3.new(0, 0, 0),
				Transparency = 0.88,
				ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			}),
		})
		local MarkStroke = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Thickness = 1.5,
			Transparency = 0.3,
			ThemeTag = {
				Color = "SubText",
			},
		})
		local Mark = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.new(0, RightCenter, 0.5, 0),
			Size = UDim2.fromOffset(9, 9),
			BackgroundTransparency = 1,
			ThemeTag = {
				BackgroundColor3 = "OnAccent",
			},
		}, {
			Corner(),
			MarkStroke,
		})
		local Track = Mount(Host, Width, Height)

		Rim.Parent = Track
		Mark.Parent = Track
		Knob.Parent = Track

		local function Visual()
			local Current = Pressed and PressWidth or RestWidth
			local X = On and (Width - Edge - Current) or Edge

			Creator.OverrideTag(Track, { BackgroundColor3 = On and "Accent" or "Text" })
			Creator.OverrideTag(Knob, { BackgroundColor3 = On and "OnAccent" or "Text" })
			Creator.OverrideTag(MarkStroke, { Color = On and "OnAccent" or "SubText" })
			Glide(Track, 0.25, { BackgroundTransparency = On and 0 or 0.88 })
			Glide(Rim, 0.25, { Transparency = On and 1 or 0.9 })
			Glide(Knob, 0.34, {
				Position = UDim2.new(0, X, 0.5, 0),
				Size = UDim2.fromOffset(Current, KnobHeight),
			}, Enum.EasingStyle.Back)
			Glide(Mark, 0.34, {
				Position = UDim2.new(0, On and LeftCenter or RightCenter, 0.5, 0),
				Size = On and UDim2.fromOffset(3, 11) or UDim2.fromOffset(9, 9),
				BackgroundTransparency = On and 0.15 or 1,
			}, Enum.EasingStyle.Back)
			Glide(MarkStroke, 0.2, { Transparency = On and 1 or 0.3 })
		end

		local function Release()
			if Pressed then
				Pressed = false
				Visual()
			end
		end

		Creator.AddSignal(Host.Frame.MouseButton1Down, function()
			Pressed = true
			Visual()
		end)
		Creator.AddSignal(Host.Frame.MouseLeave, Release)
		Creator.AddSignal(Host.Frame.MouseButton1Up, Release)

		return {
			Frame = Track,
			Render = function(Value)
				On = Value
				Visual()
			end,
		}
	end

	VariantTable.Glow = function(Context)
		local Host = Context.Element
		local Width, Height, KnobSize, Edge = 44, 24, 16, 4

		Reserve(Host, Width + 10)

		local Halo = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Thickness = 0,
			Transparency = 0.6,
			ThemeTag = {
				Color = "Accent",
			},
		})
		local Rim = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = 0.7,
			ThemeTag = {
				Color = "ToggleSlider",
			},
		})
		local Core = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 0.1,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			Corner(),
		})
		local Knob = New("Frame", {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, Edge, 0.5, 0),
			Size = UDim2.fromOffset(KnobSize, KnobSize),
			ZIndex = 2,
			ThemeTag = {
				BackgroundColor3 = "ToggleSlider",
			},
		}, {
			Corner(),
			Core,
		})
		local Track = Mount(Host, Width, Height)

		Track.BackgroundTransparency = 0.94
		Halo.Parent = Track
		Rim.Parent = Track
		Knob.Parent = Track

		return {
			Frame = Track,
			Render = function(Value)
				Creator.OverrideTag(Track, { BackgroundColor3 = Value and "Accent" or "Text" })
				Creator.OverrideTag(Knob, { BackgroundColor3 = Value and "OnAccent" or "ToggleSlider" })
				Creator.OverrideTag(Rim, { Color = Value and "Accent" or "ToggleSlider" })
				Glide(Track, 0.28, { BackgroundTransparency = Value and 0.55 or 0.94 })
				Glide(Rim, 0.28, { Transparency = Value and 0 or 0.7 })
				Glide(Halo, 0.4, { Thickness = Value and 4 or 0, Transparency = Value and 0.75 or 1 })
				Glide(Knob, 0.34, { Position = UDim2.new(0, Value and (Width - Edge - KnobSize) or Edge, 0.5, 0) }, Enum.EasingStyle.Back)
				Glide(Core, 0.3, { Size = Value and UDim2.fromOffset(6, 6) or UDim2.fromOffset(0, 0) }, Enum.EasingStyle.Back)
			end,
		}
	end

	VariantTable.Default = VariantTable.Switch

	function Element:New(Idx, Config)
		local Library = self.Library
		assert(Config.Title, "Toggle - Missing Title")

		local Toggle = {
			Value = Config.Default or false,
			Callback = Config.Callback or function(Value) end,
			Type = "Toggle",
		}

		local ToggleFrame = Components.Element(Config.Title, Config.Description, self.Container, true, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Toggle", Config.Variant or "Switch")
		local View = Builder({
			Element = ToggleFrame,
			Config = Config,
		})

		Toggle.Variant = Variant
		Toggle.SetTitle = ToggleFrame.SetTitle
		Toggle.SetDesc = ToggleFrame.SetDesc

		function Toggle:OnChanged(Func)
			Toggle.Changed = Func
			Func(Toggle.Value)
		end

		function Toggle:SetValue(Value)
			Value = not not Value
			Toggle.Value = Value
			View.Render(Value)

			Library:SafeCallback(Toggle.Callback, Toggle.Value)
			Library:SafeCallback(Toggle.Changed, Toggle.Value)
		end

		function Toggle:Destroy()
			ToggleFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Creator.AddSignal(ToggleFrame.Frame.MouseButton1Click, function()
			Toggle:SetValue(not Toggle.Value)
		end)

		Toggle:SetValue(Toggle.Value)

		Library.Options[Idx] = Toggle
		return Toggle
	end

	return Element
end)()

ElementsTable.Input = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Input"
	local VariantTable = {}

	local New = Creator.New

	local function CreateField(Parent, Options)
		local IdleFill = Options.IdleFill or 0.93
		local FocusFill = Options.FocusFill or 0.9
		local IdleStroke = Options.IdleStroke or 1
		local Stroke = New("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
			Transparency = IdleStroke,
			ThemeTag = {
				Color = Options.Border or "Accent",
			},
		})
		local Frame = New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.fromScale(1, 0.5),
			Size = UDim2.new(1, 0, 0, Options.Height),
			BackgroundTransparency = IdleFill,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Options.Radius and Corner(Options.Radius) or Corner(),
			Stroke,
		})
		local Left = Options.Left or 10
		local Right = Options.Right or 10
		local Clip = New("Frame", {
			Position = UDim2.fromOffset(Left, 0),
			Size = UDim2.new(1, -(Left + Right), 1, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			ZIndex = 2,
			Parent = Frame,
		})
		local Box = New("TextBox", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			FontFace = Options.Mono and Font.new("rbxasset://fonts/families/RobotoMono.json") or Typeface(Enum.FontWeight.Regular),
			TextSize = Options.TextSize or 12,
			TextXAlignment = Options.Align or Enum.TextXAlignment.Left,
			Parent = Clip,
			ThemeTag = {
				TextColor3 = "Text",
				PlaceholderColor3 = "SubText",
			},
		})

		local Field = { Frame = Frame, Box = Box, Clip = Clip, Stroke = Stroke }
		local Focused, Invalid = false, false

		local function Paint()
			local Color = Options.Border or "Accent"
			local Transparency = IdleStroke

			if Invalid then
				Color, Transparency = "DangerBackground", 0.2
			elseif Focused then
				Color, Transparency = "Accent", Options.FocusStroke or 0.45
			end

			Creator.OverrideTag(Stroke, { Color = Color })
			Glide(Stroke, 0.18, { Transparency = Transparency })
			Glide(Frame, 0.18, { BackgroundTransparency = Focused and FocusFill or IdleFill })

			if Field.Painted then
				Field.Painted(Focused, Invalid)
			end
		end

		local function Scroll()
			if Options.Align then
				return
			end

			local Reveal = Clip.AbsoluteSize.X
			local Cursor = Box.CursorPosition
			local Offset = 0

			if Box:IsFocused() and Cursor > 0 then
				local Width = TextWidth(string.sub(Box.Text, 1, Cursor - 1), Box.TextSize)

				Offset = math.min(0, Reveal - Width - 4)
			end

			Box.Position = UDim2.fromOffset(Offset, 0)
			Box.Size = UDim2.new(1, -Offset, 1, 0)

			if Field.Scrolled then
				Field.Scrolled(Offset)
			end
		end

		function Field.SetInvalid(Value)
			if Invalid ~= Value then
				Invalid = Value
				Paint()
			end
		end

		Box.Focused:Connect(function()
			Focused = true
			Paint()
			Scroll()
		end)
		Box.FocusLost:Connect(function()
			Focused = false
			Paint()
			Scroll()
		end)
		Box:GetPropertyChangedSignal("Text"):Connect(Scroll)
		Box:GetPropertyChangedSignal("CursorPosition"):Connect(Scroll)

		return Field
	end

	local function Slot(Context, Width)
		Reserve(Context.Element, Width)

		return Holder(Context.Element, Width, 30)
	end

	local function View(Field)
		return {
			Box = Field.Box,
			SetInvalid = Field.SetInvalid,
		}
	end

	local function Icon(Parent, Source, Size, Properties, Override)
		Properties = Properties or {}
		Properties.Image = Source
		Properties.AnchorPoint = Properties.AnchorPoint or Vector2.new(0.5, 0.5)
		Properties.Position = Properties.Position or UDim2.fromScale(0.5, 0.5)
		Properties.Size = UDim2.fromOffset(Size, Size)
		Properties.Parent = Parent
		Properties.ThemeTag = {
			ImageColor3 = "SubText",
		}

		local Image = New("ImageLabel", Properties)

		if Override then
			IconService.Apply(Image, Override)
		end

		return Image
	end

	local function Tap(Parent, Properties, Hover)
		Properties.Parent = Parent
		Properties.ZIndex = Properties.ZIndex or 3
		Properties.BackgroundTransparency = Properties.BackgroundTransparency or 1
		Properties.ThemeTag = Properties.ThemeTag or {
			BackgroundColor3 = "Text",
		}

		local Rest = Properties.BackgroundTransparency
		local Button = New("TextButton", Properties, {
			Corner(Hover),
		})

		HoverGate.Bind(Button, function()
			Glide(Button, 0.18, { BackgroundTransparency = Rest - 0.08 })
		end, function()
			Glide(Button, 0.18, { BackgroundTransparency = Rest })
		end)

		return Button
	end

	local function Join(Parent, Side, Width, Fill, Color)
		local function Part(Anchor, Size, Round)
			return New("Frame", {
				AnchorPoint = Vector2.new(Anchor, 0),
				Position = UDim2.fromScale(Anchor, 0),
				Size = Size,
				BackgroundTransparency = Fill,
				BorderSizePixel = 0,
				ThemeTag = {
					BackgroundColor3 = Color,
				},
			}, {
				Round and Corner(8) or nil,
			})
		end

		local Cap = New("Frame", {
			AnchorPoint = Vector2.new(Side, 0),
			Position = UDim2.fromScale(Side, 0),
			Size = UDim2.new(0, 8, 1, 0),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
		}, {
			Part(Side, UDim2.new(0, 16, 1, 0), true),
		})

		return New("Frame", {
			AnchorPoint = Vector2.new(Side, 0),
			Position = UDim2.fromScale(Side, 0),
			Size = UDim2.new(0, Width, 1, 0),
			BackgroundTransparency = 1,
			ZIndex = 2,
			Parent = Parent,
		}, {
			Cap,
			Part(1 - Side, UDim2.new(1, -8, 1, 0), false),
		})
	end

	VariantTable.Default = function(Context)
		local Host = Context.Element

		Reserve(Host, 160)

		local Textbox = Components.Textbox(Host.Frame, true)

		Textbox.Frame.Position = UDim2.new(1, -10, 0.5, 0)
		Textbox.Frame.AnchorPoint = Vector2.new(1, 0.5)
		Textbox.Frame.Size = UDim2.fromOffset(160, 30)

		local Stroke = Textbox.Frame:FindFirstChildOfClass("UIStroke")

		return {
			Box = Textbox.Input,
			SetInvalid = function(Value)
				if Stroke then
					Creator.OverrideTag(Stroke, { Color = Value and "DangerBackground" or "InElementBorder" })
					Stroke.Transparency = Value and 0.2 or 0.5
				end
			end,
		}
	end

	VariantTable.Field = function(Context)
		return View(CreateField(Slot(Context, 170), { Height = 30, Radius = 10, Left = 12, Right = 12 }))
	end

	VariantTable.Search = function(Context)
		Reserve(Context.Element, 190)

		local Slot = Holder(Context.Element, 132, 30)
		local Field = CreateField(Slot, {
			Height = 30,
			Left = 32,
			Right = 30,
			IdleFill = 0.94,
			FocusFill = 0.91,
			IdleStroke = 0.55,
			Border = "InElementBorder",
		})

		Icon(Field.Frame, "rbxassetid://107735907423683", 13, {
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 11, 0.5, 0),
		}, Context.Config.Glyph)

		local Clear = Tap(Field.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -6, 0.5, 0),
			Size = UDim2.fromOffset(18, 18),
			BackgroundTransparency = 0.9,
		})

		Icon(Clear, "rbxassetid://92797399974388", 10)

		local function Sync()
			Clear.Visible = Field.Box.Text ~= ""
		end

		Field.Painted = function(Focused)
			local Wide = Focused or Field.Box.Text ~= ""

			Glide(Slot, 0.34, { Size = UDim2.fromOffset(Wide and 190 or 132, 30) })
		end
		Field.Box:GetPropertyChangedSignal("Text"):Connect(function()
			Sync()

			if not Field.Box:IsFocused() then
				Field.Painted(false)
			end
		end)
		Sync()

		local Result = View(Field)

		Result.Clear = Clear

		return Result
	end

	VariantTable.Underline = function(Context)
		local Field = CreateField(Slot(Context, 150), {
			Height = 28,
			Radius = 1,
			Left = 2,
			Right = 2,
			IdleFill = 1,
			FocusFill = 1,
			FocusStroke = 1,
			TextSize = 13,
			Align = Enum.TextXAlignment.Right,
		})

		Field.Stroke.Enabled = false

		New("Frame", {
			AnchorPoint = Vector2.new(0, 1),
			Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 1),
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
			Parent = Field.Frame,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		})

		local Line = New("Frame", {
			AnchorPoint = Vector2.new(0.5, 1),
			Position = UDim2.fromScale(0.5, 1),
			Size = UDim2.new(0, 0, 0, 2),
			BorderSizePixel = 0,
			ZIndex = 2,
			Parent = Field.Frame,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		})

		Field.Painted = function(Focused, Invalid)
			Creator.OverrideTag(Line, { BackgroundColor3 = Invalid and "DangerBackground" or "Accent" })
			Glide(Line, 0.32, { Size = UDim2.new((Focused or Invalid) and 1 or 0, 0, 0, 2) })
		end

		return View(Field)
	end

	VariantTable.Rename = function(Context)
		local Field = CreateField(Slot(Context, 160), {
			Height = 28,
			Radius = 8,
			Left = 8,
			Right = 28,
			IdleFill = 1,
			FocusFill = 0.92,
			FocusStroke = 0.4,
			Align = Enum.TextXAlignment.Right,
		})
		local Edit = Tap(Field.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -3, 0.5, 0),
			Size = UDim2.fromOffset(22, 22),
		}, 6)
		local Glyph = Icon(Edit, "rbxassetid://131057101777827", 12)

		Field.Painted = function(Focused)
			Glyph.Image = Focused and "rbxassetid://83267915504210" or "rbxassetid://131057101777827"
			Field.Box.TextXAlignment = Focused and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
		end
		Edit.MouseButton1Click:Connect(function()
			if not Field.Box:IsFocused() then
				Field.Box:CaptureFocus()
			end
		end)

		return View(Field)
	end

	VariantTable.Password = function(Context)
		local Field = CreateField(Slot(Context, 170), { Height = 30, Radius = 8, Right = 32 })
		local Toggle = Tap(Field.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -3, 0.5, 0),
			Size = UDim2.fromOffset(24, 24),
		}, 6)
		local Eye = Icon(Toggle, "rbxassetid://76303427266807", 13)
		local Dots = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Parent = Field.Clip,
		})
		local List = {}
		local Hidden = true

		local function Sync()
			local Text = Field.Box.Text
			local Count = utf8.len(Text) or #Text
			local Reveal = Field.Clip.AbsoluteSize.X
			local Room = math.floor(((Reveal > 0 and Reveal or 128) + 4) / 10)
			local Shown = Hidden and math.min(Count, Room) or 0

			Field.Box.TextTransparency = (Hidden and Count > 0) and 1 or 0

			while #List < Shown do
				local Dot = New("Frame", {
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, #List * 10, 0.5, 0),
					Size = UDim2.fromOffset(0, 0),
					Parent = Dots,
					ThemeTag = {
						BackgroundColor3 = "Text",
					},
				}, {
					Corner(),
				})

				table.insert(List, Dot)
				Glide(Dot, 0.22, { Size = UDim2.fromOffset(6, 6) }, Enum.EasingStyle.Back)
			end

			while #List > Shown do
				table.remove(List):Destroy()
			end
		end

		Toggle.MouseButton1Click:Connect(function()
			Hidden = not Hidden
			Eye.Image = Hidden and "rbxassetid://76303427266807" or "rbxassetid://134747150617337"
			Sync()
		end)
		Field.Box:GetPropertyChangedSignal("Text"):Connect(Sync)
		Sync()

		return View(Field)
	end

	VariantTable.Combo = function(Context)
		local Prefix = tostring(Context.Config.Prefix or "")
		local Suffix = tostring(Context.Config.Suffix or "")
		local Mono = Font.new("rbxasset://fonts/families/RobotoMono.json")

		local function Measure(Text)
			return Text == "" and 0 or math.ceil(TextWidth(Text, 11) * 1.14) + 18
		end

		local Left, Right = Measure(Prefix), Measure(Suffix)
		local Width = math.clamp(110 + Left + Right, 170, 230)
		local Field = CreateField(Slot(Context, Width), {
			Height = 30,
			Radius = 8,
			Left = Left + 8,
			Right = Right + 8,
			IdleFill = 0.96,
			FocusFill = 0.93,
			IdleStroke = 0.4,
			Border = "InElementBorder",
			Mono = true,
			TextSize = 11,
		})

		for _, Entry in ipairs({
			{ Text = Prefix, Width = Left, Side = 0 },
			{ Text = Suffix, Width = Right, Side = 1 },
		}) do
			if Entry.Text ~= "" then
				local Block = Join(Field.Frame, Entry.Side, Entry.Width, 0.89, "Text")

				New("TextLabel", {
					Size = UDim2.fromScale(1, 1),
					Text = Entry.Text,
					FontFace = Mono,
					TextSize = 11,
					ZIndex = 2,
					Parent = Block,
					ThemeTag = {
						TextColor3 = "SubText",
					},
				})
			end
		end

		return View(Field)
	end

	VariantTable.Action = function(Context)
		local Field = CreateField(Slot(Context, 180), { Height = 30, Radius = 8, Right = 40 })
		local Block = Join(Field.Frame, 1, 34, 0, "Accent")
		local Button = New("TextButton", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			ZIndex = 3,
			Parent = Block,
		})
		local Arrow = Icon(Button, "rbxassetid://112879642568895", 14, nil, Context.Config.ActionIcon)
		local Press = New("UIScale", { Scale = 1, Parent = Arrow })

		Creator.OverrideTag(Arrow, { ImageColor3 = "OnAccent" })

		HoverGate.Bind(Button, function()
			Glide(Arrow, 0.25, { Position = UDim2.new(0.5, 2, 0.5, 0) }, Enum.EasingStyle.Back)
		end, function()
			Glide(Arrow, 0.2, { Position = UDim2.fromScale(0.5, 0.5) })
			Glide(Press, 0.2, { Scale = 1 })
		end)
		Button.MouseButton1Down:Connect(function()
			Glide(Press, 0.1, { Scale = 0.8 })
		end)
		Button.MouseButton1Up:Connect(function()
			Glide(Press, 0.25, { Scale = 1 }, Enum.EasingStyle.Back)
		end)

		local Result = View(Field)

		Result.Action = Button

		return Result
	end

	VariantTable.Copy = function(Context)
		local Field = CreateField(Slot(Context, 180), {
			Height = 30,
			Radius = 7,
			Right = 40,
			IdleFill = 1,
			FocusFill = 0.95,
			IdleStroke = 0.2,
			Border = "InElementBorder",
			Mono = true,
			TextSize = 11,
		})

		New("Frame", {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -32, 0.5, 0),
			Size = UDim2.new(0, 1, 1, -12),
			BackgroundTransparency = 0.82,
			BorderSizePixel = 0,
			Parent = Field.Frame,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		})

		local Button = Tap(Field.Frame, {
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, -3, 0.5, 0),
			Size = UDim2.fromOffset(26, 24),
		}, 6)
		local Image = Icon(Button, "rbxassetid://83349585029297", 13)
		local Token = 0

		Button.MouseButton1Click:Connect(function()
			local Writer = setclipboard or toclipboard
			local Success = type(Writer) == "function" and pcall(Writer, Field.Box.Text)

			Token = Token + 1

			local Current = Token

			Image.Image = Success and "rbxassetid://83267915504210" or "rbxassetid://92797399974388"

			task.delay(1.2, function()
				if Current == Token then
					Image.Image = "rbxassetid://83349585029297"
				end
			end)
		end)

		return View(Field)
	end

	VariantTable.Number = function(Context)
		local Width = Context.Config.Width or 56
		local Field = CreateField(Slot(Context, Width), {
			Height = 26,
			Radius = 7,
			Left = 6,
			Right = 6,
			IdleFill = 0.95,
			FocusFill = 0.91,
			TextSize = 12,
			Align = Enum.TextXAlignment.Center,
		})
		local Result = View(Field)

		Result.Numeric = true

		return Result
	end

	function Element:New(Idx, Config)
		local Library = self.Library
		assert(Config.Title, "Input - Missing Title")

		local Input = {
			Value = Config.Default or "",
			Numeric = Config.Numeric or false,
			Finished = Config.Finished or false,
			Valid = true,
			Callback = Config.Callback or function(Value) end,
			Type = "Input",
		}

		local InputFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Input", Config.Variant)
		local View = Builder({
			Element = InputFrame,
			Config = Config,
		})
		local Box = View.Box
		local Syncing = false

		Input.Variant = Variant

		if View.Numeric and Config.Numeric ~= false then
			Input.Numeric = true
		end

		local Described = nil

		local function ShowError(Message)
			local Label = InputFrame.DescLabel

			if Message then
				Described = Described or { Text = Label.Text, Visible = Label.Visible }
				Label.Text = Message
				Label.Visible = true
				Label.TextTruncate = Enum.TextTruncate.AtEnd
				Creator.OverrideTag(Label, { TextColor3 = "DangerBackground" })
			elseif Described then
				Label.Text = Described.Text
				Label.Visible = Described.Visible
				Described = nil
				Creator.OverrideTag(Label, { TextColor3 = "SubText" })
			end

			if View.SetInvalid then
				View.SetInvalid(Message ~= nil)
			end
		end
		Input.SetTitle = InputFrame.SetTitle
		Input.SetDesc = InputFrame.SetDesc

		Box.Text = Input.Value
		Box.PlaceholderText = Config.Placeholder or ""

		local function Validate(Text)
			if not Config.Validate then
				return nil
			end

			local Success, Result = pcall(Config.Validate, Text)

			if not Success then
				warn(`Fluent:Input: Validate callback failed: {Result}`)
				return nil
			end

			if Result == true or Result == nil then
				return nil
			end

			return type(Result) == "string" and Result or "Invalid value"
		end

		function Input:SetValue(Text)
			Text = tostring(Text or "")

			if Config.MaxLength and #Text > Config.MaxLength then
				Text = Text:sub(1, Config.MaxLength)
			end

			if Input.Numeric then
				if (not tonumber(Text)) and Text:len() > 0 then
					Text = Input.Value
				end
			end

			Input.Value = Text
			Syncing = true
			Box.Text = Text
			Syncing = false

			local Message = Validate(Text)

			Input.Valid = Message == nil

			ShowError(Message)

			if not Input.Valid then
				return
			end

			Library:SafeCallback(Input.Callback, Input.Value)
			Library:SafeCallback(Input.Changed, Input.Value)
		end

		if Input.Finished then
			Creator.AddSignal(Box.FocusLost, function(Enter)
				if not Enter then
					return
				end

				Input:SetValue(Box.Text)
			end)
		else
			Creator.AddSignal(Box:GetPropertyChangedSignal("Text"), function()
				if not Syncing and Box.Text ~= Input.Value then
					Input:SetValue(Box.Text)
				end
			end)
		end

		if View.Clear then
			Creator.AddSignal(View.Clear.MouseButton1Click, function()
				Input:SetValue("")
			end)
		end

		if View.Action then
			local function Run()
				if Input.Finished then
					Input:SetValue(Box.Text)
				end

				if Input.Valid then
					Library:SafeCallback(Config.Action, Input.Value)
				end
			end

			Creator.AddSignal(View.Action.MouseButton1Click, Run)
			Creator.AddSignal(Box.FocusLost, function(Enter)
				if Enter then
					task.defer(Run)
				end
			end)
		end

		function Input:OnChanged(Func)
			Input.Changed = Func
			Func(Input.Value)
		end

		function Input:Destroy()
			InputFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Library.Options[Idx] = Input
		return Input
	end

	return Element
end)()

ElementsTable.Segment = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "Segment"
	local VariantTable = {}

	local New = Creator.New

	local function SegmentWidth(Values)
		local Widest = 0

		for _, Value in ipairs(Values) do
			Widest = math.max(Widest, TextWidth(Value, 12))
		end

		return math.clamp(math.max(Widest + 20, 46) * #Values, 96, 230)
	end

	local function CreateSegment(Parent, Options)
		local Underline = Options.Style == "Underline"
		local Segment = { Values = {}, Value = Options.Value, Buttons = {} }

		local Indicator = New("Frame", {
			Visible = false,
			BackgroundTransparency = Underline and 0 or 0.7,
			ThemeTag = {
				BackgroundColor3 = "Accent",
			},
		}, {
			New("UICorner", {
				CornerRadius = Underline and UDim.new(1, 0) or UDim.new(0, 6),
			}),
		})

		if not Underline then
			New("UIStroke", {
				Transparency = 0.55,
				Parent = Indicator,
				ThemeTag = {
					Color = "Accent",
				},
			})
		end

		local Bar = New("Frame", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = Underline and 1 or 0.93,
			Parent = Parent,
			ThemeTag = {
				BackgroundColor3 = "Text",
			},
		}, {
			Corner(8),
			Indicator,
		})

		if Underline then
			New("Frame", {
				AnchorPoint = Vector2.new(0, 1),
				Position = UDim2.fromScale(0, 1),
				Size = UDim2.new(1, 0, 0, 1),
				BackgroundTransparency = 0.9,
				Parent = Bar,
				ThemeTag = {
					BackgroundColor3 = "Text",
				},
			})
		end

		Segment.Frame = Bar

		local function Geometry(Index, Count)
			if Underline then
				return UDim2.new((Index - 1) / Count, 8, 1, -2), UDim2.new(1 / Count, -16, 0, 2)
			end

			return UDim2.new((Index - 1) / Count, 3, 0, 3), UDim2.new(1 / Count, -6, 1, -6)
		end

		function Segment:Select(Value, Instant)
			Segment.Value = Value

			local Index = table.find(Segment.Values, Value)
			local Count = #Segment.Values

			if not Index then
				Indicator.Visible = false
			else
				local Position, Size = Geometry(Index, Count)

				if Instant or not Indicator.Visible then
					Indicator.Position = Position
					Indicator.Size = Size
				else
					Glide(Indicator, 0.42, { Position = Position }, Enum.EasingStyle.Back)
					Glide(Indicator, 0.3, { Size = Size })
				end

				Indicator.Visible = true
			end

			for Position, Button in ipairs(Segment.Buttons) do
				Creator.OverrideTag(Button, {
					TextColor3 = Position == Index and "Text" or "SubText",
					BackgroundColor3 = "Text",
				})
			end
		end

		function Segment:SetValues(Values)
			for _, Button in ipairs(Segment.Buttons) do
				Button:Destroy()
			end

			table.clear(Segment.Buttons)
			Segment.Values = Values

			local Count = math.max(#Values, 1)

			for Index, Value in ipairs(Values) do
				local Button = New("TextButton", {
					Position = UDim2.fromScale((Index - 1) / Count, 0),
					Size = UDim2.fromScale(1 / Count, 1),
					BackgroundTransparency = 1,
					Text = tostring(Value),
					FontFace = Typeface(),
					TextSize = 12,
					TextTruncate = Enum.TextTruncate.AtEnd,
					ZIndex = 2,
					Parent = Bar,
					ThemeTag = {
						TextColor3 = "SubText",
						BackgroundColor3 = "Text",
					},
				}, {
					Corner(6),
				})

				HoverGate.Bind(Button, function()
					if Segment.Value ~= Value then
						Glide(Button, 0.2, { BackgroundTransparency = 0.94 })
					end
				end, function()
					Glide(Button, 0.2, { BackgroundTransparency = 1 })
				end)
				Button.MouseButton1Click:Connect(function()
					Button.BackgroundTransparency = 1

					if Segment.Value ~= Value then
						Segment:Select(Value)

						if Options.Callback then
							Options.Callback(Value)
						end
					end
				end)

				Segment.Buttons[Index] = Button
			end

			Segment:Select(Segment.Value, true)
		end

		Segment:SetValues(Options.Values)

		return Segment
	end

	VariantTable.Default = function(Context)
		local Width = SegmentWidth(Context.Values)

		Reserve(Context.Element, Width)

		return {
			Parent = Holder(Context.Element, Width, 28),
		}
	end

	VariantTable.Compact = function(Context)
		local Width = SegmentWidth(Context.Values)

		Compact(Context.Element)
		Reserve(Context.Element, Width)

		return {
			Parent = Holder(Context.Element, Width, 24),
		}
	end

	VariantTable.Full = function(Context)
		return {
			Parent = Below(Context.Element, 30),
		}
	end

	VariantTable.Underline = function(Context)
		return {
			Parent = Below(Context.Element, 30),
			Style = "Underline",
		}
	end

	function Element:New(Idx, Config)
		local Library = self.Library
		assert(Config.Title, "Segment - Missing Title")
		assert(type(Config.Values) == "table" and #Config.Values > 0, "Segment - Missing Values")

		local Initial = Config.Values[1]

		if table.find(Config.Values, Config.Default) then
			Initial = Config.Default
		elseif type(Config.Default) == "number" and Config.Values[Config.Default] ~= nil then
			Initial = Config.Values[Config.Default]
		end

		local Segment = {
			Values = Config.Values,
			Value = Initial,
			Callback = Config.Callback or function(Value) end,
			Type = "Segment",
		}

		local SegmentFrame = Components.Element(Config.Title, Config.Description, self.Container, false, Config.Icons or Config.Icon, Config)
		local Builder, Variant = ResolveVariant(VariantTable, "Segment", Config.Variant)
		local View = Builder({
			Element = SegmentFrame,
			Config = Config,
			Values = Segment.Values,
		})
		local Control

		Segment.Variant = Variant
		Segment.SetTitle = SegmentFrame.SetTitle
		Segment.SetDesc = SegmentFrame.SetDesc

		local function Fire()
			Library:SafeCallback(Segment.Callback, Segment.Value)
			Library:SafeCallback(Segment.Changed, Segment.Value)
		end

		Control = CreateSegment(View.Parent, {
			Values = Segment.Values,
			Value = Segment.Value,
			Style = View.Style,
			Callback = function(Value)
				Segment.Value = Value
				Fire()
			end,
		})

		function Segment:OnChanged(Func)
			Segment.Changed = Func
			Func(Segment.Value)
		end

		function Segment:SetValue(Value)
			if not table.find(Segment.Values, Value) then
				return
			end

			Segment.Value = Value
			Control:Select(Value)
			Fire()
		end

		function Segment:SetValues(Values)
			if type(Values) ~= "table" or #Values == 0 then
				return
			end

			local Changed = not table.find(Values, Segment.Value)

			Segment.Values = Values

			if Changed then
				Segment.Value = Values[1]
			end

			Control.Value = Segment.Value
			Control:SetValues(Values)

			if Changed then
				Fire()
			end
		end

		function Segment:Destroy()
			SegmentFrame:Destroy()
			Library.Options[Idx] = nil
		end

		Fire()

		Library.Options[Idx] = Segment
		return Segment
	end

	return Element
end)()

ElementsTable.ChildrenGroup = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "ChildrenGroup"

	function Element:New(Idx, Config)
		return Components.ChildrenGroup(self, Idx, Config)
	end

	return Element
end)()

ElementsTable.HStack = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "HStack"

	function Element:New(Idx, Config)
		return Components.HStack(self, Idx, Config)
	end

	return Element
end)()

ElementsTable.VStack = (function()
	local Element = {}
	Element.__index = Element
	Element.__type = "VStack"

	function Element:New(Idx, Config)
		return Components.VStack(self, Idx, Config)
	end

	return Element
end)()

function Library:GetIcon(Name)
	return IconService.GetIcon(Name)
end

function Library:ApplyIcon(Target, Name)
	return IconService.Apply(Target, Name)
end

local NotificationModule = Components.Notification
NotificationModule:Init(GUI)

local Elements = {}
Elements.__index = Elements
Elements.__namecall = function(Table, Key, ...)
	return Elements[Key](...)
end

--// Element Visibility \\--
local function Reflow(Container)
	local Entries = {}

	for _, Child in ipairs(Container:GetChildren()) do
		local Base = Child:GetAttribute("BaseOrder")

		if Base then
			table.insert(Entries, { Child = Child, Base = Base })
		end
	end

	table.sort(Entries, function(Left, Right)
		return Left.Base < Right.Base
	end)

	local Order = 1

	for _, Entry in ipairs(Entries) do
		Entry.Child.LayoutOrder = Order

		if not Entry.Child:GetAttribute("Hidden") then
			Order += 1
		end
	end
end

for _, ElementComponent in pairs(ElementsTable) do
	local ElementMethod = function(self, Idx, Config)
		ElementComponent.Container = self.Container
		ElementComponent.Type = self.Type
		ElementComponent.ScrollFrame = self.ScrollFrame
		ElementComponent.Library = Library

		local Container = self.Container
		local Known = {}

		for _, Child in ipairs(Container:GetChildren()) do
			Known[Child] = true
		end

		local Result = ElementComponent:New(Idx, Config)
		local Order = Container:GetAttribute("NextOrder") or 1
		local Added = {}

		for _, Child in ipairs(Container:GetChildren()) do
			if not Known[Child] and Child:IsA("GuiObject") then
				Child.LayoutOrder = Order
				Child:SetAttribute("BaseOrder", Order)
				table.insert(Added, Child)
				Order += 1

				if self.IndexChild then
					self.IndexChild(Child)
				end
			end
		end

		Container:SetAttribute("NextOrder", Order)

		if type(Result) == "table" then
			local Visible = true
			local Destroy = rawget(Result, "Destroy")
			local Parent = self

			function Result:SetVisibility(Value)
				Value = Value ~= false

				if Visible == Value then
					return
				end

				Visible = Value

				for _, Child in ipairs(Added) do
					if Child.Parent then
						Child:SetAttribute("Hidden", not Value or nil)
						Child.Visible = Value
					end
				end

				Reflow(Container)

				if Parent.OnChildChanged then
					Parent.OnChildChanged(Result)
				end
			end

			function Result:GetVisibility()
				return Visible
			end

			if type(Destroy) == "function" then
				function Result:Destroy(...)
					Destroy(self, ...)
					Reflow(Container)

					if Parent.OnChildChanged then
						Parent.OnChildChanged(Result, true)
					end
				end
			end
		end

		if self.OnChild then
			self.OnChild(Result)
		end

		return Result
	end

	local ElementName = ElementComponent.__type

	Elements["Add" .. ElementName] = ElementMethod
	Elements[ElementName] = ElementMethod
	Elements["Create" .. ElementName] = ElementMethod
end

Library.Elements = Elements
Library.Components = Components
Library.IconService = IconService

function Library:CreateWindow(Config)
	assert(Config.Title, "Window - Missing Title")

	if Library.Window then
		warn(`Fluent:Library: CreateWindow ignored, a window already exists`)
		return
	end

	local ThemeName = table.find(Themes.Names, Config.Theme) and Config.Theme or "Dark"

	Library.MinimizeKey = Config.MinimizeKey or Enum.KeyCode.LeftControl
	Library.UseAcrylic = Config.Acrylic or false
	Library.Acrylic = Config.Acrylic or false
	Library.Theme = ThemeName

	Creator.SetTheme(ThemeName)

	if Config.Acrylic then
		Acrylic.Init()
	end

	local SearchConfig = Config.Search

	if type(SearchConfig) == "boolean" then
		SearchConfig = { Enabled = SearchConfig }
	end

	SearchConfig = SearchConfig or {}

	local ProfileConfig = Config.UserProfile

	if type(ProfileConfig) == "boolean" then
		ProfileConfig = { Enabled = ProfileConfig }
	elseif type(ProfileConfig) ~= "table" then
		ProfileConfig = { Enabled = false }
	end

	local Profile = {
		Enabled = ProfileConfig.Enabled ~= false and (ProfileConfig.Enabled == true or next(ProfileConfig) ~= nil),
		Position = string.lower(tostring(ProfileConfig.Position or "SideBar")) == "header" and "Header" or "SideBar",
		Title = ProfileConfig.Title or LocalPlayer.DisplayName,
		Description = ProfileConfig.Description or ("@" .. LocalPlayer.Name),
		Image = ProfileConfig.Image,
	}

	local Window = Components.Window({
		Parent = GUI,
		Size = Config.Size,
		Title = Config.Title,
		SubTitle = Config.SubTitle,
		TabWidth = Config.TabWidth,
		Icons = Config.Icons or Config.Icon,
		UserProfile = Profile,
		Search = {
			Enabled = SearchConfig.Enabled == true,
			Position = string.lower(tostring(SearchConfig.Position or "Content")) == "sidebar" and "SideBar" or "Content",
		},
	})

	Library.Window = Window
	Library:SetTheme(ThemeName)

	return Window
end

function Library:AddTheme(Data)
	assert(typeof(Data) == "table" and Data.Name, "AddTheme - Missing Name")

	if not table.find(Themes.Names, Data.Name) then
		table.insert(Themes.Names, Data.Name)
	end

	if Data.Name ~= "Dark" and Data.Extends == nil then
		local Text = Data.Text
		local IsLight = typeof(Text) == "Color3" and Text.R * 0.299 + Text.G * 0.587 + Text.B * 0.114 < 0.5

		Data.Extends = (IsLight and Data.Name ~= "Light" and Themes.Light) and "Light" or "Dark"
	end

	Themes[Data.Name] = Data
	Creator.RegisterTheme(Data.Name, Data)

	return Data.Name
end

function Library:SetTheme(Value)
	if typeof(Value) == "table" then
		Value = Library:AddTheme(Value)
	end

	if Library.Window and table.find(Themes.Names, Value) then
		Library.Theme = Value
		Creator.SetTheme(Value)

		for _, Callback in ipairs(Library.ThemeChangedCallbacks) do
			Library:SafeCallback(Callback, Value)
		end

		NotifyBackground()
	end
end

function Library:SetFont(Value)
	Library.Font = Value
	Creator.UpdateFont(Value)
end

function Library:Destroy()
	if Library.Window then
		Library.Unloaded = true

		if Library.UseAcrylic then
			Library.Window.AcrylicPaint.Model:Destroy()
			Acrylic.Disable()
		end

		Creator.GradientAnimator.Clear()
		Creator.DisconnectAll()
		Library.GUI:Destroy()
	end
end

function Library:ToggleAcrylic(Value)
	if Library.Window and Library.UseAcrylic then
		Library.Acrylic = Value
		Library.Window.AcrylicPaint.Model.Transparency = Value and 0.98 or 1

		if Value then
			Acrylic.Enable()
		else
			Acrylic.Disable()
		end
	end
end

function Library:SetTransparency(Amount)
	Amount = math.clamp(tonumber(Amount) or 0, 0, 1)
	Library.TransparencyAmount = Amount

	if Library.Window then
		Library.Window.AcrylicPaint.Tint.BackgroundTransparency = Amount
	end
end

function Library:ToggleTransparency(Value)
	Library:SetTransparency(Value and 0.35 or 0)
end

function Library:SetAnimationTuning(Key, Value)
	Creator.GradientAnimator.SetTuning(Key, Value)
end

function Library:GetAnimationTuning(Key)
	return Creator.GradientAnimator.Tuning[Key]
end

function Library:SetMarquee(Value)
	Library.Marquee = Value ~= false
	Components.Marquee.Refresh()
end

function Library:ConfirmOverwrite(Kind, Name, Callback)
	local Escaped = string.gsub(tostring(Name), "[&<>]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" })

	return Library.Window:Dialog({
		Title = "Overwrite " .. Kind .. "?",
		Content = string.format(
			"<b>%s</b> will be replaced with your current %s. The previously saved version can't be restored.",
			Escaped,
			Kind == "layout" and "button layout" or "settings"
		),
		Icon = "save",
		Tone = "Warning",
		Dismissible = true,
		Buttons = {
			{
				Title = "Keep saved",
				Style = "Ghost",
				Align = "left",
			},
			{
				Title = "Overwrite " .. Kind,
				Style = "Warning",
				Callback = Callback,
			},
		},
	})
end

function Library:ConfirmDelete(Kind, Name, Callback)
	local Escaped = string.gsub(tostring(Name), "[&<>]", { ["&"] = "&amp;", ["<"] = "&lt;", [">"] = "&gt;" })

	return Library.Window:Dialog({
		Title = "Delete " .. Kind .. "?",
		Content = string.format("<b>%s</b> will be permanently removed. This can't be undone.", Escaped),
		Icon = "trash",
		Tone = "Danger",
		Dismissible = true,
		Buttons = {
			{
				Title = "Keep " .. Kind,
				Style = "Ghost",
				Align = "left",
			},
			{
				Title = "Delete " .. Kind,
				Style = "Danger",
				Callback = Callback,
			},
		},
	})
end

function Library:Notify(Config)
	return NotificationModule:New(Config)
end

Library:FlushMessages()

local function CleanConfigName(Name, Limit)
	if type(Name) ~= "string" then
		return nil, "Enter a name"
	end

	local Trimmed = Name:match("^%s*(.-)%s*$")

	if Trimmed == "" then
		return nil, "Enter a name"
	end

	if #Trimmed > (Limit or 40) then
		return nil, "Use at most " .. (Limit or 40) .. " characters"
	end

	if Trimmed:find('[\\/:*?"<>|%c]') then
		return nil, 'Avoid \\ / : * ? " < > |'
	end

	if Trimmed:lower() == "options" then
		return nil, "That name is reserved"
	end

	return Trimmed
end

local function ListConfigNames(Folder)
	local Out = {}

	local Success, Files = pcall(listfiles, Folder)

	if not Success then
		return Out
	end

	for _, File in ipairs(Files) do
		local Name = File:match("([^/\\]+)%.json$")

		if Name and Name ~= "options" then
			table.insert(Out, Name)
		end
	end

	table.sort(Out, function(A, B)
		return A:lower() < B:lower()
	end)

	return Out
end

local function ShortName(Name)
	Name = tostring(Name)

	return #Name > 18 and Name:sub(1, 17) .. "..." or Name
end

local InterfaceManager = {} do
	InterfaceManager.Folder = "FluentSettings"
	InterfaceManager.Settings = {
		Theme = "Azure",
		Acrylic = true,
		Transparency = 35,
		TransparencyEnabled = true,
		Animated = true,
		AnimationSpeed = 100,
		AnimationMotion = 100,
		AnimationGlow = 100,
		AnimationPulse = 100,
		AnimationRotation = 100,
		MenuKeybind = "LeftControl",
	}

	local AnimationSliders = {
		{ Key = "AnimationSpeed", Tuning = "Speed", Title = "Animation Speed", Description = "How fast the animation plays", Icon = "gauge", Min = 10, Max = 300 },
		{ Key = "AnimationMotion", Tuning = "Motion", Title = "Motion", Description = "How far the gradient sways", Icon = "move", Min = 0, Max = 300 },
		{ Key = "AnimationGlow", Tuning = "Glow", Title = "Glow", Description = "Brightness of the moving highlight", Icon = "sun", Min = 0, Max = 300 },
		{ Key = "AnimationPulse", Tuning = "Pulse", Title = "Pulse", Description = "Strength of the breathing effect", Icon = "activity", Min = 0, Max = 300 },
		{ Key = "AnimationRotation", Tuning = "Rotation", Title = "Rotation", Description = "Spin speed of shine and strokes", Icon = "rotate-cw", Min = 0, Max = 300 },
	}

	local function Normalize(Settings)
		if type(Settings.Transparency) == "boolean" then
			Settings.Transparency = Settings.Transparency and 35 or 0
		end

		Settings.Transparency = math.clamp(tonumber(Settings.Transparency) or 35, 0, 100)
		Settings.TransparencyEnabled = Settings.TransparencyEnabled ~= false

		if Settings.BackgroundTransparency ~= nil then
			Settings.BackgroundTransparency = math.clamp(tonumber(Settings.BackgroundTransparency) or 0, 0, 100)
		end

		for _, Spec in ipairs(AnimationSliders) do
			Settings[Spec.Key] = math.clamp(tonumber(Settings[Spec.Key]) or 100, Spec.Min, Spec.Max)
		end

		Settings.Animated = Settings.Animated ~= false
		Settings.Acrylic = Settings.Acrylic ~= false
	end

	function InterfaceManager:SetFolder(Folder)
		self.Folder = Folder
		self:BuildFolderTree()
	end

	function InterfaceManager:SetLibrary(Lib)
		self.Library = Lib
	end

	function InterfaceManager:BuildFolderTree()
		local Paths = {}

		local Parts = self.Folder:split("/")
		for Idx = 1, #Parts do
			Paths[#Paths + 1] = table.concat(Parts, "/", 1, Idx)
		end

		table.insert(Paths, self.Folder)
		table.insert(Paths, self.Folder .. "/settings")

		for Idx = 1, #Paths do
			local Path = Paths[Idx]
			if not isfolder(Path) then
				makefolder(Path)
			end
		end
	end

	function InterfaceManager:SaveSettings()
		pcall(writefile, self.Folder .. "/options.json", HttpService:JSONEncode(InterfaceManager.Settings))
	end

	function InterfaceManager:LoadSettings()
		local Path = self.Folder .. "/options.json"
		if isfile(Path) then
			local Data = readfile(Path)
			local Success, Decoded = pcall(HttpService.JSONDecode, HttpService, Data)

			if Success and type(Decoded) == "table" then
				for Key, Value in next, Decoded do
					InterfaceManager.Settings[Key] = Value
				end
			end
		end

		Normalize(InterfaceManager.Settings)
	end

	function InterfaceManager:BuildInterfaceSection(Tab)
		assert(self.Library, "Must set InterfaceManager.Library")
		local Lib = self.Library
		local Settings = InterfaceManager.Settings
		local Ready = false

		InterfaceManager:LoadSettings()

		local function Persist()
			if Ready then
				InterfaceManager:SaveSettings()
			end
		end

		local Section = Tab:AddSection("Interface")

		local InterfaceTheme = Section:AddDropdown("InterfaceTheme", {
			Variant = "Field",
			Title = "Theme",
			Description = "Changes the interface theme.",
			Icon = "palette",
			Values = Lib.Themes,
			Default = Settings.Theme,
			Callback = function(Value)
				Lib:SetTheme(Value)
				Settings.Theme = Value
				Persist()
			end,
		})

		InterfaceTheme:SetValue(Settings.Theme)

		if Lib.UseAcrylic then
			Section:AddToggle("AcrylicToggle", {
				Title = "Acrylic",
				Description = "The blurred background requires graphic quality 8+",
				Icon = "layers",
				Default = Settings.Acrylic,
				Callback = function(Value)
					Lib:ToggleAcrylic(Value)
					Settings.Acrylic = Value
					Persist()
				end,
			})
		end

		local Syncing = false

		local function ApplyTransparency()
			if Settings.TransparencyEnabled then
				Lib:SetTransparency(Settings.Transparency / 100)
				Lib:SetBackgroundTransparency(Settings.BackgroundTransparency and Settings.BackgroundTransparency / 100 or nil)
			else
				Lib:SetTransparency(0)
				Lib:SetBackgroundTransparency(nil)
			end
		end

		local TransparencyGroup = Section:AddChildrenGroup("TransparencyGroup", {
			Title = "Transparency",
			Description = "Makes the interface see-through.",
			Icon = "droplets",
			Default = Settings.TransparencyEnabled,
			Callback = function(Value)
				Settings.TransparencyEnabled = Value
				ApplyTransparency()
				Persist()
			end,
		})

		TransparencyGroup:AddSlider("TransparencySlider", {
			Title = "Window Transparency",
			Description = "How see-through the window is.",
			Icon = "app-window",
			Variant = "AlphaBubble",
			Default = Settings.Transparency,
			Min = 0,
			Max = 100,
			Rounding = 0,
			Suffix = "%",
			Callback = function(Value)
				Settings.Transparency = tonumber(Value) or 0
				ApplyTransparency()
				Persist()
			end,
		})

		local function ThemeBackgroundDefault()
			return math.floor(Lib:GetThemeBackgroundTransparency() * 100 + 0.5)
		end

		Syncing = true

		local BackgroundSlider = TransparencyGroup:AddSlider("BackgroundTransparencySlider", {
			Title = "Background Transparency",
			Description = "How see-through the theme background is.",
			Icon = "image",
			Variant = "AlphaBubble",
			Default = Settings.BackgroundTransparency or ThemeBackgroundDefault(),
			Min = 0,
			Max = 100,
			Rounding = 0,
			Suffix = "%",
			Callback = function(Value)
				if Syncing then
					return
				end

				Settings.BackgroundTransparency = tonumber(Value) or 0
				ApplyTransparency()
				Persist()
			end,
		})

		Syncing = false

		local function RefreshBackground()
			local Has = Lib:HasBackground()

			BackgroundSlider:SetVisibility(Has)

			if Has and Settings.BackgroundTransparency == nil then
				Syncing = true
				BackgroundSlider:SetValue(ThemeBackgroundDefault())
				Syncing = false
			end
		end

		Lib:OnBackgroundChanged(RefreshBackground)
		RefreshBackground()

		local Animated = Section:AddChildrenGroup("AnimatedGroup", {
			Title = "Animated Theme",
			Description = "Animates the theme gradient and shine.",
			Icon = "sparkles",
			Default = Settings.Animated,
			Callback = function(Value)
				Lib:ToggleAnimated(Value)
				Settings.Animated = Value
				Persist()
			end,
		})

		for _, Spec in ipairs(AnimationSliders) do
			Animated:AddSlider(Spec.Key, {
				Title = Spec.Title,
				Description = Spec.Description,
				Icon = Spec.Icon,
				Variant = "Bubble",
				Default = Settings[Spec.Key],
				Min = Spec.Min,
				Max = Spec.Max,
				Rounding = 0,
				Suffix = "%",
				Callback = function(Value)
					local Amount = tonumber(Value) or 100

					Lib:SetAnimationTuning(Spec.Tuning, Amount / 100)
					Settings[Spec.Key] = Amount
					Persist()
				end,
			})
		end

		Animated:AddButton({
			Title = "Reset Animation",
			Description = "Sets every value back to 100%",
			Icon = "rotate-ccw",
			Variant = "Tonal",
			ButtonText = "Reset",
			ButtonIcon = "rotate-ccw",
			Callback = function()
				for _, Spec in ipairs(AnimationSliders) do
					Lib.Options[Spec.Key]:SetValue(100)
				end
			end,
		})

		local MenuKeybind = Section:AddKeybind("MenuKeybind", {
			Title = "Minimize Bind",
			Description = "Shows or hides the window.",
			Icon = "keyboard",
			Default = Settings.MenuKeybind,
		})
		MenuKeybind:OnChanged(function()
			Settings.MenuKeybind = MenuKeybind.Value
			Persist()
		end)
		Lib.MinimizeKeybind = MenuKeybind

		ApplyTransparency()
		Lib:ToggleAnimated(Settings.Animated)

		Ready = true
	end
end

local SaveManager = {} do
	SaveManager.Folder = "FluentSettings"
	SaveManager.MaxNameLength = 40
	SaveManager.Ignore = {
		SaveManager_ConfigName = true,
		SaveManager_ConfigList = true,
		SaveManager_ImportData = true,
		FB_ConfigName = true,
		FB_ConfigList = true,
	}
	SaveManager.Parser = {
		Toggle = {
			Save = function(Idx, Object)
				return { type = "Toggle", idx = Idx, value = Object.Value }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.value)
				end
			end,
		},
		Slider = {
			Save = function(Idx, Object)
				return { type = "Slider", idx = Idx, value = tostring(Object.Value) }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.value)
				end
			end,
		},
		Dropdown = {
			Save = function(Idx, Object)
				return { type = "Dropdown", idx = Idx, value = Object.Value, multi = Object.Multi }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.value)
				end
			end,
		},
		Colorpicker = {
			Save = function(Idx, Object)
				return { type = "Colorpicker", idx = Idx, value = Object.Value:ToHex(), transparency = Object.Transparency }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValueRGB(Color3.fromHex(Data.value), Data.transparency)
				end
			end,
		},
		Keybind = {
			Save = function(Idx, Object)
				return { type = "Keybind", idx = Idx, mode = Object.Mode, key = Object.Value }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.key, Data.mode)
				end
			end,
		},
		Segment = {
			Save = function(Idx, Object)
				return { type = "Segment", idx = Idx, value = Object.Value }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.value)
				end
			end,
		},
		ChildrenGroup = {
			Save = function(Idx, Object)
				return { type = "ChildrenGroup", idx = Idx, value = Object.Value }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] then
					SaveManager.Options[Idx]:SetValue(Data.value)
				end
			end,
		},
		Input = {
			Save = function(Idx, Object)
				return { type = "Input", idx = Idx, text = Object.Value }
			end,
			Load = function(Idx, Data)
				if SaveManager.Options[Idx] and type(Data.text) == "string" then
					SaveManager.Options[Idx]:SetValue(Data.text)
				end
			end,
		},
	}

	function SaveManager:SetIgnoreIndexes(List)
		for _, Key in next, List do
			self.Ignore[Key] = true
		end
	end

	function SaveManager:SetFolder(Folder)
		self.Folder = Folder
		self:BuildFolderTree()

		if self.Library then
			self.Library.MainFolder = Folder
		end
	end

	function SaveManager:SetLibrary(Lib)
		self.Library = Lib
		self.Options = Lib.Options
		Lib.MainFolder = self.Folder
	end

	function SaveManager:ValidateName(Name)
		return CleanConfigName(Name, self.MaxNameLength)
	end

	function SaveManager:GetPath(Name)
		return self.Folder .. "/settings/" .. Name .. ".json"
	end

	function SaveManager:GetAutoloadPath()
		return self.Folder .. "/settings/autoload.txt"
	end

	function SaveManager:Exists(Name)
		return type(Name) == "string" and isfile(self:GetPath(Name))
	end

	function SaveManager:Save(Name)
		local Clean, Reason = self:ValidateName(Name)

		if not Clean then
			return false, Reason
		end

		local Data = {
			objects = {},
		}

		for Idx, Option in next, SaveManager.Options do
			local Handler = self.Parser[Option.Type]

			if Handler and not self.Ignore[Idx] then
				local Success, Entry = pcall(Handler.Save, Idx, Option)

				if Success and Entry then
					table.insert(Data.objects, Entry)
				end
			end
		end

		table.sort(Data.objects, function(A, B)
			return tostring(A.idx) < tostring(B.idx)
		end)

		local Success, Encoded = pcall(HttpService.JSONEncode, HttpService, Data)
		if not Success then
			return false, "failed to encode data"
		end

		if not pcall(writefile, self:GetPath(Clean), Encoded) then
			return false, "failed to write file"
		end

		return true
	end

	function SaveManager:Load(Name)
		if type(Name) ~= "string" or Name == "" then
			return false, "no config file is selected"
		end

		local File = self:GetPath(Name)
		if not isfile(File) then
			return false, "invalid file"
		end

		local Success, Decoded = pcall(function()
			return HttpService:JSONDecode(readfile(File))
		end)

		if not Success or type(Decoded) ~= "table" or type(Decoded.objects) ~= "table" then
			return false, "decode error"
		end

		for _, Option in next, Decoded.objects do
			local Handler = type(Option) == "table" and self.Parser[Option.type]

			if Handler and not self.Ignore[Option.idx] then
				task.spawn(function()
					local Loaded, Error = pcall(Handler.Load, Option.idx, Option)

					if not Loaded and self.Library then
						warn(`Fluent:SaveManager: Load failed for {Option.idx}: {Error}`)
					end
				end)
			end
		end

		return true
	end

	function SaveManager:Delete(Name)
		if type(Name) ~= "string" or Name == "" then
			return false, "no config file is selected"
		end

		if not self:Exists(Name) then
			return false, "invalid file"
		end

		if not pcall(delfile, self:GetPath(Name)) then
			return false, "failed to delete file"
		end

		if self:GetAutoload() == Name then
			self:ClearAutoload()
		end

		return true
	end

	function SaveManager:Export(Name)
		if type(Name) ~= "string" or Name == "" then
			return nil, "no config file is selected"
		end

		if not self:Exists(Name) then
			return nil, "invalid file"
		end

		return readfile(self:GetPath(Name))
	end

	function SaveManager:Import(Name, Json)
		local Clean, Reason = self:ValidateName(Name)

		if not Clean then
			return false, Reason
		end

		local Success, Decoded = pcall(HttpService.JSONDecode, HttpService, tostring(Json))

		if not Success or type(Decoded) ~= "table" or type(Decoded.objects) ~= "table" then
			return false, "invalid config data"
		end

		if not pcall(writefile, self:GetPath(Clean), Json) then
			return false, "failed to write file"
		end

		return true, Clean
	end

	function SaveManager:GetAutoload()
		local Path = self:GetAutoloadPath()

		if not isfile(Path) then
			return nil
		end

		local Name = readfile(Path):match("^%s*(.-)%s*$")

		return Name ~= "" and Name or nil
	end

	function SaveManager:SetAutoload(Name)
		writefile(self:GetAutoloadPath(), Name)
	end

	function SaveManager:ClearAutoload()
		local Path = self:GetAutoloadPath()

		if isfile(Path) then
			delfile(Path)
		end
	end

	function SaveManager:IgnoreThemeSettings()
		self:SetIgnoreIndexes({
			"InterfaceTheme",
			"AcrylicToggle",
			"TransparencyGroup",
			"TransparencySlider",
			"BackgroundTransparencySlider",
			"TransparentToggle",
			"AnimatedGroup",
			"AnimationSpeed",
			"AnimationMotion",
			"AnimationGlow",
			"AnimationPulse",
			"AnimationRotation",
			"MenuKeybind",
		})
	end

	function SaveManager:BuildFolderTree()
		local Paths = {
			self.Folder,
			self.Folder .. "/settings",
		}

		for Idx = 1, #Paths do
			local Path = Paths[Idx]
			if not isfolder(Path) then
				makefolder(Path)
			end
		end
	end

	function SaveManager:RefreshConfigList()
		return ListConfigNames(self.Folder .. "/settings")
	end

	function SaveManager:LoadAutoloadConfig()
		local Name = self:GetAutoload()

		if not Name then
			return
		end

		local Success, Err = self:Load(Name)
		if not Success then
			return self.Library:Notify({
				Title = "Interface",
				Content = "Config loader",
				SubContent = "Failed to load autoload config: " .. tostring(Err),
				Duration = 7,
			})
		end

		self.Library:Notify({
			Title = "Interface",
			Content = "Config loader",
			SubContent = string.format("Auto loaded config %q", Name),
			Duration = 7,
		})
	end

	function SaveManager:BuildConfigSection(Tab)
		assert(self.Library, "Must set SaveManager.Library")

		local Lib = self.Library
		local Options = Lib.Options
		local Section = Tab:AddSection("Configuration")

		local function Notice(Text)
			Lib:Notify({
				Title = "Interface",
				Content = "Config loader",
				SubContent = Text,
				Duration = 5,
			})
		end

		Section:AddInput("SaveManager_ConfigName", {
			Title = "Config name",
			Description = "Name used when creating a config.",
			Icon = "square-pen",
			Variant = "Field",
			Placeholder = "My config",
			MaxLength = self.MaxNameLength,
			Validate = function(Value)
				if Value == "" then
					return true
				end

				local Clean, Reason = self:ValidateName(Value)

				return Clean ~= nil or Reason
			end,
		})

		local List = Section:AddDropdown("SaveManager_ConfigList", {
			Variant = "Field",
			Title = "Config list",
			Description = "Pick a saved config to manage.",
			Icon = "folder-open",
			Values = self:RefreshConfigList(),
			AllowNull = true,
		})

		local AutoloadButton

		local function SyncAutoload()
			if AutoloadButton then
				AutoloadButton:SetDesc("Autoload: " .. ShortName(self:GetAutoload() or "none"))
			end
		end

		local function Refresh(Select)
			List:SetValues(self:RefreshConfigList())
			List:SetValue(Select)
			SyncAutoload()
		end

		Section:AddButton({
			Title = "Create config",
			Description = "Saves your current settings",
			Icon = "file-plus",
			Variant = "Accent",
			ButtonText = "Create",
			ButtonIcon = "plus",
			Callback = function()
				local Clean, Reason = self:ValidateName(Options.SaveManager_ConfigName.Value)

				if not Clean then
					return Notice(Reason)
				end

				local function Write()
					local Success, Err = self:Save(Clean)

					if not Success then
						return Notice("Failed to save config: " .. tostring(Err))
					end

					Notice(string.format("Created config %q", Clean))
					Refresh(Clean)
				end

				if self:Exists(Clean) then
					Lib:ConfirmOverwrite("config", Clean, Write)
				else
					Write()
				end
			end,
		})

		Section:AddButton({
			Title = "Load config",
			Description = "Applies the selected config",
			Icon = "file-down",
			Variant = "Primary",
			ButtonText = "Load",
			ButtonIcon = "download",
			Callback = function()
				local Name = List.Value

				if not Name then
					return Notice("Select a config to load")
				end

				local Success, Err = self:Load(Name)

				if not Success then
					return Notice("Failed to load config: " .. tostring(Err))
				end

				Notice(string.format("Loaded config %q", Name))
			end,
		})

		Section:AddButton({
			Title = "Overwrite config",
			Description = "Replaces the selected config",
			Icon = "save",
			Variant = "Tonal",
			ButtonText = "Overwrite",
			ButtonIcon = "save",
			Callback = function()
				local Name = List.Value

				if not Name then
					return Notice("Select a config to overwrite")
				end

				Lib:ConfirmOverwrite("config", Name, function()
					local Success, Err = self:Save(Name)

					if not Success then
						return Notice("Failed to overwrite config: " .. tostring(Err))
					end

					Notice(string.format("Overwrote config %q", Name))
				end)
			end,
		})

		Section:AddButton({
			Title = "Delete config",
			Description = "Removes the selected config",
			Icon = "trash",
			Variant = "Danger",
			ButtonText = "Delete",
			ButtonIcon = "trash",
			Callback = function()
				local Name = List.Value

				if not Name then
					return Notice("Select a config to delete")
				end

				Lib:ConfirmDelete("config", Name, function()
					local Success, Err = self:Delete(Name)

					if not Success then
						return Notice("Failed to delete config: " .. tostring(Err))
					end

					Notice(string.format("Deleted config %q", Name))
					Refresh(nil)
				end)
			end,
		})

		Section:AddButton({
			Title = "Refresh list",
			Description = "Rescans the config folder",
			Icon = "refresh-cw",
			Variant = "Ghost",
			ButtonText = "Refresh",
			ButtonIcon = "refresh-cw",
			Callback = function()
				Refresh(nil)
			end,
		})

		AutoloadButton = Section:AddButton({
			Title = "Autoload",
			Description = "Autoload: none",
			Icon = "zap",
			Variant = "Outline",
			ButtonText = "Toggle",
			ButtonIcon = "zap",
			Callback = function()
				local Name = List.Value
				local Current = self:GetAutoload()

				if Current and (Name == nil or Name == Current) then
					self:ClearAutoload()
					SyncAutoload()

					return Notice("Autoload disabled")
				end

				if not Name then
					return Notice("Select a config to autoload")
				end

				if not pcall(self.SetAutoload, self, Name) then
					return Notice("Failed to set autoload")
				end

				SyncAutoload()
				Notice(string.format("Set %q to auto load", Name))
			end,
		})

		Section:AddButton({
			Title = "Export config",
			Description = "Copies the selected config",
			Icon = "clipboard-copy",
			Variant = "Tonal",
			ButtonText = "Copy",
			ButtonIcon = "clipboard-copy",
			Callback = function()
				local Name = List.Value

				if not Name then
					return Notice("Select a config to export")
				end

				local Copy = setclipboard or toclipboard

				if type(Copy) ~= "function" then
					return Notice("Clipboard is not supported")
				end

				local Json, Err = self:Export(Name)

				if not Json then
					return Notice("Failed to export config: " .. tostring(Err))
				end

				Copy(Json)
				Notice(string.format("Copied config %q", Name))
			end,
		})

		Section:AddInput("SaveManager_ImportData", {
			Title = "Import config",
			Description = "Paste data, saved under the name above.",
			Icon = "file-up",
			Variant = "Action",
			Placeholder = "Paste data",
			Action = function(Value)
				if Value == "" then
					return Notice("Paste config data first")
				end

				local Name = Options.SaveManager_ConfigName.Value

				if Name:gsub(" ", "") == "" then
					Name = "Imported"
				end

				local Clean, Reason = self:ValidateName(Name)

				if not Clean then
					return Notice(Reason)
				end

				local function Write()
					local Success, Result = self:Import(Clean, Value)

					if not Success then
						return Notice("Failed to import config: " .. tostring(Result))
					end

					Options.SaveManager_ImportData:SetValue("")
					Notice(string.format("Imported config %q", Clean))
					Refresh(Clean)
				end

				if self:Exists(Clean) then
					Lib:ConfirmOverwrite("config", Clean, Write)
				else
					Write()
				end
			end,
		})

		SyncAutoload()
	end

	SaveManager:BuildFolderTree()
end

local FloatingButtonManager = {}
FloatingButtonManager.Folder = "FloatingButtons"
FloatingButtonManager.MaxNameLength = 40
FloatingButtonManager.Buttons = {}
FloatingButtonManager.Library = nil

local function SerializeUDim2(Value)
	return {
		ScaleX = Value.X.Scale, OffsetX = Value.X.Offset,
		ScaleY = Value.Y.Scale, OffsetY = Value.Y.Offset,
	}
end

local function DeserializeUDim2(Value)
	return UDim2.new(Value.ScaleX, Value.OffsetX, Value.ScaleY, Value.OffsetY)
end

function FloatingButtonManager:BuildFolderTree()
	local Paths = { self.Folder, self.Folder .. "/settings" }
	for _, Path in ipairs(Paths) do
		if not isfolder(Path) then
			makefolder(Path)
		end
	end
end

function FloatingButtonManager:SetLibrary(Lib)
	self.Library = Lib
end

function FloatingButtonManager:SetFolder(Folder)
	self.Folder = Folder
	self:BuildFolderTree()
end

FloatingButtonManager:BuildFolderTree()

function FloatingButtonManager:ValidateName(Name)
	return CleanConfigName(Name, self.MaxNameLength)
end

function FloatingButtonManager:GetPath(Name)
	return self.Folder .. "/settings/" .. Name .. ".json"
end

function FloatingButtonManager:GetAutoloadPath()
	return self.Folder .. "/settings/autoload.txt"
end

function FloatingButtonManager:Exists(Name)
	return type(Name) == "string" and isfile(self:GetPath(Name))
end

function FloatingButtonManager:AddButton(Id, Frame, Locked, IsCircle)
	self.Buttons[Id] = Frame
	Frame:SetAttribute("Locked", Locked or false)
	Frame:SetAttribute("IsCircle", IsCircle or false)
end

function FloatingButtonManager:Save(Name)
	local Clean, Reason = self:ValidateName(Name)

	if not Clean then
		return false, Reason
	end

	local Data = {}

	for Id, Frame in pairs(self.Buttons) do
		if Frame.Parent then
			Data[Id] = {
				size = SerializeUDim2(Frame.Size),
				position = SerializeUDim2(Frame.Position),
				locked = Frame:GetAttribute("Locked") or false,
				isCircle = Frame:GetAttribute("IsCircle") or false,
			}
		end
	end

	local Success, Encoded = pcall(HttpService.JSONEncode, HttpService, Data)
	if not Success then
		return false, "encode failed"
	end

	if not pcall(writefile, self:GetPath(Clean), Encoded) then
		return false, "write failed"
	end

	return true
end

function FloatingButtonManager:Load(Name)
	if type(Name) ~= "string" or Name == "" then
		return false, "no layout is selected"
	end

	local Path = self:GetPath(Name)
	if not isfile(Path) then
		return false, "no such file"
	end

	local Success, Decoded = pcall(function()
		return HttpService:JSONDecode(readfile(Path))
	end)
	if not Success or type(Decoded) ~= "table" then
		return false, "decode failed"
	end

	for Id, Saved in pairs(Decoded) do
		local Frame = self.Buttons[Id]

		if Frame and Frame.Parent and type(Saved) == "table" and Saved.size and Saved.position then
			Frame.Size = DeserializeUDim2(Saved.size)
			Frame.Position = DeserializeUDim2(Saved.position)

			Frame:SetAttribute("Locked", Saved.locked or false)
			Frame:SetAttribute("IsCircle", Saved.isCircle or false)

			local Corner = Frame:FindFirstChildWhichIsA("UICorner")
			local Button = Frame:FindFirstChildWhichIsA("TextButton")

			if Saved.isCircle then
				if Corner then
					Corner.CornerRadius = UDim.new(1, 0)
				end
				if Button then
					local Shortest = math.min(Frame.AbsoluteSize.X, Frame.AbsoluteSize.Y)
					Button.TextWrapped = true
					Button.TextScaled = true
					Button.TextSize = math.floor(Shortest * 0.45)
				end
			else
				if Corner then
					Corner.CornerRadius = UDim.new(0, 15)
				end
				if Button then
					Button.TextWrapped = false
					Button.TextScaled = false
					Button.TextSize = 24
				end
			end
		end
	end

	return true
end

function FloatingButtonManager:Delete(Name)
	if type(Name) ~= "string" or Name == "" then
		return false, "no layout is selected"
	end

	if not self:Exists(Name) then
		return false, "no such file"
	end

	if not pcall(delfile, self:GetPath(Name)) then
		return false, "delete failed"
	end

	if self:GetAutoload() == Name then
		self:ClearAutoload()
	end

	return true
end

function FloatingButtonManager:GetAutoload()
	local Path = self:GetAutoloadPath()

	if not isfile(Path) then
		return nil
	end

	local Name = readfile(Path):match("^%s*(.-)%s*$")

	return Name ~= "" and Name or nil
end

function FloatingButtonManager:SetAutoload(Name)
	writefile(self:GetAutoloadPath(), Name)
end

function FloatingButtonManager:ClearAutoload()
	local Path = self:GetAutoloadPath()

	if isfile(Path) then
		delfile(Path)
	end
end

function FloatingButtonManager:RefreshConfigList()
	return ListConfigNames(self.Folder .. "/settings")
end

function FloatingButtonManager:LoadAutoloadConfig()
	local Name = self:GetAutoload()

	if not Name then
		return
	end

	local Success, Err = self:Load(Name)
	if not Success then
		return self.Library:Notify({
			Title = "Floating Buttons",
			Content = "Failed to load autoload layout: " .. tostring(Err),
			Duration = 5,
		})
	end

	self.Library:Notify({
		Title = "Floating Buttons",
		Content = string.format("Auto loaded layout %q", Name),
		Duration = 5,
	})
end

function FloatingButtonManager:BuildConfigSection(Tab)
	assert(self.Library, "Must set FloatingButtonManager.Library")

	local Lib = self.Library
	local Options = Lib.Options
	local Section = Tab:AddSection("Floating Buttons Config")

	local function Notice(Text)
		Lib:Notify({
			Title = "Floating Buttons",
			Content = Text,
			Duration = 5,
		})
	end

	Section:AddInput("FB_ConfigName", {
		Title = "Layout name",
		Description = "Name used when creating a layout.",
		Icon = "square-pen",
		Variant = "Field",
		Placeholder = "My layout",
		MaxLength = self.MaxNameLength,
		Validate = function(Value)
			if Value == "" then
				return true
			end

			local Clean, Reason = self:ValidateName(Value)

			return Clean ~= nil or Reason
		end,
	})

	local List = Section:AddDropdown("FB_ConfigList", {
		Variant = "Field",
		Title = "Layouts list",
		Description = "Pick a saved layout to manage.",
		Icon = "layout-grid",
		Values = self:RefreshConfigList(),
		AllowNull = true,
	})

	local AutoloadButton

	local function SyncAutoload()
		if AutoloadButton then
			AutoloadButton:SetDesc("Autoload: " .. ShortName(self:GetAutoload() or "none"))
		end
	end

	local function Refresh(Select)
		List:SetValues(self:RefreshConfigList())
		List:SetValue(Select)
		SyncAutoload()
	end

	Section:AddButton({
		Title = "Create layout",
		Description = "Saves your button positions",
		Icon = "file-plus",
		Variant = "Accent",
		ButtonText = "Create",
		ButtonIcon = "plus",
		Callback = function()
			local Clean, Reason = self:ValidateName(Options.FB_ConfigName.Value)

			if not Clean then
				return Notice(Reason)
			end

			local function Write()
				local Success, Err = self:Save(Clean)

				if not Success then
					return Notice("Failed to save: " .. tostring(Err))
				end

				Notice(string.format("Saved layout %q", Clean))
				Refresh(Clean)
			end

			if self:Exists(Clean) then
				Lib:ConfirmOverwrite("layout", Clean, Write)
			else
				Write()
			end
		end,
	})

	Section:AddButton({
		Title = "Load layout",
		Description = "Applies the selected layout",
		Icon = "file-down",
		Variant = "Primary",
		ButtonText = "Load",
		ButtonIcon = "download",
		Callback = function()
			local Name = List.Value

			if not Name then
				return Notice("Select a layout to load")
			end

			local Success, Err = self:Load(Name)

			if not Success then
				return Notice("Failed to load: " .. tostring(Err))
			end

			Notice(string.format("Loaded layout %q", Name))
		end,
	})

	Section:AddButton({
		Title = "Overwrite layout",
		Description = "Replaces the selected layout",
		Icon = "save",
		Variant = "Tonal",
		ButtonText = "Overwrite",
		ButtonIcon = "save",
		Callback = function()
			local Name = List.Value

			if not Name then
				return Notice("Select a layout to overwrite")
			end

			Lib:ConfirmOverwrite("layout", Name, function()
				local Success, Err = self:Save(Name)

				if not Success then
					return Notice("Failed to overwrite: " .. tostring(Err))
				end

				Notice(string.format("Overwrote layout %q", Name))
			end)
		end,
	})

	Section:AddButton({
		Title = "Delete layout",
		Description = "Removes the selected layout",
		Icon = "trash",
		Variant = "Danger",
		ButtonText = "Delete",
		ButtonIcon = "trash",
		Callback = function()
			local Name = List.Value

			if not Name then
				return Notice("Select a layout to delete")
			end

			Lib:ConfirmDelete("layout", Name, function()
				local Success, Err = self:Delete(Name)

				if not Success then
					return Notice("Failed to delete: " .. tostring(Err))
				end

				Notice(string.format("Deleted layout %q", Name))
				Refresh(nil)
			end)
		end,
	})

	Section:AddButton({
		Title = "Refresh list",
		Description = "Rescans the layout folder",
		Icon = "refresh-cw",
		Variant = "Ghost",
		ButtonText = "Refresh",
		ButtonIcon = "refresh-cw",
		Callback = function()
			Refresh(nil)
		end,
	})

	AutoloadButton = Section:AddButton({
		Title = "Autoload",
		Description = "Autoload: none",
		Icon = "zap",
		Variant = "Outline",
		ButtonText = "Toggle",
		ButtonIcon = "zap",
		Callback = function()
			local Name = List.Value
			local Current = self:GetAutoload()

			if Current and (Name == nil or Name == Current) then
				self:ClearAutoload()
				SyncAutoload()

				return Notice("Autoload disabled")
			end

			if not Name then
				return Notice("Select a layout to autoload")
			end

			if not pcall(self.SetAutoload, self, Name) then
				return Notice("Failed to set autoload")
			end

			SyncAutoload()
			Notice(string.format("Set %q to autoload", Name))
		end,
	})

	SyncAutoload()
end

getgenv().Fluent = Library

return Library, SaveManager, InterfaceManager, FloatingButtonManager
