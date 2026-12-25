local new = import("util/create")

local function scroller(parent, height)
	return new("ScrollingFrame", {
		Size = UDim2.new(1, 0, 0, height),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 0,
		ScrollBarImageTransparency = 1,
		Theme = { ScrollBarImageColor3 = "edge" },
	}, parent)
end

return scroller
