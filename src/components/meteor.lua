local new = import("util/create")
local decorate = import("util/decorate")

local corner = decorate.corner

local function meteor(parent, position)
	local holder = new("Frame", { Position = position, Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 1 }, parent)
	local function streak(x, y, length, width)
		local half = length / 2 * 0.7071
		local bar = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(x - half, y - half),
			Size = UDim2.fromOffset(length, width),
			Rotation = 45,
			Theme = { BackgroundColor3 = "text" },
		}, holder)
		corner(bar, width)
		new("UIGradient", { Transparency = NumberSequence.new(1, 0) }, bar)
	end
	streak(23, 23, 27, 5)
	streak(29, 16, 18, 2)
	streak(16, 29, 18, 2)
	local head = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(23, 23), Size = UDim2.fromOffset(11, 11), Theme = { BackgroundColor3 = "text" } }, holder)
	corner(head, 6)
	return holder
end

return meteor
