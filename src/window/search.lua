local Window = import("window/base")
local tween = import("util/tween")

function Window:_filter()
	local tab = self.selected
	if not tab then
		return
	end
	local query = string.lower(self.search.Text)
	local found = false
	for _, section in ipairs(tab.sections) do
		local any = false
		for _, info in ipairs(section.rows) do
			local match = not info.hidden
				and (query == "" or string.find(section.name, query, 1, true) or string.find(info.name, query, 1, true)) ~= nil
			if match then
				info.frame.Visible = true
				any = true
			end
			tween(info.frame, { Size = UDim2.new(1, 0, 0, match and info.height or 0) })
			info.line.Visible = match
			if not match then
				task.delay(0.22, function()
					if info.frame.Size.Y.Offset < 1 then
						info.frame.Visible = false
					end
				end)
			end
		end
		section.frame.Visible = any or #section.rows == 0
		found = found or section.frame.Visible
		local first = true
		for _, info in ipairs(section.rows) do
			if info.line.Visible then
				info.line.Visible = not first
				first = false
			end
		end
	end
	self.empty.Visible = query ~= "" and not found
end
