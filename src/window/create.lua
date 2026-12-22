local Velo = import("core/library")
local painter = import("core/theme")
local screen = import("core/screen")
local font = import("assets/font")
local tween = import("util/tween")
local loadingScreen = import("overlays/loading")
local keySystem = import("overlays/keySystem")
local joinPrompt = import("overlays/discord")
local Window = import("window/base")
local buildLayout = import("window/layout")
local buildHeader = import("window/header")
local bindInput = import("window/input")

function Velo:CreateWindow(options)
	screen.ensure()
	font.load()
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
		order = 0,
		keybinds = {},
		defaults = {},
		visible = true,
		saving = config.Enabled == true,
		folder = folder,
		fileName = config.FileName or "config",
		profile = (options.Profiles and options.Profiles[1]) or "default",
		toggleKey = options.ToggleUIKeybind or "K",
	}, Window)

	local frame, header, logo = buildLayout(window, options)
	buildHeader(window, options, header)
	bindInput(window, frame, header, logo)

	tween(frame, { GroupTransparency = 0 }, 0.3)
	tween(window.scale, { Scale = screen.scale }, 0.4)

	joinPrompt(options.Discord, folder)

	return window
end
