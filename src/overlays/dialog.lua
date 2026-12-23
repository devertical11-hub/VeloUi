local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local fade = import("util/fade")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")

local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad

local function dialog(title, note, height)
	local shade = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 20 }, screen.gui)
	local card = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 16),
		Size = UDim2.fromOffset(320, height),
		Visible = false,
		Theme = { BackgroundColor3 = "pop" },
	}, shade)
	new("UIScale", { Scale = screen.scale }, card)
	corner(card, 18)
	stroke(card, "edge")
	pad(card, 20, 18)
	list(card, 10)
	label(card, title, 18)
	label(card, note, 13, "sub", { TextWrapped = true, Size = UDim2.new(1, 0, 0, 34) })
	tween(shade, { BackgroundTransparency = 0.35 })
	local closed = false
	task.defer(function()
		if closed then
			return
		end
		card.Visible = true
		fade.to(card, false, 0)
		fade.to(card, true, 0.3)
		tween(card, { Position = UDim2.fromScale(0.5, 0.5) }, 0.3)
	end)
	return card, function()
		tween(shade, { BackgroundTransparency = 1 })
		closed = true
		fade.to(card, false, 0.22)
		tween(card, { Position = UDim2.new(0.5, 0, 0.5, 16) })
		task.delay(0.25, function()
			shade:Destroy()
		end)
	end
end

return dialog
