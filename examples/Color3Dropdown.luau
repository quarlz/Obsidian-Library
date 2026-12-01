--[[
    Obsidian Library - Color3 Dropdown Example

    Demonstrates selecting Color3 values directly from a dropdown.
    This example targets the feature/dropdown-color3-support branch.
]]

local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/quarlz/Obsidian-Library/feature/dropdown-color3-support/Library.lua"
))()

local Window = Library:CreateWindow({
    Title = "Color3 Dropdown Demo",
    Footer = "Obsidian Library",
    ToggleKeybind = Enum.KeyCode.RightControl,
    Center = true,
    AutoShow = true,
})

local MainTab = Window:AddTab("Main", "palette")
local ColorsGroup = MainTab:AddLeftGroupbox("Color Presets")

-- Color3 values are the dropdown keys; strings are the labels shown to users.
local Palette = {
    [Color3.fromRGB(239, 68, 68)] = "Red",
    [Color3.fromRGB(249, 115, 22)] = "Orange",
    [Color3.fromRGB(234, 179, 8)] = "Yellow",
    [Color3.fromRGB(34, 197, 94)] = "Green",
    [Color3.fromRGB(59, 130, 246)] = "Blue",
    [Color3.fromRGB(168, 85, 247)] = "Purple",
    [Color3.fromRGB(236, 72, 153)] = "Pink",
}

local SelectedColor = Color3.fromRGB(59, 130, 246)

local ColorDropdown = ColorsGroup:AddDropdown("SelectedColor", {
    Text = "Choose a color",
    Values = Palette,
    Default = SelectedColor,
    Callback = function(Value)
        -- Value is the selected Color3, not its display label.
        SelectedColor = Value

        print("Selected Color3:", Value)
        print(string.format(
            "RGB: %d, %d, %d",
            math.round(Value.R * 255),
            math.round(Value.G * 255),
            math.round(Value.B * 255)
        ))
    end,
})

ColorsGroup:AddButton({
    Text = "Print selected color",
    Func = function()
        print("Current selection:", ColorDropdown.Value or SelectedColor)
    end,
})

-- Optional: read the selected Color3 at any time.
-- local CurrentColor = ColorDropdown.Value
