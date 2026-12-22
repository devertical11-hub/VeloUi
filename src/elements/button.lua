local base = import("elements/container")
local painter = import("core/theme")
local new = import("util/create")
local tween = import("util/tween")
local label = import("components/label")
local buttons = import("components/button")
local run = import("util/run")

local Container, element = base.Container, base.element
local theme = painter.theme
local button = buttons.create

function Container:CreateButton(options)
	local row, right, left, text = self:_row(options.Name)
	local self_ = element(self, options, row, left, text)
	if options.Arrow then
		local hit = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 3 }, row)
		local slot = new("Frame", { Size = UDim2.fromOffset(16, 28), BackgroundTransparency = 1 }, right)
		local arrow = label(slot, "›", 20, "sub", { Size = UDim2.fromScale(1, 1) })
		hit.MouseEnter:Connect(function()
			tween(arrow, { Position = UDim2.fromOffset(4, 0), TextColor3 = theme.text }, 0.15)
		end)
		hit.MouseLeave:Connect(function()
			tween(arrow, { Position = UDim2.new(), TextColor3 = theme.sub }, 0.15)
		end)
		hit.MouseButton1Click:Connect(function()
			run(options.Callback)
		end)
		return self_
	end
	local b = button(right, options.Text or "Run", 72)
	b.MouseButton1Click:Connect(function()
		run(options.Callback)
	end)
	return self_
end
