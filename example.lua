local Velo = loadstring(game:HttpGet("https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/Velo.lua"))()
Velo.AssetsURL = "https://raw.githubusercontent.com/devertical11-hub/VeloUi/main/assets/"

local Window = Velo:CreateWindow({
	Name = "Velo",
	LoadingTitle = "Velo",
	LoadingSubtitle = "Loading interface",
	ToggleUIKeybind = "Shift",
	SearchKeybind = "K",
	Background = true,
	ConfigurationSaving = { Enabled = true, FolderName = "Velo", FileName = "combat" },
})

Window:CreateTabGroup("Combat")
local Combat = Window:CreateTab("Combat", "target")

Combat:CreateSection("Aimbot", "Left")
local Aimbot = Combat:CreateToggle({
	Name = "Aimbot",
	Flag = "aimbot_enabled",
})
local AimbotOptions = Aimbot:AddOptions()
AimbotOptions:CreateKeybind({
	Name = "Keybind",
	CurrentKeybind = "None",
	Flag = "aimbot_key",
})
AimbotOptions:CreateDropdown({
	Name = "Mode",
	Options = { "Hold", "Toggle", "Always" },
	CurrentOption = "Hold",
	Flag = "aimbot_mode",
})
AimbotOptions:CreateToggle({
	Name = "Visibility Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "aimbot_visibility",
})
AimbotOptions:CreateToggle({
	Name = "Team Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "aimbot_team",
})
AimbotOptions:CreateSlider({
	Name = "FOV Radius",
	Range = { 0, 360 },
	Suffix = "°",
	CurrentValue = 128,
	Flag = "aimbot_fov",
})
AimbotOptions:CreateColorPicker({
	Name = "FOV Color",
	Color = Color3.fromRGB(255, 255, 255),
	Flag = "aimbot_fov_color",
})
Combat:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso" },
	CurrentOption = "Head",
	Flag = "aimbot_target_part",
})
Combat:CreateSlider({
	Name = "Smoothness",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 80,
	Flag = "aimbot_smoothness",
})

Combat:CreateSection("Silent Aim", "Right")
local SilentAim = Combat:CreateToggle({
	Name = "Silent Aim",
	Flag = "silent_aim_enabled",
})
local SilentOptions = SilentAim:AddOptions()
SilentOptions:CreateKeybind({
	Name = "Keybind",
	CurrentKeybind = "None",
	Flag = "silent_aim_key",
})
SilentOptions:CreateDropdown({
	Name = "Mode",
	Options = { "Hold", "Toggle", "Always" },
	CurrentOption = "Hold",
	Flag = "silent_aim_mode",
})
SilentOptions:CreateToggle({
	Name = "Ignore Walls",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "silent_aim_ignore_walls",
})
SilentOptions:CreateToggle({
	Name = "Visibility Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "silent_aim_visibility",
})
SilentOptions:CreateSlider({
	Name = "FOV Radius",
	Range = { 0, 360 },
	Suffix = "°",
	CurrentValue = 128,
	Flag = "silent_aim_fov",
})
SilentOptions:CreateColorPicker({
	Name = "FOV Color",
	Color = Color3.fromRGB(255, 255, 255),
	Flag = "silent_aim_fov_color",
})
Combat:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso" },
	CurrentOption = "Head",
	Flag = "silent_aim_target_part",
})
Combat:CreateSlider({
	Name = "Hit Chance",
	Range = { 0, 100 },
	Suffix = "%",
	CurrentValue = 100,
	Flag = "silent_aim_hit_chance",
})

Combat:CreateSection("Triggerbot", "Left")
local Triggerbot = Combat:CreateToggle({
	Name = "Triggerbot",
	Flag = "triggerbot_enabled",
})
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
TriggerOptions:CreateToggle({
	Name = "Team Check",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "triggerbot_team",
})
TriggerOptions:CreateDropdown({
	Name = "Target Part",
	Options = { "Head", "HumanoidRootPart", "Torso" },
	CurrentOption = "Head",
	Flag = "triggerbot_target_part",
})
Combat:CreateSlider({
	Name = "Delay",
	Range = { 0, 1000 },
	Suffix = "ms",
	CurrentValue = 0,
	Flag = "triggerbot_delay",
})
Combat:CreateToggle({
	Name = "Burst",
	Style = "Checkbox",
	CurrentValue = false,
	Flag = "triggerbot_burst",
})

Window:LoadConfiguration()
