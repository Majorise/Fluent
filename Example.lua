local Fluent, SaveManager, InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/Majorise/Fluent/refs/heads/luau/Fluent-Modded.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Fluent",
    SubTitle = "By Majorise & StyearX",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 560),
    Acrylic = true,
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl,
    UserProfile = {
        Enabled = true,
        Position = "SideBar"
    },
    Search = {
        Enabled = true,
        Position = "Content"
    }
})

local Tabs = {
    Main = Window:AddTab({ Title = "Main", Icon = "layout-dashboard" }),
    Settings = Window:AddTab({ Title = "Settings", Icon = "settings" })
}

local Options = Fluent.Options

local Values = {"one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten", "eleven", "twelve", "thirteen", "fourteen"}

do
    Fluent:Notify({
        Title = "Notification",
        Content = "This is a notification",
        SubContent = "SubContent",
        Duration = 5
    })

    Tabs.Main:AddParagraph({
        Title = "<gradient:#ff5f6d:#ffc371>Gradient Paragraph</gradient>",
        Content = "Text with <gradient:#00c6ff:#0072ff:#a855f7>MiniMessage gradient</gradient> support,\nthe second line stays <color:#4ade80>colored</color> and <b>bold</b>.",
        Variant = "Info"
    })

    Tabs.Main:AddButton({
        Title = "Button",
        Description = "Opens a dialog",
        Icon = "message-square",
        Callback = function()
            Window:Dialog({
                Title = "Dialog",
                Content = "Do you want to continue? This is a <b>dialog</b> opened from a button.",
                Icon = "circle-help",
                Dismissible = true,
                Buttons = {
                    {
                        Title = "Cancel",
                        Style = "Ghost",
                        Align = "left",
                        Callback = function()
                            print("Dialog cancelled")
                        end
                    },
                    {
                        Title = "Confirm",
                        Style = "Primary",
                        Callback = function()
                            print("Dialog confirmed")
                        end
                    }
                }
            })
        end
    })

    local PopupButton
    PopupButton = Tabs.Main:AddButton({
        Title = "Button Tonal",
        Description = "Opens a popup",
        Variant = "Tonal",
        ButtonText = "Open popup",
        ButtonIcon = "external-link",
        Callback = function()
            Window:Popup({
                Title = "Popup",
                Content = "This popup is anchored to the tonal button.",
                Target = PopupButton and PopupButton.Button and PopupButton.Button.Frame or nil,
                Buttons = {
                    {
                        Title = "Got it",
                        Callback = function()
                            print("Popup acknowledged")
                        end
                    }
                }
            })
        end
    })

    Tabs.Main:AddToggle("DualToggle", {
        Title = "Toggle",
        Description = "Toggle with the Dual variant",
        Variant = "Dual",
        Default = false
    })

    Options.DualToggle:OnChanged(function(Value)
        print("DualToggle changed:", Value)
    end)

    Tabs.Main:AddInput("Input", {
        Title = "Input",
        Description = "Input with the Field variant",
        Variant = "Field",
        Default = "Default",
        Placeholder = "Placeholder",
        Numeric = false,
        Finished = false,
        Callback = function(Value)
            print("Input changed:", Value)
        end
    })

    Options.Input:OnChanged(function(Value)
        print("Input updated:", Value)
    end)

    Tabs.Main:AddSlider("Slider", {
        Title = "Slider",
        Description = "Slider with a value bubble",
        Variant = "Bubble",
        Default = 2,
        Min = 0,
        Max = 5,
        Rounding = 1,
        Callback = function(Value)
            print("Slider was changed:", Value)
        end
    })

    Options.Slider:OnChanged(function(Value)
        print("Slider changed:", Value)
    end)

    Options.Slider:SetValue(3)

    Tabs.Main:AddColorpicker("Colorpicker", {
        Title = "Colorpicker",
        Description = "Popup with a map picker and pill swatch",
        Variant = "Map",
        Swatch = "Pill",
        UsePopup = true,
        Default = Color3.fromRGB(96, 205, 255)
    })

    Options.Colorpicker:OnChanged(function(Value)
        print("Colorpicker changed:", Value)
    end)

    Options.Colorpicker:SetValueRGB(Color3.fromRGB(0, 255, 140))

    Tabs.Main:AddColorpicker("TransparencyColorpicker", {
        Title = "Colorpicker",
        Description = "Disc popup with transparency",
        Icon = "palette",
        Variant = "Disc",
        UsePopup = true,
        Transparency = 0,
        Default = Color3.fromRGB(96, 205, 255)
    })

    Options.TransparencyColorpicker:OnChanged(function()
        print(
            "TransparencyColorpicker changed:", Options.TransparencyColorpicker.Value,
            "Transparency:", Options.TransparencyColorpicker.Transparency
        )
    end)

    Tabs.Main:AddColorpicker("DialogColorpicker", {
        Title = "Colorpicker",
        Description = "Dialog with a disc picker and custom presets",
        Icon = "pipette",
        Variant = "Disc",
        UsePopup = false,
        Default = Color3.fromRGB(255, 95, 109),
        Preset = {
            "#ff5f6d", "#ffc371", "#4ade80", "#00c6ff",
            "#0072ff", "#a855f7", "#f472b6", "#fbbf24",
            Color3.fromRGB(20, 184, 166),
            Color3.fromRGB(255, 255, 255),
        }
    })

    Options.DialogColorpicker:OnChanged(function(Value)
        print("DialogColorpicker changed:", Value)
    end)

    Tabs.Main:AddDropdown("SimpleDropdown", {
        Title = "Dropdown",
        Description = "Simple dropdown",
        Values = Values,
        Multi = false,
        Default = 1
    })

    Options.SimpleDropdown:SetValue("four")

    Options.SimpleDropdown:OnChanged(function(Value)
        print("SimpleDropdown changed:", Value)
    end)

    Tabs.Main:AddDropdown("SearchDropdown", {
        Title = "Dropdown",
        Description = "Dropdown with search (Menu variant)",
        Variant = "Menu",
        Values = Values,
        Search = true,
        Multi = false,
        Default = 2
    })

    Options.SearchDropdown:OnChanged(function(Value)
        print("SearchDropdown changed:", Value)
    end)

    Tabs.Main:AddDropdown("MultiDropdown", {
        Title = "Dropdown",
        Description = "Multi-select dropdown",
        Values = Values,
        Multi = true,
        Default = {"seven", "twelve"}
    })

    Options.MultiDropdown:SetValue({
        three = true,
        five = true,
        seven = false
    })

    Options.MultiDropdown:OnChanged(function(Value)
        local Selected = {}

        for Name, State in next, Value do
            if State then
                table.insert(Selected, Name)
            end
        end

        print("MultiDropdown changed:", table.concat(Selected, ", "))
    end)

    Tabs.Main:AddDropdown("SearchMultiDropdown", {
        Title = "Dropdown",
        Description = "Multi-select dropdown with search (Field variant)",
        Variant = "Field",
        Values = Values,
        Search = true,
        Multi = true,
        Default = {"one", "ten"}
    })

    Options.SearchMultiDropdown:OnChanged(function(Value)
        local Selected = {}

        for Name, State in next, Value do
            if State then
                table.insert(Selected, Name)
            end
        end

        print("SearchMultiDropdown changed:", table.concat(Selected, ", "))
    end)
    Tabs.Main:AddDropdown("DetailDropdown", {
        Title = "Dropdown",
        Description = "Field dropdown with icon and description per value",
        Variant = "Field",
        Values = {
            { Value = "Performance", Icon = "zap", Description = "Highest FPS, lowest visual quality" },
            { Value = "Balanced", Icon = "scale", Description = "Good mix of speed and visuals" },
            { Value = "Quality", Icon = "sparkles", Description = "Best visuals, heavier on the device" },
            { Value = "Battery", Icon = "battery", Description = "Reduced load to save power" },
        },
        Multi = false,
        Default = "Balanced"
    })

    Options.DetailDropdown:OnChanged(function(Value)
        print("DetailDropdown changed:", Value)
    end)

    Tabs.Main:AddKeybind("Keybind", {
        Title = "Keybind",
        Description = "Press to rebind, supports Toggle / Hold / Always",
        Mode = "Toggle",
        Default = "E",
        Callback = function(Value)
            print("Keybind activated:", Value)
        end,
        ChangedCallback = function(New)
            print("Keybind rebound:", New)
        end
    })

    Options.Keybind:OnChanged(function()
        print("Keybind changed:", Options.Keybind.Value)
    end)
end

SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})

InterfaceManager:SetFolder("FluentScriptHub")
SaveManager:SetFolder("FluentScriptHub/specific-game")

InterfaceManager:BuildInterfaceSection(Tabs.Settings)
SaveManager:BuildConfigSection(Tabs.Settings)

Window:SelectTab(1)

Fluent:Notify({
    Title = "Fluent",
    Content = "The script has been loaded.",
    Duration = 8
})

SaveManager:LoadAutoloadConfig()
