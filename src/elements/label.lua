local base = import("elements/container")
local tween = import("util/tween")

local Container, element = base.Container, base.element

function Container:CreateLabel(value)
	local row, _, left, text = self:_row(value)
	local obj = element(self, { Name = value }, row, left, text)
	function obj:Set(v)
		text.Text = v
		text.TextTransparency = 1
		tween(text, { TextTransparency = 0 })
	end
	return obj
end
