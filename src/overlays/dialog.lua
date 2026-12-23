local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local cards = import("components/card")

local function dialog(title, note)
	local shade = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 20 }, screen.gui)
	local card, body = cards.create(shade, title, note)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.Position = UDim2.new(0.5, 0, 0.5, 16)
	card.Size = UDim2.fromOffset(300, card.Size.Y.Offset)
	new("UIScale", { Scale = screen.toastScale.Scale }, card)
	tween(shade, { BackgroundTransparency = 0.35 })
	groupFade(card, true, 0.25, cards.edge)
	tween(card, { Position = UDim2.fromScale(0.5, 0.5) }, 0.3)
	return body, function()
		tween(shade, { BackgroundTransparency = 1 })
		groupFade(card, false, 0.2)
		tween(card, { Position = UDim2.new(0.5, 0, 0.5, 16) })
		task.delay(0.25, function()
			shade:Destroy()
		end)
	end
end

return dialog
