local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local fade = import("util/fade")
local decorate = import("util/decorate")

local corner, stroke = decorate.corner, decorate.stroke
local popup

local function closePopup()
	local p = popup
	if not p then
		return
	end
	popup = nil
	p.catcher:Destroy()
	fade.to(p.frame, false, 0.18)
	tween(p.frame, { Position = p.frame.Position - UDim2.fromOffset(0, 6) }, 0.18)
	task.delay(0.2, function()
		fade.reset(p.frame)
		if p.cleanup then
			p.cleanup()
		end
		p.frame:Destroy()
	end)
end

local function openPopup(anchor, width, height, build, toRight)
	closePopup()
	local catcher = new("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1 }, screen.overlay)
	catcher.MouseButton1Click:Connect(closePopup)

	local at = anchor.AbsolutePosition - screen.overlay.AbsolutePosition
	local size, bounds = anchor.AbsoluteSize, screen.overlay.AbsoluteSize
	local x = toRight and at.X + size.X + 10 or at.X + size.X - width * screen.scale
	local y = toRight and at.Y - 10 or at.Y + size.Y + 6
	x = math.clamp(x, 8, math.max(8, bounds.X - width * screen.scale - 8))
	y = math.clamp(y, 8, math.max(8, bounds.Y - height * screen.scale - 8))

	local frame = new("Frame", {
		Position = UDim2.fromOffset(x - (toRight and 8 or 0), y - (toRight and 0 or 6)),
		Size = UDim2.fromOffset(width, height),
		ZIndex = 2,
		Active = true,
		Theme = { BackgroundColor3 = "pop" },
	}, screen.overlay)
	corner(frame, 14)
	stroke(frame, "edge")
	local grow = new("UIScale", { Scale = screen.scale * 0.95 }, frame)
	local cleanup = build(frame)
	popup = { frame = frame, catcher = catcher, width = width, cleanup = cleanup }
	tween(grow, { Scale = screen.scale }, 0.18)
	fade.to(frame, false, 0)
	fade.to(frame, true, 0.18)
	tween(frame, { Position = UDim2.fromOffset(x, y) }, 0.18)
	return catcher
end

return { open = openPopup, close = closePopup }
