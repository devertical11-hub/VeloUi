local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")

local corner = decorate.corner

local function animateButton(button)
	local prop = button.BackgroundTransparency == 1 and "TextTransparency" or "BackgroundTransparency"
	local function fadeTo(value, time)
		tween(button, { [prop] = value }, time)
	end
	button.MouseEnter:Connect(function()
		fadeTo(0.2, 0.12)
	end)
	button.MouseButton1Down:Connect(function()
		fadeTo(0.4, 0.08)
	end)
	button.MouseButton1Up:Connect(function()
		fadeTo(0.2, 0.12)
	end)
	button.MouseLeave:Connect(function()
		fadeTo(0, 0.15)
	end)
end

local function button(parent, text, width, key)
	local b = new("TextButton", {
		Size = UDim2.fromOffset(width or 72, 28),
		Text = text,
		TextSize = 15,
		Font = Enum.Font.GothamMedium,
		Theme = { BackgroundColor3 = key or "hi", TextColor3 = "text" },
	}, parent)
	corner(b, 9)
	animateButton(b)
	return b
end

return { create = button, animate = animateButton }
