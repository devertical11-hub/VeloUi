local Velo = import("core/library")
local dialog = import("overlays/dialog")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")

local corner = decorate.corner

local function loadingScreen(title, subtitle)
	local card, close = dialog(title, subtitle, 118)
	local track = new("Frame", { Size = UDim2.new(1, 0, 0, 4), Theme = { BackgroundColor3 = "hi" } }, card)
	corner(track, 2)
	local fill = new("Frame", { Size = UDim2.fromScale(0, 1), Theme = { BackgroundColor3 = "accent" } }, track)
	corner(fill, 2)
	tween(fill, { Size = UDim2.fromScale(1, 1) }, 1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
	task.wait(1.35)
	close()
end

function Velo:ShowLoading(title, subtitle)
	task.spawn(loadingScreen, title, subtitle)
end

return loadingScreen
