local base = import("elements/container")
local textbox = import("components/textbox")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed

function Container:CreateInput(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name)
	local obj = element(self, options, row, left, text)
	local box = textbox(right, options.CurrentValue or "", options.PlaceholderText, 140)
	obj.CurrentValue = box.Text
	function obj:Set(v)
		self.CurrentValue = tostring(v)
		box.Text = self.CurrentValue
		run(options.Callback, self.CurrentValue)
		changed(window)
	end
	function obj:Serialize()
		return self.CurrentValue
	end
	box.FocusLost:Connect(function()
		if box.Text ~= obj.CurrentValue then
			obj:Set(box.Text)
			if options.RemoveTextAfterFocusLost then
				box.Text, obj.CurrentValue = "", ""
			end
		end
	end)
	register(window, obj, options)
	return obj
end
