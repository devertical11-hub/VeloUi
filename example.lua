local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/Velo.lua"))()
Velo.AssetsURL = "https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/assets/"

local Window = Velo:CreateWindow({
	Name = "Velo",
	LoadingTitle = "Velo",
	LoadingSubtitle = "Loading interface",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
	ConfigurationSaving = { Enabled = true, FolderName = "Velo", FileName = "config" },
	Profiles = { "default", "profile 2" },
})

local function addAimOptions(toggle, prefix, withFov)
	local panel = toggle:AddOptions()
	panel:CreateKeybind({ Name = "Keybind", CurrentKeybind = "None", Flag = prefix .. "_key" })
	panel:CreateDropdown({
		Name = "Mode",
		Options = { "Hold", "Toggle", "Always" },
		CurrentOption = "Hold",
		Flag = prefix .. "_mode",
	})
	if withFov then
		panel:CreateSlider({
			Name = "FOV Radius",
			Range = { 0, 360 },
			Suffix = "°",
			CurrentValue = 128,
			Flag = prefix .. "_fov",
		})
		panel:CreateColorPicker({
			Name = "FOV Color",
			Color = Color3.fromRGB(255, 255, 255),
			Flag = prefix .. "_fov_color",
		})
	end
	return panel
end

local function targetPart(tab, flag)
	tab:CreateDropdown({
		Name = "Target Part",
		Options = { "Head", "HumanoidRootPart", "Torso" },
		CurrentOption = "Head",
		Flag = flag,
	})
end

Window:CreateTabGroup("Combat")
local AimbotTab = Window:CreateTab("Aimbot", "target")
AimbotTab:CreateSection("Aimbot", "Left")
local Aimbot = AimbotTab:CreateToggle({ Name = "Aimbot", Flag = "aimbot_enabled" })
addAimOptions(Aimbot, "aimbot", true)
AimbotTab:CreateToggle({ Name = "Visibility Check", Style = "Checkbox", CurrentValue = false, Flag = "aimbot_visibility" })
AimbotTab:CreateToggle({ Name = "Team Check", Style = "Checkbox", CurrentValue = false, Flag = "aimbot_team" })
AimbotTab:CreateSection("Targeting", "Right")
targetPart(AimbotTab, "aimbot_target_part")
AimbotTab:CreateSlider({ Name = "Smoothness", Range = { 0, 100 }, Suffix = "%", CurrentValue = 80, Flag = "aimbot_smoothness" })

local SilentTab = Window:CreateTab("Silent Aim", "target")
SilentTab:CreateSection("Silent Aim", "Left")
local SilentAim = SilentTab:CreateToggle({ Name = "Silent Aim", Flag = "silent_aim_enabled" })
addAimOptions(SilentAim, "silent_aim", true)
SilentTab:CreateSection("Checks & Target", "Right")
SilentTab:CreateToggle({ Name = "Ignore Walls", Style = "Checkbox", CurrentValue = false, Flag = "silent_aim_ignore_walls" })
SilentTab:CreateToggle({ Name = "Visibility Check", Style = "Checkbox", CurrentValue = false, Flag = "silent_aim_visibility" })
targetPart(SilentTab, "silent_aim_target_part")
SilentTab:CreateSlider({ Name = "Hit Chance", Range = { 0, 100 }, Suffix = "%", CurrentValue = 100, Flag = "silent_aim_hit_chance" })

local TriggerTab = Window:CreateTab("Triggerbot", "run")
TriggerTab:CreateSection("Triggerbot", "Left")
local Triggerbot = TriggerTab:CreateToggle({ Name = "Triggerbot", Flag = "triggerbot_enabled" })
local TriggerOptions = Triggerbot:AddOptions()
TriggerOptions:CreateKeybind({ Name = "Keybind", CurrentKeybind = "None", Flag = "triggerbot_key" })
TriggerOptions:CreateDropdown({ Name = "Mode", Options = { "Hold", "Toggle", "Always" }, CurrentOption = "Hold", Flag = "triggerbot_mode" })
TriggerTab:CreateToggle({ Name = "Team Check", Style = "Checkbox", CurrentValue = false, Flag = "triggerbot_team" })
TriggerTab:CreateSection("Target & Timing", "Right")
targetPart(TriggerTab, "triggerbot_target_part")
TriggerTab:CreateSlider({ Name = "Delay", Range = { 0, 1000 }, Suffix = "ms", CurrentValue = 0, Flag = "triggerbot_delay" })
TriggerTab:CreateToggle({ Name = "Burst", Style = "Checkbox", CurrentValue = false, Flag = "triggerbot_burst" })

Window:CreateTabGroup("Visuals")
local ESPTab = Window:CreateTab("ESP", "list")
ESPTab:CreateSection("Player ESP", "Left")
local ESP = ESPTab:CreateToggle({ Name = "Player ESP", Flag = "esp_player_enabled" })
local ESPOptions = ESP:AddOptions()
ESPOptions:CreateToggle({ Name = "Boxes", Style = "Checkbox", Flag = "esp_boxes" })
ESPOptions:CreateToggle({ Name = "Names", Style = "Checkbox", Flag = "esp_names" })
ESPOptions:CreateToggle({ Name = "Distance", Style = "Checkbox", Flag = "esp_distance" })
ESPOptions:CreateToggle({ Name = "Health Bar", Style = "Checkbox", Flag = "esp_health" })
ESPOptions:CreateColorPicker({ Name = "Player Color", Color = Color3.fromRGB(255, 255, 255), Flag = "esp_player_color" })
ESPTab:CreateToggle({ Name = "Team Check", Style = "Checkbox", CurrentValue = false, Flag = "esp_team" })
ESPTab:CreateSection("Object ESP", "Right")
ESPTab:CreateToggle({ Name = "Dropped Items", Flag = "esp_items" })
ESPTab:CreateToggle({ Name = "Objectives", Flag = "esp_objectives" })
ESPTab:CreateSlider({ Name = "Max Distance", Range = { 50, 2000 }, Suffix = "m", CurrentValue = 1000, Flag = "esp_max_distance" })

local ChamsTab = Window:CreateTab("Chams", "brush")
ChamsTab:CreateSection("Chams", "Left")
local Chams = ChamsTab:CreateToggle({ Name = "Chams", Flag = "chams_enabled" })
local ChamsOptions = Chams:AddOptions()
ChamsOptions:CreateToggle({ Name = "Fill", Style = "Checkbox", Flag = "chams_fill" })
ChamsOptions:CreateToggle({ Name = "Outline", Style = "Checkbox", Flag = "chams_outline" })
ChamsOptions:CreateSlider({ Name = "Max Distance", Range = { 50, 2000 }, Suffix = "m", CurrentValue = 1000, Flag = "chams_distance" })
ChamsTab:CreateSection("Colors", "Right")
ChamsTab:CreateColorPicker({ Name = "Fill Color", Color = Color3.fromRGB(255, 80, 80), Flag = "chams_fill_color" })
ChamsTab:CreateColorPicker({ Name = "Outline Color", Color = Color3.fromRGB(255, 255, 255), Flag = "chams_outline_color" })
ChamsTab:CreateColorPicker({ Name = "Visible Color", Color = Color3.fromRGB(80, 255, 120), Flag = "chams_visible_color" })
ChamsTab:CreateColorPicker({ Name = "Hidden Color", Color = Color3.fromRGB(255, 80, 80), Flag = "chams_hidden_color" })

local WorldTab = Window:CreateTab("World", "sliders")
WorldTab:CreateSection("Environment", "Left")
WorldTab:CreateToggle({ Name = "Fullbright", Flag = "fullbright" })
WorldTab:CreateToggle({ Name = "No Fog", Flag = "no_fog" })
WorldTab:CreateToggle({ Name = "Night Mode", Flag = "night_mode" })
WorldTab:CreateSlider({ Name = "Time of Day", Range = { 0, 24 }, Suffix = "h", CurrentValue = 14, Flag = "time_of_day" })
WorldTab:CreateSection("Crosshair", "Right")
local Crosshair = WorldTab:CreateToggle({ Name = "Crosshair", Flag = "crosshair_enabled" })
local CrosshairOptions = Crosshair:AddOptions()
CrosshairOptions:CreateSlider({ Name = "Size", Range = { 2, 30 }, Suffix = "px", CurrentValue = 8, Flag = "crosshair_size" })
CrosshairOptions:CreateSlider({ Name = "Gap", Range = { 0, 20 }, Suffix = "px", CurrentValue = 4, Flag = "crosshair_gap" })
CrosshairOptions:CreateColorPicker({ Name = "Color", Color = Color3.fromRGB(255, 255, 255), Flag = "crosshair_color" })
WorldTab:CreateToggle({ Name = "Recoil Crosshair", Flag = "crosshair_recoil" })

Window:CreateTabGroup("Settings")
local ConfigTab = Window:CreateTab("Config", "settings")
ConfigTab:CreateSection("Profiles", "Left")
ConfigTab:CreateDropdown({
	Name = "Active profile",
	Options = { "default", "profile 2" },
	CurrentOption = Window.profile or "default",
	Callback = function(options)
		Window.profile = options[1]
		Window:LoadConfiguration()
	end,
})
ConfigTab:CreateSection("Configuration", "Right")
ConfigTab:CreateButton({ Name = "Save configuration", Text = "Save", Callback = function()
	Window:SaveConfiguration()
	Velo:Notify({ Title = "Configuration saved" })
end })
ConfigTab:CreateButton({ Name = "Load configuration", Text = "Load", Callback = function()
	local loaded = Window:LoadConfiguration()
	Velo:Notify({ Title = loaded and "Configuration loaded" or "No saved configuration" })
end })
ConfigTab:CreateButton({ Name = "Reset configuration", Text = "Reset", Callback = function()
	Window:ResetConfiguration()
	Velo:Notify({ Title = "Configuration reset" })
end })

local InterfaceTab = Window:CreateTab("Interface", "brush")
InterfaceTab:CreateSection("Theme", "Left")
InterfaceTab:CreateDropdown({
	Name = "Theme",
	Options = { "Dark", "Light", "Amethyst", "Ocean", "Green", "Amber" },
	CurrentOption = "Dark",
	Callback = function(options)
		Window:SetTheme(options[1])
	end,
})
InterfaceTab:CreateSection("Background", "Right")
InterfaceTab:CreateToggle({ Name = "Graphic background", CurrentValue = true, Callback = function(enabled)
	Window:SetBackground(enabled)
end })
InterfaceTab:CreateSlider({ Name = "Background opacity", Range = { 0, 100 }, Suffix = "%", CurrentValue = 40, Callback = function(value)
	Window:SetBackgroundTransparency(value / 100)
end })

Window:LoadConfiguration()
