local Velo = import("core/library")
local painter = import("core/theme")
local screen = import("core/screen")
local connections = import("core/connections")
local tween = import("util/tween")
local fade = import("util/fade")
local popups = import("components/popup")
local Window = import("window/base")

local painted, refreshers = painter.painted, painter.refreshers
local closePopup = popups.close

function Window:Destroy()
	if self.destroyed or not screen.gui then
		return
	end
	self.destroyed = true
	closePopup()
	fade.to(screen.gui, false, 0.22)
	tween(self.scale, { Scale = screen.scale * 0.94 }, 0.25)
	task.delay(0.3, function()
		for _, c in ipairs(connections.list) do
			c:Disconnect()
		end
		table.clear(connections.list)
		table.clear(painted)
		table.clear(refreshers)
		table.clear(Velo.Flags)
		screen.gui:Destroy()
		screen.gui = nil
	end)
end
