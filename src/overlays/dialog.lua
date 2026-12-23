local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")

local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad

local function dialog(title, note, height)
	local shade = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 20 }, screen.gui)
	local card = new("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 16),
		Size = UDim2.fromOffset(320, height),
		GroupTransparency = 1,
		Theme = { BackgroundColor3 = "pop" },
	}, shade)
	new("UIScale", { Scale = screen.scale }, card)
	corner(card, 18)
	stroke(card, "edge")
	card:FindFirstChildOfClass("UIStroke").Transparency = 1
	pad(card, 20, 18)
	list(card, 10)
	label(card, title, 18)
	label(card, note, 13, "sub", { TextWrapped = true, Size = UDim2.new(1, 0, 0, 34) })
	tween(shade, { BackgroundTransparency = 0.35 })
	groupFade(card, true, 0.25)
	tween(card, { Position = UDim2.fromScale(0.5, 0.5) }, 0.3)
	return card, function()
		tween(shade, { BackgroundTransparency = 1 })
		groupFade(card, false, 0.2)
		tween(card, { Position = UDim2.new(0.5, 0, 0.5, 16) })
		task.delay(0.25, function()
			shade:Destroy()
		end)
	end
end

return dialog
