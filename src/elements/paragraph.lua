local base = import("elements/container")
local label = import("components/label")

local Container, element = base.Container, base.element

function Container:CreateParagraph(options)
	local row, right, left = self:_row(options.Title)
	left:Destroy()
	right:Destroy()

	local title = label(row, options.Title, 14, "text", {
		Position = UDim2.fromOffset(0, 4),
		Size = UDim2.new(1, -6, 0, 20),
	})
	local body = label(row, options.Content, 13, "sub", {
		Position = UDim2.fromOffset(0, 25),
		Size = UDim2.new(1, -6, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
	})

	local info
	for _, item in ipairs(self.rows) do
		if item.frame == row then
			info = item
			break
		end
	end

	local function fitHeight()
		task.defer(function()
			if not row.Parent then
				return
			end
			local height = math.max(44, 29 + math.ceil(body.TextBounds.Y))
			if info then
				info.height = height
				if info.match ~= false and not info.hidden then
					row.Size = UDim2.new(1, 0, 0, height)
				end
			else
				row.Size = UDim2.new(1, 0, 0, height)
			end
		end)
	end

	body:GetPropertyChangedSignal("TextBounds"):Connect(fitHeight)
	fitHeight()

	local obj = element(self, { Name = options.Title }, row)
	function obj:Set(new_)
		title.Text, body.Text = new_.Title, new_.Content
		fitHeight()
	end
	return obj
end

return Container
