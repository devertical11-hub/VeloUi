local new = import("util/create")

local function label(parent, text, size, key, props)
	local p = {
		BackgroundTransparency = 1,
		Text = text,
		TextSize = size or 14,
		Font = Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left,
		Size = UDim2.new(1, 0, 0, (size or 14) + 6),
		Theme = { TextColor3 = key or "text" },
	}
	for k, v in pairs(props or {}) do
		p[k] = v
	end
	return new("TextLabel", p, parent)
end

return label
