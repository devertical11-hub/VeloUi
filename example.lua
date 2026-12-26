local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"))()

local Window = Velo:CreateWindow({
	Name = "Velo UI Test",
	LoadingTitle = "Velo UI Test",
	LoadingSubtitle = "Interactive control showcase",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
})

local order = {
	"Switch",
	"Checkbox",
	"Choice",
	"Multi-select",
	"Available choices",
	"Slider",
	"Text input",
	"Keybind",
	"Color",
	"Popup dropdown",
	"Popup slider",
	"Popup color",
	"Popup",
	"Popup checkbox",
}
local values = {
	Switch = false,
	Checkbox = false,
	Choice = "First",
	["Multi-select"] = "Alpha",
	["Available choices"] = "Alpha, Beta, Gamma",
	Slider = 50,
	["Text input"] = "Hello Velo",
	Keybind = "F",
	Color = "#FFFFFF",
	["Popup dropdown"] = "One",
	["Popup slider"] = 5,
	["Popup color"] = "#FF69B4",
	Popup = "Closed",
	["Popup checkbox"] = false,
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
	local action = name .. ": " .. display(value)
	if #action > 40 then
		action = string.sub(action, 1, 37) .. "..."
	end
	lastAction:Set({ Title = "Last action", Content = action })
end

Window:CreateTabGroup("Test")
local Overview = Window:CreateTab("Overview", "home")
Overview:CreateSection("Live test output", "Left")
livePreview = Overview:CreateParagraph({
	Title = "Current values",
	Content = "Change any control on the Controls tab.",
})
lastAction = Overview:CreateParagraph({ Title = "Last action", Content = "None yet" })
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
		lastAction:Set({ Title = "Last action", Content = "Minimized. Press Shift to reopen." })
		Window:Minimize()
	end,
})
Overview:CreateSection("Test guide", "Right")
Overview:CreateParagraph({
	Title = "What to try",
	Content = "Controls: try each widget. Popup Test: open •••, then try Dropdown and Color.",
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
local refreshedChoices = false
Controls:CreateButton({
	Name = "Refresh choices",
	Text = "Refresh",
	Callback = function()
		refreshedChoices = not refreshedChoices
		local choices = refreshedChoices
			and { "Alpha", "Beta", "Gamma", "Delta" }
			or { "Alpha", "Beta", "Gamma" }
		multiDropdown:Refresh(choices)
		multiDropdown:Set(refreshedChoices and { "Alpha", "Delta" } or { "Alpha", "Beta" })
		update("Available choices", table.concat(choices, ", "))
	end,
})

Window:CreateTabGroup("Popups")
local PopupTest = Window:CreateTab("Popup Test", "drop")
PopupTest:CreateSection("Popup controls", "Left")
local popupToggle = PopupTest:CreateToggle({
	Name = "Open options",
	Callback = function(value)
		update("Popup", value and "Options opened" or "Options closed")
	end,
})
local popupOptions = popupToggle:AddOptions()
popupOptions:CreateDropdown({
	Name = "Dropdown",
	Options = { "One", "Two", "Three" },
	CurrentOption = "One",
	Callback = function(option)
		update("Popup dropdown", option[1])
	end,
})
popupOptions:CreateColorPicker({
	Name = "Color",
	Color = Color3.fromRGB(255, 105, 180),
	Callback = function(color)
		update("Popup color", color)
	end,
})
popupOptions:CreateToggle({
	Name = "Checkbox",
	Style = "Checkbox",
	CurrentValue = false,
	Callback = function(value)
		update("Popup checkbox", value)
	end,
})
popupOptions:CreateSlider({
	Name = "Slider",
	Range = { 0, 10 },
	CurrentValue = 5,
	Callback = function(value)
		update("Popup slider", value)
	end,
})
PopupTest:CreateParagraph({
	Title = "Quick test",
	Content = "Open •••. Test Dropdown and Color.",
})


