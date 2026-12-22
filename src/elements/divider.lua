local base = import("elements/container")

local Container, element = base.Container, base.element

function Container:CreateDivider()
	local row = self:_row("", 14)
	local obj = element(self, { Name = "" }, row)
	return obj
end
