local base = import("elements/container")
local painter = import("core/theme")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local buttons = import("components/button")
local check = import("components/checkmark")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed
local theme, refreshers = painter.theme, painter.refreshers
local corner, stroke = decorate.corner, decorate.stroke
local animateButton, checkmark = buttons.animate, check.create

function Container:CreateToggle(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name)
	local obj = element(self, options, row, left, text)
	local isSwitch = options.Style ~= "Checkbox"
	local box = new("TextButton", { Size = isSwitch and UDim2.fromOffset(36, 21) or UDim2.fromOffset(20, 20) }, right)
	corner(box, isSwitch and UDim.new(0.5, 0) or 7)
	local mark
	if isSwitch then
		mark = new("Frame", { Size = UDim2.fromOffset(15, 15), Position = UDim2.fromOffset(3, 3) }, box)
		corner(mark, UDim.new(0.5, 0))
	else
		stroke(box, "edge")
		mark = checkmark(box, UDim2.fromOffset(4, 4), "on")
	end
	animateButton(box)
	obj.CurrentValue = options.CurrentValue == true

	local function refresh()
		local on = obj.CurrentValue
		tween(box, { BackgroundColor3 = on and theme.accent or (isSwitch and theme.edge or theme.card) })
		if isSwitch then
			tween(mark, { Position = UDim2.fromOffset(on and 18 or 3, 3), BackgroundColor3 = on and theme.on or theme.sub }, 0.25, Enum.EasingStyle.Back)
		else
			mark(on)
		end
	end
	refreshers[refresh] = box

	function obj:Set(value)
		self.CurrentValue = value == true
		refresh()
		run(options.Callback, self.CurrentValue)
		changed(window)
	end
	function obj:Serialize()
		return self.CurrentValue
	end
	box.MouseButton1Click:Connect(function()
		obj:Set(not obj.CurrentValue)
	end)
	refresh()
	register(window, obj, options)
	return obj
end
