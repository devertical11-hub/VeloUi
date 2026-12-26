local base = import("elements/container")

local Container, element = base.Container, base.element

function Container:CreateDivider()
	local row = self:_row("", 14)
	for _, info in ipairs(self.rows) do
		if info.frame == row then
			info.divider = true
			break
		end
	end
	base.updateLines(self.rows)
	return element(self, { Name = "" }, row)
end
