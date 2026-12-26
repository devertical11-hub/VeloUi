local base = import("elements/container")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local buttons = import("components/button")
local popups = import("components/popup")
local addChevron = import("components/chevron")
local choiceItem = import("components/choice")
local list = import("util/layout")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed
local pad = decorate.pad
local button = buttons.create
local openPopup, closePopup = popups.open, popups.close

function Container:CreateDropdown(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name)
	local obj = element(self, options, row, left, text)
	local multi = options.MultipleOptions
	local choices = table.clone(options.Options)
	local head = button(right, "", 146)
	local chevron = addChevron(head)

	local function selection(v)
		if type(v) == "string" then
			v = { v }
		end
		return table.clone(v or {})
	end
	local function show()
		head.Text = #obj.CurrentOption > 0 and table.concat(obj.CurrentOption, ", ") or "None"
	end

	function obj:Set(v)
		self.CurrentOption = selection(v)
		show()
		run(options.Callback, table.clone(self.CurrentOption))
		changed(window)
	end
	function obj:Refresh(newChoices)
		choices = table.clone(newChoices)
		closePopup()
	end
	function obj:Serialize()
		return table.clone(self.CurrentOption)
	end

	head.MouseButton1Click:Connect(function()
		local height = math.min(#choices, 7) * 32 + 10
		local opened = openPopup(head, 160, height, function(frame)
			local scroll = new("ScrollingFrame", {
				Size = UDim2.new(1, 0, 0, height),
				BackgroundTransparency = 1,
				CanvasSize = UDim2.fromOffset(0, #choices * 32 + 10),
				ScrollBarThickness = 0,
		ScrollBarImageTransparency = 1,
			}, frame)
			pad(scroll, 5, 5)
			list(scroll, 2)
			for _, choice in ipairs(choices) do
				local item, setOn = choiceItem(scroll, choice)
				local function mark()
					setOn(table.find(obj.CurrentOption, choice) ~= nil)
				end
				mark()
				item.MouseButton1Click:Connect(function()
					if multi then
						local now = table.clone(obj.CurrentOption)
						local i = table.find(now, choice)
						if i then
							table.remove(now, i)
						else
							table.insert(now, choice)
						end
						obj:Set(now)
						mark()
					else
						obj:Set(choice)
						closePopup()
					end
				end)
			end
		end)
		if not opened then
			tween(chevron, { Rotation = 0 }, 0.15)
			return
		end
		tween(chevron, { Rotation = 180 }, 0.15)
		opened.Destroying:Connect(function()
			tween(chevron, { Rotation = 0 }, 0.15)
		end)
	end)
	obj.CurrentOption = selection(options.CurrentOption)
	show()
	register(window, obj, options)
	return obj
end
