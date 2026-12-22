local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")

local corner = decorate.corner

local function line(parent, x1, y1, x2, y2, key)
	local dx, dy = x2 - x1, y2 - y1
	local length = math.sqrt(dx * dx + dy * dy)
	local bar = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromOffset(x1, y1),
		Size = UDim2.fromOffset(0, 2),
		Rotation = math.deg(math.atan2(dy, dx)),
		Theme = { BackgroundColor3 = key or "text" },
	}, parent)
	corner(bar, 1)
	return function(shown, delayTime)
		task.delay(delayTime or 0, function()
			tween(bar, {
				Position = UDim2.fromOffset(x1 + (shown and dx / 2 or 0), y1 + (shown and dy / 2 or 0)),
				Size = UDim2.fromOffset(shown and length or 0, 2),
				BackgroundTransparency = shown and 0 or 1,
			}, 0.11, Enum.EasingStyle.Sine)
		end)
	end
end

local function checkmark(parent, position, key)
	local holder = new("Frame", { Position = position, Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1 }, parent)
	local first = line(holder, 2, 6, 5, 9, key)
	local second = line(holder, 5, 9, 10, 3, key)
	return function(shown)
		first(shown, 0)
		second(shown, shown and 0.1 or 0)
	end
end

return { line = line, create = checkmark }
