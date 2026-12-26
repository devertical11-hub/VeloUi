local Velo = import("core/library")
local painter = import("core/theme")
local tween = import("util/tween")
local new = import("util/create")
local decorate = import("util/decorate")
local popups = import("components/popup")
local Window = import("window/base")

local theme, painted, refreshers = painter.theme, painter.painted, painter.refreshers
local closeAllPopups = popups.closeAll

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

-- While animating, the content sits in a CanvasGroup so it fades as one picture.
local function stage(frame)
	local canvas = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), GroupTransparency = frame.Visible and 0 or 1, Theme = { BackgroundColor3 = "base" } })
	decorate.corner(canvas, 26)
	for _, child in ipairs(frame:GetChildren()) do
		if child:IsA("GuiObject") then
			child.Parent = canvas
		end
	end
	canvas.Parent = frame
	frame.BackgroundTransparency = 1
	return canvas
end

local function unstage(window)
	local frame, canvas = window.frame, window.stage
	window.stage = nil
	for _, child in ipairs(canvas:GetChildren()) do
		if child:IsA("GuiObject") then
			child.Parent = frame
		end
	end
	frame.BackgroundTransparency = 0
	local stroke = frame:FindFirstChildOfClass("UIStroke")
	if stroke then
		stroke.Transparency = 0
	end
	canvas:Destroy()
end

function Window:_animate(visible)
	local frame = self.frame
	if not visible and not frame.Visible then
		return
	end
	self.turn = (self.turn or 0) + 1
	local turn = self.turn
	if not self.stage then
		if frame.Visible or not self.home then
			self.home = frame.Position
		end
		self.stage = stage(frame)
	end
	local stroke = frame:FindFirstChildOfClass("UIStroke")
	local shadow = frame:FindFirstChildOfClass("UIShadow")
	local low = self.home + UDim2.fromOffset(0, 18)
	if not frame.Visible then
		if stroke then
			stroke.Transparency = 1
		end
		if shadow then
			shadow.Transparency = 1
		end
		frame.Position = low
		frame.Visible = true
	end
	local time = visible and 0.28 or 0.18
	local direction = visible and Enum.EasingDirection.Out or Enum.EasingDirection.In
	tween(frame, { Position = visible and self.home or low }, time, Enum.EasingStyle.Quart, direction)
	tween(self.stage, { GroupTransparency = visible and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
	if stroke then
		tween(stroke, { Transparency = visible and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
	end
	if shadow then
		tween(shadow, { Transparency = visible and 0.62 or 1 }, time, Enum.EasingStyle.Sine, direction)
	end
	task.delay(time + 0.05, function()
		if self.turn ~= turn or not self.stage then
			return
		end
		if not visible then
			frame.Visible = false
			frame.Position = self.home
		end
		unstage(self)
	end)
end

function Window:SetVisibility(visible)
	if self.destroyed or visible == self.visible then
		return
	end
	closeAllPopups()
	self.visible = visible
	self:_animate(visible)
end

function Window:SetToggleKey(key)
	self.toggleBind = typeof(key) == "EnumItem" and key.Name or key
end

function Window:Minimize()
	self:SetVisibility(false)
end
