local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")

local corner = decorate.corner

local function animateButton(button)
	local scale = new("UIScale", {}, button)
	button.MouseEnter:Connect(function()
		tween(scale, { Scale = 1.04 }, 0.15)
	end)
	button.MouseButton1Down:Connect(function()
		tween(scale, { Scale = 0.92 }, 0.1)
	end)
	local function release()
		tween(scale, { Scale = 1 }, 0.25, Enum.EasingStyle.Back)
	end
	button.MouseButton1Up:Connect(release)
	button.MouseLeave:Connect(release)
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
