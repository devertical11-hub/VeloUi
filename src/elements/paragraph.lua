local base = import("elements/container")
local label = import("components/label")
local tween = import("util/tween")

local Container, element = base.Container, base.element

function Container:CreateParagraph(options)
	local row, right, left = self:_row(options.Title)
	left:Destroy()
	right:Destroy()

	local title = label(row, options.Title, 14, "text", {
		Position = UDim2.fromOffset(0, 8),
		Size = UDim2.new(1, -6, 0, 20),
	})
	local body = label(row, options.Content, 13, "sub", {
		Position = UDim2.fromOffset(0, 30),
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

	if info then
		info.tightBottom = true
		base.updateLines(self.rows)
	end

	local fitTurn = 0
	local measured = false
	local function fitHeight(animate)
		fitTurn += 1
		local turn = fitTurn
		task.defer(function()
			if turn ~= fitTurn or not row.Parent then
				return
			end
			local bodyHeight = math.ceil(body.TextBounds.Y)
			-- Keep 8px above the title and below the wrapped content.
			local height = math.max(44, 38 + bodyHeight)
			if info then
				info.height = height
				if info.match ~= false and not info.hidden then
					local target = UDim2.new(1, 0, 0, height)
					if animate and measured then
						tween(row, { Size = target }, 0.2, Enum.EasingStyle.Sine)
					else
						row.Size = target
					end
				end
			elseif animate and measured then
				tween(row, { Size = UDim2.new(1, 0, 0, height) }, 0.2, Enum.EasingStyle.Sine)
			else
				row.Size = UDim2.new(1, 0, 0, height)
			end
			measured = true
		end)
	end

	body:GetPropertyChangedSignal("TextBounds"):Connect(function()
		fitHeight(true)
	end)
	fitHeight(false)

	local obj = element(self, { Name = options.Title }, row)
	function obj:Set(new_)
		title.Text, body.Text = new_.Title, new_.Content
		fitHeight(true)
	end
	return obj
end

return Container
