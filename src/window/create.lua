local Velo = import("core/library")
local painter = import("core/theme")
local screen = import("core/screen")
local loadingScreen = import("overlays/loading")
local keySystem = import("overlays/keySystem")
local joinPrompt = import("overlays/discord")
local Window = import("window/base")
local buildLayout = import("window/layout")
local buildHeader = import("window/header")
local bindInput = import("window/input")
import("window/background")

local function keyName(key, default)
	if typeof(key) == "EnumItem" then
		return key.Name
	end
	return key or default
end

function Velo:CreateWindow(options)
	screen.ensure()
	local config = options.ConfigurationSaving or {}
	local folder = config.FolderName or "Velo"
	if options.Theme then
		for key, color in pairs(Velo.Themes[options.Theme] or options.Theme) do
			painter.theme[key] = color
		end
	end
	if options.LoadingTitle then
		loadingScreen(options.LoadingTitle, options.LoadingSubtitle or "")
	end
	if options.KeySystem then
		keySystem(options.KeySettings, folder)
	end

	local window = setmetatable({
		tabs = {},
		background = { enabled = true, transparency = 0.4 },
		order = 0,
		keybinds = {},
		defaults = {},
		visible = true,
		saving = config.Enabled == true,
		folder = folder,
		fileName = config.FileName or "config",
		profile = (options.Profiles and options.Profiles[1]) or "default",
		toggleBind = keyName(options.ToggleUIKeybind, "Shift"),
		searchBind = keyName(options.SearchKeybind, "K"),
	}, Window)

	local frame, header, logo, grip = buildLayout(window, options)
	buildHeader(window, options, header)
	window:SetBackgroundTransparency(window.background.transparency)
	if options.Background ~= nil then
		window:SetBackground(options.Background)
	else
		window:SetBackground(true)
	end
	bindInput(window, frame, header, logo, grip)

	task.defer(function()
		if not window.destroyed and window.visible then
			window:_animate(true)
		end
	end)

	joinPrompt(options.Discord, folder)

	return window
end
