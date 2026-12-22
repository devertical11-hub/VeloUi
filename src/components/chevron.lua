local new = import("util/create")
local check = import("components/checkmark")

local line = check.line

local function addChevron(head)
	head.TextXAlignment = Enum.TextXAlignment.Left
	head.TextTruncate = Enum.TextTruncate.AtEnd
	new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 28) }, head)
	local chevron = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 14, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1 }, head)
	line(chevron, 2, 4, 6, 8, "sub")(true)
	line(chevron, 6, 8, 10, 4, "sub")(true)
	return chevron
end

return addChevron
