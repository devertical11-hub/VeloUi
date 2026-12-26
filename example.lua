local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"))()

local Window = Velo:CreateWindow({
	Name = "Velo UI Test",
	LoadingTitle = "Velo UI Test",
	LoadingSubtitle = "Interactive control showcase",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "VeloUITest",
		FileName = "example",
	},
	Profiles = { "default", "alternate" },
})

local order = {
	"Switch",
	"Checkbox",
	"Choice",
	"Multi-select",
	"Slider",
	"Text input",
	"Keybind",
	"Color",
	"Popup dropdown",
	"Popup slider",
	"Popup color",
	"Popup",
	"Popup checkbox",
	"Theme",
	"Graphic background",
	"Background opacity",
}
local values = {
	Switch = false,
	Checkbox = false,
	Choice = "First",
	["Multi-select"] = "Alpha",
	Slider = 50,
	["Text input"] = "Hello Velo",
	Keybind = "F",
	Color = "#FFFFFF",
	["Popup dropdown"] = "One",
	["Popup slider"] = 5,
	["Popup color"] = "#FF69B4",
	Popup = "Closed",
	["Popup checkbox"] = false,
	Theme = "Dark",
	["Graphic background"] = true,
	["Background opacity"] = 40,
}

local function display(value)
	if typeof(value) == "Color3" then
		return "#" .. string.upper(value:ToHex())
	elseif type(value) == "table" then
		return table.concat(value, ", ")
	end
	return tostring(value)
end

local livePreview
local lastAction
local function update(name, value)
	values[name] = value
	local lines = {}
	for _, key in ipairs(order) do
		table.insert(lines, key .. ": " .. display(values[key]))
	end
	livePreview:Set({
		Title = "Current values",
		Content = table.concat(lines, "\n"),
	})
	lastAction:Set("Last changed: " .. name .. " → " .. display(value))
end

Window:CreateTabGroup("Test")
local Overview = Window:CreateTab("Overview", "home")
Overview:CreateSection("Live test output", "Left")
livePreview = Overview:CreateParagraph({
	Title = "Current values",
	Content = "Change any control on the Controls tab.",
})
lastAction = Overview:CreateLabel("Last changed: none")
Overview:CreateButton({
	Name = "Send test notification",
	Text = "Notify",
	Callback = function()
		update("Notification", "Sent")
		Velo:Notify({ Title = "Velo UI Test", Content = "Button callback ran successfully." })
	end,
})
Overview:CreateButton({
	Name = "Minimize window",
	Text = "Hide",
	Callback = function()
		lastAction:Set("Last action: window minimized; press Shift to restore.")
		Window:Minimize()
	end,
})
Overview:CreateSection("Test guide", "Right")
Overview:CreateParagraph({
	Title = "What to try",
	Content = "Use the Controls tab to test toggles, sliders, text input, keybinds, colors, and both dropdown modes. Open Popup Test, then try its dropdown and color picker without closing the parent popup.",
})

Window:CreateTabGroup("Widgets")
local Controls = Window:CreateTab("Controls", "sliders")
Controls:CreateSection("Basic controls", "Left")
Controls:CreateToggle({
	Name = "Switch",
	CurrentValue = false,
	Callback = function(value)
		update("Switch", value)
	end,
})
Controls:CreateToggle({
	Name = "Checkbox",
	Style = "Checkbox",
	CurrentValue = false,
	Callback = function(value)
		update("Checkbox", value)
	end,
})
Controls:CreateDropdown({
	Name = "Single choice",
	Options = { "First", "Second", "Third" },
	CurrentOption = "First",
	Callback = function(option)
		update("Choice", option[1])
	end,
})
Controls:CreateSlider({
	Name = "Slider",
	Range = { 0, 100 },
	Increment = 1,
	Suffix = "%",
	CurrentValue = 50,
	Callback = function(value)
		update("Slider", value)
	end,
})
Controls:CreateDivider()
Controls:CreateSection("Text and color", "Right")
Controls:CreateInput({
	Name = "Text input",
	CurrentValue = "Hello Velo",
	PlaceholderText = "Type and press Enter",
	Callback = function(value)
		update("Text input", value)
	end,
})
Controls:CreateKeybind({
	Name = "Keybind",
	CurrentKeybind = "F",
	OnChanged = function(value)
		update("Keybind", value)
	end,
})
Controls:CreateColorPicker({
	Name = "Color picker",
	Color = Color3.fromRGB(255, 255, 255),
	Callback = function(color)
		update("Color", color)
	end,
})
Controls:CreateDivider()
Controls:CreateSection("Multi-select and refresh", "Left")
local multiDropdown = Controls:CreateDropdown({
	Name = "Multi-select",
	Options = { "Alpha", "Beta", "Gamma" },
	CurrentOption = { "Alpha" },
	MultipleOptions = true,
	Callback = function(option)
		update("Multi-select", option)
	end,
})
Controls:CreateButton({
	Name = "Refresh choices",
	Text = "Refresh",
	Callback = function()
		multiDropdown:Refresh({ "Alpha", "Beta", "Gamma", "Delta" })
		update("Multi-select", multiDropdown.CurrentOption)
	end,
})

Window:CreateTabGroup("Popups")
local PopupTest = Window:CreateTab("Popup Test", "drop")
PopupTest:CreateSection("Nested popup test", "Left")
local popupToggle = PopupTest:CreateToggle({
	Name = "Open options",
	Callback = function(value)
		update("Popup", value and "Options opened" or "Options closed")
	end,
})
local popupOptions = popupToggle:AddOptions()
popupOptions:CreateDropdown({
	Name = "Dropdown inside popup",
	Options = { "One", "Two", "Three" },
	CurrentOption = "One",
	Callback = function(option)
		update("Popup dropdown", option[1])
	end,
})
popupOptions:CreateColorPicker({
	Name = "Color picker inside popup",
	Color = Color3.fromRGB(255, 105, 180),
	Callback = function(color)
		update("Popup color", color)
	end,
})
popupOptions:CreateToggle({
	Name = "Checkbox inside popup",
	Style = "Checkbox",
	CurrentValue = false,
	Callback = function(value)
		update("Popup checkbox", value)
	end,
})
popupOptions:CreateSlider({
	Name = "Slider inside popup",
	Range = { 0, 10 },
	CurrentValue = 5,
	Callback = function(value)
		update("Popup slider", value)
	end,
})
PopupTest:CreateParagraph({
	Title = "Nested controls",
	Content = "Open the options with the ••• button. Test the dropdown and color picker inside it; the parent popup should stay open.",
})

Window:CreateTabGroup("Settings")
local Settings = Window:CreateTab("Settings", "settings")
Settings:CreateSection("Theme and background", "Left")
Settings:CreateDropdown({
	Name = "Theme",
	Options = { "Dark", "Light", "Amethyst", "Ocean", "Green", "Amber" },
	CurrentOption = "Dark",
	Callback = function(option)
		Window:SetTheme(option[1])
		update("Theme", option[1])
	end,
})
Settings:CreateToggle({
	Name = "Graphic background",
	CurrentValue = true,
	Callback = function(value)
		Window:SetBackground(value)
		update("Graphic background", value)
	end,
})
Settings:CreateSlider({
	Name = "Background opacity",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 40,
	Callback = function(value)
		Window:SetBackgroundTransparency(value / 100)
		update("Background opacity", value)
	end,
})
Settings:CreateSection("Configuration", "Right")
Settings:CreateButton({
	Name = "Save configuration",
	Text = "Save",
	Callback = function()
		Window:SaveConfiguration()
		Velo:Notify({ Title = "Test settings saved" })
	end,
})
Settings:CreateButton({
	Name = "Load configuration",
	Text = "Load",
	Callback = function()
		local loaded = Window:LoadConfiguration()
		Velo:Notify({
			Title = loaded and "Test settings loaded" or "No saved test settings",
		})
	end,
})
Settings:CreateButton({
	Name = "Reset configuration",
	Text = "Reset",
	Callback = function()
		Window:ResetConfiguration()
		Velo:Notify({ Title = "Test settings reset" })
	end,
})

Window:LoadConfiguration()
