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
        Description = "Popup with a disc picker",
        Variant = "Disc",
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
        Description = "Dropdown with search",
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
        Description = "Multi-select dropdown with search",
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
