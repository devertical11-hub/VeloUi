local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local decorate = import("util/decorate")

local corner, stroke = decorate.corner, decorate.stroke
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local popup

local function closePopup()
	local p = popup
	if not p then
		return
	end
	popup = nil
	p.catcher:Destroy()
	groupFade(p.frame, false, 0.16)
	tween(p.frame, { Position = p.frame.Position - UDim2.fromOffset(0, 6) }, 0.18)
	task.delay(0.2, function()
		if p.cleanup then
			p.cleanup()
		end
		p.frame:Destroy()
	end)
end

local function openPopup(anchor, width, height, build, toRight)
	closePopup()
	local catcher = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1 }, screen.overlay)


	local at = anchor.AbsolutePosition - screen.overlay.AbsolutePosition
	local size, bounds = anchor.AbsoluteSize, screen.overlay.AbsoluteSize
	local x = toRight and at.X + size.X + 10 or at.X + size.X - width * screen.scale
	local y = toRight and at.Y - 10 or at.Y + size.Y + 6
	x = math.clamp(x, 8, math.max(8, bounds.X - width * screen.scale - 8))
	y = math.clamp(y, 8, math.max(8, bounds.Y - height * screen.scale - 8))

	local frame = new("CanvasGroup", {
		Position = UDim2.fromOffset(x - (toRight and 8 or 0), y - (toRight and 0 or 6)),
		Size = UDim2.fromOffset(width, height),
		GroupTransparency = 1,
		ZIndex = 2,
		Active = true,
		Theme = { BackgroundColor3 = "pop" },
	}, screen.overlay)
	corner(frame, 14)
	stroke(frame, "edge")
	frame:FindFirstChildOfClass("UIStroke").Transparency = 1
	new("UIScale", { Scale = screen.scale }, frame)
	local cleanup = build(frame)
	-- The overlay can receive the same click as a popup control. Only close when the
	-- pointer is actually outside the popup, using mouse coordinates at click time.
	catcher.MouseButton1Click:Connect(function()
		local position = UserInputService:GetMouseLocation()
		local inset = GuiService:GetGuiInset()
		local popupPosition, popupSize = frame.AbsolutePosition, frame.AbsoluteSize
		local x, y = position.X, position.Y
		if not screen.gui.IgnoreGuiInset then
			x -= inset.X
			y -= inset.Y
		end
		local inside = x >= popupPosition.X and x <= popupPosition.X + popupSize.X
			and y >= popupPosition.Y and y <= popupPosition.Y + popupSize.Y
		if not inside then
			closePopup()
		end
	end)
	popup = { frame = frame, catcher = catcher, width = width, cleanup = cleanup }
	groupFade(frame, true, 0.18)
	tween(frame, { Position = UDim2.fromOffset(x, y) }, 0.18)
	return catcher
end

return { open = openPopup, close = closePopup }
