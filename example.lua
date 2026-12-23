local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/Velo.lua"))()
print("Velo version: " .. tostring(Velo.Version))
Velo.AssetsURL = "https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/assets/"

local Window = Velo:CreateWindow({
	Name = "Velo",
	LoadingTitle = "Velo",
	LoadingSubtitle = "Loading interface",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = { Transparency = 0.4 },
	Profiles = { "default", "profile 2" },
	ConfigurationSaving = { Enabled = true, FolderName = "Velo", FileName = "example" },
})

local count = 0
local function flag()
	count += 1
	return "f" .. count
end

local function more(element)
	local panel = element:AddOptions()
	panel:CreateToggle({ Name = "Option1", Style = "Checkbox", Flag = flag() })
	panel:CreateToggle({ Name = "Option2", Flag = flag() })
	panel:CreateSlider({ Name = "Option3", Range = { 0, 100 }, Suffix = "%", CurrentValue = 40, Flag = flag() })
end

local function build(tab, title, side, rows)
	tab:CreateSection(title, side)
	for i, spec in ipairs(rows) do
		local name, kind = "Example" .. i, type(spec) == "table" and spec[1] or spec
		local element
		if kind == "g" then
			element = tab:CreateButton({ Name = name, Arrow = true })
		elseif string.sub(kind, 1, 1) == "s" then
			element = tab:CreateDropdown({ Name = name, Options = spec[2], CurrentOption = spec[2][1], Flag = flag() })
		elseif string.sub(kind, 1, 1) == "m" then
			element = tab:CreateDropdown({ Name = name, Options = spec[3], CurrentOption = spec[2], MultipleOptions = true, Flag = flag() })
		elseif string.sub(kind, 1, 1) == "r" then
			element = tab:CreateSlider({ Name = name, Range = { 0, spec[3] }, CurrentValue = spec[2], Suffix = spec[4], Flag = flag() })
		else
			local first = string.sub(kind, 1, 1)
			element = tab:CreateToggle({ Name = name, Style = string.lower(first) == "c" and "Checkbox" or nil, CurrentValue = first == "C" or first == "T", Flag = flag() })
		end
		if string.find(kind, ".", 1, true) then
			more(element)
		end
	end
end

local greek = { "Alpha", "Beta", "Gamma", "Delta" }

Window:CreateTabGroup("General")
local Tab1 = Window:CreateTab("Tab 1", "home")
build(Tab1, "Example 1", "Left", { "c.", "c.", "C", "C", { "r", 180, 180, "°" } })
build(Tab1, "Example 3", "Left", { { "s", { "Highest value", "Lowest value" } }, { "m", { "Alpha", "Beta", "Gamma" }, greek }, { "m.", { "Gamma", "Delta" }, greek }, { "r.", 67, 100, "%" }, { "r.", 0, 100, "%" }, "c.", "c" })
build(Tab1, "Example 2", "Right", { { "s", { "High", "Medium", "Low" } }, "t", "T", "t", "c", "c.", "c" })
build(Tab1, "Example 4", "Right", { "c.", "g", "g", "g", "g" })

local Tab2 = Window:CreateTab("Tab 2", "drop")
build(Tab2, "Example 5", nil, { "c", "c.", { "r", 30, 100, "%" } })

local Elements = Window:CreateTab("Elements", "drop")
local function note(title)
	Velo:Notify({ Title = title })
end
Elements:CreateSection("Input", "Left")
Elements:CreateButton({ Name = "Button", Callback = function() note("Button clicked") end })
Elements:CreateInput({ Name = "Text input", PlaceholderText = "Type, press Enter", Flag = flag() })
Elements:CreateKeybind({ Name = "Keybind", CurrentKeybind = "F", Flag = flag(), Callback = function() note("F pressed") end })
Elements:CreateKeybind({ Name = "Hold keybind", CurrentKeybind = "E", HoldToInteract = true, Flag = flag(), Callback = function(held) note(held and "E held" or "E released") end })
Elements:CreateSection("Display", "Right")
Elements:CreateLabel("Label: Status OK")
Elements:CreateParagraph({ Title = "Paragraph title", Content = "Shows a longer description across several lines." })
Elements:CreateSection("Window features", "Left")
Elements:CreateButton({ Name = "Notification", Text = "Send", Callback = function()
	Velo:Notify({ Title = "Notification title", Content = "This is the notification content.", Duration = 6, Actions = { { Name = "Okay" }, { Name = "Ignore" } } })
end })
Elements:CreateButton({ Name = "Key system", Text = "Open", Callback = function() Velo:ShowKeyPrompt({ Key = "velo" }) end })
Elements:CreateButton({ Name = "Discord prompt", Text = "Open", Callback = function() Velo:ShowDiscordPrompt("invite-code") end })
Elements:CreateButton({ Name = "Loading screen", Text = "Play", Callback = function() Velo:ShowLoading("Velo", "Loading interface") end })

Window:CreateTabGroup("Settings")
local Settings = Window:CreateTab("Settings", "sliders")
Settings:CreateSection("Menu", "Left")
Settings:CreateDropdown({ Name = "Example1", Options = { "Dark", "Light", "Amethyst", "Ocean", "Green", "Amber" }, CurrentOption = "Dark", Flag = "theme", Callback = function(o) Window:SetTheme(o[1]) end })
Settings:CreateToggle({ Name = "Example2", Style = "Checkbox", Flag = flag() })
Settings:CreateColorPicker({ Name = "Example3", Color = Color3.fromRGB(64, 132, 255), Flag = flag() })
Settings:CreateSection("Window", "Right")
Settings:CreateKeybind({ Name = "Toggle UI key", CurrentKeybind = Window.toggleBind, Flag = "menuKey", OnChanged = function(key) Window:SetToggleKey(key) end })
Settings:CreateButton({ Name = "Destroy UI", Text = "Destroy", Callback = function()
	Velo:Notify({ Title = "Destroy the UI?", Duration = 8, Actions = { { Name = "Destroy", Callback = function() Window:Destroy() end }, { Name = "Cancel" } } })
end })
Settings:CreateSection("Background", "Right")
Settings:CreateToggle({ Name = "Graphic background", CurrentValue = Window.background.enabled, Flag = "background", Callback = function(on) Window:SetBackground(on) end })
Settings:CreateSlider({ Name = "Transparency", Range = { 5, 95 }, Suffix = "%", CurrentValue = Window.background.transparency * 100, Flag = "backgroundTransparency", Callback = function(value) Window:SetBackgroundTransparency(value / 100) end })
Settings:CreateSection("Configuration", "Left")
Settings:CreateToggle({ Name = "Auto save", CurrentValue = true, Callback = function(on) Window.autoSave = on end })
Settings:CreateButton({ Name = "Save", Text = "Save", Callback = function() Window:SaveConfiguration() note("Config saved") end })
Settings:CreateButton({ Name = "Load", Text = "Load", Callback = function() note(Window:LoadConfiguration() and "Config loaded" or "No saved config") end })
Settings:CreateButton({ Name = "Reset", Text = "Reset", Callback = function() Window:ResetConfiguration() note("Reset to defaults") end })

Window:LoadConfiguration()
