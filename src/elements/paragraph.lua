local base = import("elements/container")
local label = import("components/label")
local scroller = import("components/scroller")

local Container, element = base.Container, base.element

function Container:CreateParagraph(options)
	local row, _, left = self:_row(options.Title, 70)
	left:Destroy()
	local title = label(row, options.Title, 14, "text", { Position = UDim2.fromOffset(0, 8) })
	local area = scroller(row, 34)
	area.Position = UDim2.fromOffset(0, 30)
	local body = label(area, options.Content, 13, "sub", {
		Size = UDim2.new(1, -6, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})
	local obj = element(self, { Name = options.Title }, row)
	function obj:Set(new_)
		title.Text, body.Text = new_.Title, new_.Content
	end
	return obj
end
