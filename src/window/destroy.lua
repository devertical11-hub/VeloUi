local Velo = import("core/library")
local painter = import("core/theme")
local screen = import("core/screen")
local connections = import("core/connections")
local groupFade = import("util/groupFade")
local popups = import("components/popup")
local Window = import("window/base")

local painted, refreshers = painter.painted, painter.refreshers
local closePopup = popups.close

function Window:Destroy()
	if self.destroyed or not screen.gui then
		return
	end
	closePopup()
	self:SetVisibility(false)
	self.destroyed = true
	for _, holder in ipairs(screen.toasts:GetChildren()) do
		local card = holder:FindFirstChildOfClass("CanvasGroup")
		if card then
			groupFade(card, false, 0.18)
		end
	end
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
