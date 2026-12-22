local Velo = import("core/library")
local painter = import("core/theme")
local screen = import("core/screen")
local tween = import("util/tween")
local popups = import("components/popup")
local Window = import("window/base")

local theme, painted, refreshers = painter.theme, painter.painted, painter.refreshers
local closePopup = popups.close

function Window:SetTheme(name)
	local colors = type(name) == "table" and name or Velo.Themes[name]
	if not colors then
		return
	end
	for key, color in pairs(colors) do
		theme[key] = color
	end
	for obj, map in pairs(painted) do
		if obj.Parent then
			for prop, key in pairs(map) do
				tween(obj, { [prop] = theme[key] }, 0.3)
			end
		end
	end
	for refresh in pairs(refreshers) do
		refresh()
	end
	if self.selected then
		self:SelectTab(self.selected)
	end
end
Window.ModifyTheme = Window.SetTheme

function Window:SetVisibility(visible)
	closePopup()
	self.visible = visible
	self.opener.Visible = not visible
	if visible then
		self.frame.Visible = true
	end
	tween(self.frame, { GroupTransparency = visible and 0 or 1 }, 0.25)
	tween(self.scale, { Scale = screen.scale * (visible and 1 or 0.92) }, 0.3)
	if not visible then
		task.delay(0.3, function()
			if not self.visible then
				self.frame.Visible = false
			end
		end)
	end
end

function Window:Minimize()
	closePopup()
	self.minimized = not self.minimized
	self.sidebar.Visible = true
	self.pages.Visible = true
	tween(self.frame, { Size = UDim2.fromOffset(900, self.minimized and 66 or 700) }, 0.35)
	if self.minimized then
		task.delay(0.35, function()
			if self.minimized then
				self.sidebar.Visible = false
				self.pages.Visible = false
			end
		end)
	end
end
