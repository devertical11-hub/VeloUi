local new = import("util/create")

local function corner(obj, radius)
	new("UICorner", { CornerRadius = typeof(radius) == "UDim" and radius or UDim.new(0, radius or 10) }, obj)
end

local function stroke(obj, key)
	new("UIStroke", { Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = key or "line" } }, obj)
end

local function pad(obj, x, y)
	new("UIPadding", {
		PaddingLeft = UDim.new(0, x),
		PaddingRight = UDim.new(0, x),
		PaddingTop = UDim.new(0, y or 0),
		PaddingBottom = UDim.new(0, y or 0),
	}, obj)
end

return { corner = corner, stroke = stroke, pad = pad }
