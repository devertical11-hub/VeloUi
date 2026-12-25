local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"))()
Velo.AssetsURL = "https://raw.githubusercontent.com/smin0/VeloUi/main/assets/"

local Window = Velo:CreateWindow({
	Name = "Velo",
	LoadingTitle = "Velo",
	LoadingSubtitle = "Loading interface",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "Velo",
		FileName = "config",
	},
	Profiles = { "default", "profile 2" },
})

local function keyOptions(container, prefix)
	container:CreateKeybind({
		Name = "Keybind",
		CurrentKeybind = "None",
		Flag = prefix .. "_key",
	})
	container:CreateDropdown({
		Name = "Mode",
		Options = { "Hold", "Toggle", "Always" },
		CurrentOption = "Hold",
		Flag = prefix .. "_mode",
	})
endl Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/smin0/VeloUi/main/Velo.lua"))()
Velo.AssetsURL = "https://raw.githubusercontent.com/smin0/VeloUi/main/assets/"

local Window = Velo:CreateWindow({
	Name = "Velo",
	LoadingTitle = "Velo",
	LoadingSubtitle = "Loading interface",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
	ConfigurationSaving = {
		Enabled = true,
		FolderName = "Velo",
		FileName = "config",
	},
	Profiles = { "default", "profile 2" },
})

local function keyOptions(container, prefix, includeChecks, includeFovColor)
	container:CreateKeybind({
		Name = "Keybind",
		CurrentKeybind = "None",
		Flag = prefix .. "_key",
	})
	container:CreateDropdown({
		Name = "Mode",
		Options = { "Hold", "Toggle", "Always" },
		CurrentOption = "Hold",
		Flag = prefix .. "_mode",
	})
	if includeChecks then
		container:CreateToggle({ Name = "Visibility Check", Style = "Checkbox", CurrentValue = false, Flag = prefix .. "_visibility" })
		container:CreateToggle({ Name = "Team Check", Style = "Checkbox", CurrentValue = false, Flag = prefix .. "_team" })
	end
	container:CreateSlider({
		Name = "FOV Radius",
		Range = { 0, 360 },
		Suffix = "°",
		CurrentValue = 128,
		Flag = prefix .. "_fov",
	})
	if includeFovColor then
		container:CreateColorPicker({
			Name = "FOV Color",
			Color = Color3.fromRGB(255, 255, 255),
			Flag = prefix .. "_fov_color",
		})
	end
end

Window:CreateTabGroup("Aimbot")
local AimbotTab = Window:CreateTab("Aimbot", "target")
AimbotTab:CreateSection("Aimbot", "Left")
local Aimbot = AimbotTab:CreateToggle({ Name = "Aimbot", Flag = "aimbot_enabled" })
keyOptions(Aimbot:AddOptions(), "aimbot")
AimbotTab:CreateToggle({
	Name = "Visibility Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "aimbot_visibility",
})
AimbotTab:CreateToggle({
	Name = "Team Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "aimbot_team",
})
AimbotTab:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso", "UpperTorso", "LowerTorso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" },
	CurrentOption = "Head",
	Flag = "aimbot_target_part",
})
AimbotTab:CreateSlider({
	Name = "Smoothness",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 80,
	Flag = "aimbot_smoothness",
})

AimbotTab:CreateSection("Silent Aim", "Right")
local SilentAim = AimbotTab:CreateToggle({ Name = "Silent Aim", Flag = "silent_aim_enabled" })
keyOptions(SilentAim:AddOptions(), "silent_aim")
AimbotTab:CreateToggle({
	Name = "Ignore Walls",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "silent_aim_ignore_walls",
})
AimbotTab:CreateToggle({
	Name = "Visibility Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "silent_aim_visibility",
})
AimbotTab:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso" },
	CurrentOption = "Head",
	Flag = "silent_aim_target_part",
})
AimbotTab:CreateSlider({
	Name = "Hit Chance",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 100,
	Flag = "silent_aim_hit_chance",
})

AimbotTab:CreateSection("Triggerbot", "Left")
local Triggerbot = AimbotTab:CreateToggle({ Name = "Triggerbot", Flag = "triggerbot_enabled" })
local TriggerOptions = Triggerbot:AddOptions()
TriggerOptions:CreateKeybind({
	Name = "Keybind",
	CurrentKeybind = "None",
	Flag = "triggerbot_key",
})
TriggerOptions:CreateDropdown({
	Name = "Mode",
	Options = { "Hold", "Toggle", "Always" },
	CurrentOption = "Hold",
	Flag = "triggerbot_mode",
})
TriggerOptions:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso" },
	CurrentOption = "Head",
	Flag = "triggerbot_target_part",
})
AimbotTab:CreateToggle({
	Name = "Team Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "triggerbot_team",
})
AimbotTab:CreateSlider({
	Name = "Delay",
	Range = { 0, 1000 },
	Suffix = "ms",
	CurrentValue = 0,
	Flag = "triggerbot_delay",
})
AimbotTab:CreateToggle({
	Name = "Burst",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "triggerbot_burst",
})

Window:CreateTabGroup("Visuals")
local ESPTab = Window:CreateTab("ESP", "list")
ESPTab:CreateSection("Player ESP", "Left")
local ESP = ESPTab:CreateToggle({ Name = "ESP", Flag = "esp_enabled" })
ESPTab:CreateToggle({ Name = "Boxes", Style = "Checkbox", Flag = "esp_boxes" })
ESPTab:CreateToggle({ Name = "Names", Style = "Checkbox", Flag = "esp_names" })
ESPTab:CreateToggle({ Name = "Distance", Style = "Checkbox", Flag = "esp_distance" })
ESPTab:CreateToggle({ Name = "Health Bar", Style = "Checkbox", Flag = "esp_health" })
ESPTab:CreateToggle({ Name = "Team Check", Style = "Checkbox", Flag = "esp_team" })
ESPTab:CreateSection("ESP Appearance", "Right")
ESPTab:CreateSlider({ Name = "Max Distance", Range = { 50, 2000 }, Suffix = "m", CurrentValue = 1000, Flag = "esp_distance_limit" })
ESPTab:CreateSlider({ Name = "Text Size", Range = { 10, 24 }, Suffix = "px", CurrentValue = 14, Flag = "esp_text_size" })
ESPTab:CreateColorPicker({ Name = "ESP Color", Color = Color3.fromRGB(255, 255, 255), Flag = "esp_color" })
ESPTab:CreateColorPicker({ Name = "Visible Color", Color = Color3.fromRGB(80, 255, 120), Flag = "esp_visible_color" })
ESPTab:CreateColorPicker({ Name = "Hidden Color", Color = Color3.fromRGB(255, 80, 80), Flag = "esp_hidden_color" })
ESPTab:CreateSection("Object ESP", "Left")
ESPTab:CreateToggle({ Name = "Dropped Items", Flag = "esp_items" })
ESPTab:CreateToggle({ Name = "Objectives", Flag = "esp_objectives" })
ESPTab:CreateToggle({ Name = "NPCs", Flag = "esp_npcs" })

local ChamsTab = Window:CreateTab("Chams", "brush")
ChamsTab:CreateSection("Chams", "Left")
ChamsTab:CreateToggle({ Name = "Chams", Flag = "chams_enabled" })
ChamsTab:CreateToggle({ Name = "Fill", Style = "Checkbox", Flag = "chams_fill" })
ChamsTab:CreateToggle({ Name = "Outline", Style = "Checkbox", Flag = "chams_outline" })
ChamsTab:CreateToggle({ Name = "Team Check", Style = "Checkbox", Flag = "chams_team" })
ChamsTab:CreateSection("Chams Appearance", "Right")
ChamsTab:CreateSlider({ Name = "Max Distance", Range = { 50, 2000 }, Suffix = "m", CurrentValue = 1000, Flag = "chams_distance" })
ChamsTab:CreateSlider({ Name = "Fill Transparency", Range = { 0, 100 }, Suffix = "%", CurrentValue = 35, Flag = "chams_transparency" })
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
WorldTab:CreateSlider({ Name = "Field of View", Range = { 40, 120 }, Suffix = "°", CurrentValue = 70, Flag = "world_fov" })
WorldTab:CreateSection("Crosshair", "Right")
WorldTab:CreateToggle({ Name = "Crosshair", Flag = "crosshair" })
WorldTab:CreateToggle({ Name = "Recoil Crosshair", Flag = "crosshair_recoil" })
WorldTab:CreateSlider({ Name = "Crosshair Size", Range = { 2, 30 }, Suffix = "px", CurrentValue = 8, Flag = "crosshair_size" })
WorldTab:CreateSlider({ Name = "Crosshair Gap", Range = { 0, 20 }, Suffix = "px", CurrentValue = 4, Flag = "crosshair_gap" })
WorldTab:CreateColorPicker({ Name = "Crosshair Color", Color = Color3.fromRGB(255, 255, 255), Flag = "crosshair_color" })

Window:CreateTabGroup("Config")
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
ConfigTab:CreateButton({
	Name = "Save configuration",
	Text = "Save",
	Callback = function()
		Window:SaveConfiguration()
		Velo:Notify({ Title = "Configuration saved" })
	end,
})
ConfigTab:CreateButton({
	Name = "Load configuration",
	Text = "Load",
	Callback = function()
		local loaded = Window:LoadConfiguration()
		Velo:Notify({ Title = loaded and "Configuration loaded" or "No saved configuration" })
	end,
})
ConfigTab:CreateButton({
	Name = "Reset configuration",
	Text = "Reset",
	Callback = function()
		Window:ResetConfiguration()
		Velo:Notify({ Title = "Configuration reset" })
	end,
})


local InterfaceTab = Window:CreateTab("Interface", "brush")
InterfaceTab:CreateSection("Interface", "Right")
InterfaceTab:CreateDropdown({
	Name = "Theme",
	Options = { "Dark", "Light", "Amethyst", "Ocean", "Green", "Amber" },
	CurrentOption = "Dark",
	Callback = function(options)
		Window:SetTheme(options[1])
	end,
})
InterfaceTab:CreateToggle({
	Name = "Graphic background",
	CurrentValue = true,
	Callback = function(enabled)
		Window:SetBackground(enabled)
	end,
})
InterfaceTab:CreateSlider({
	Name = "Background opacity",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 40,
	Callback = function(value)
		Window:SetBackgroundTransparency(value / 100)
	end,
})

Window:LoadConfiguration()
