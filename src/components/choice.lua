local painter = import("core/theme")
local buttons = import("components/button")
local check = import("components/checkmark")
local tween = import("util/tween")
local decorate = import("util/decorate")

local theme, paint = painter.theme, painter.paint
local button, checkmark, pad = buttons.create, check.create, decorate.pad

local function choiceItem(parent, text)
	local item = button(parent, text, 140, "pop")
	item.Size = UDim2.new(1, 0, 0, 30)
	item.TextXAlignment = Enum.TextXAlignment.Left
	pad(item, 9)
	local tick = checkmark(item, UDim2.new(1, -12, 0.5, -6))
	item.MouseEnter:Connect(function()
		tween(item, { BackgroundColor3 = theme.hi }, 0.15)
	end)
	item.MouseLeave:Connect(function()
		tween(item, { BackgroundColor3 = theme.pop }, 0.15)
	end)
	return item, function(on)
		paint(item, { TextColor3 = on and "text" or "sub" })
		tick(on)
	end
end

return choiceItem
