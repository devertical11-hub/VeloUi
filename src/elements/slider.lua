local base = import("elements/container")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local textbox = import("components/textbox")
local draggable = import("components/draggable")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed
local corner = decorate.corner

function Container:CreateSlider(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name)
	local obj = element(self, options, row, left, text)
	local min, max = options.Range[1], options.Range[2]
	local step = options.Increment or 1
	local track = new("TextButton", { Size = UDim2.fromOffset(80, 16), Theme = { BackgroundColor3 = "edge" } }, right)
	corner(track, 6)
	local clip = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundTransparency = 1, ClipsDescendants = true }, track)
	local fill = new("Frame", { Size = UDim2.fromOffset(80, 16), Theme = { BackgroundColor3 = "accent" } }, clip)
	corner(fill, 6)
	local value = textbox(right, "", "", 56)

	local function show()
		value.Text = obj.CurrentValue == 0 and "Auto" or tostring(obj.CurrentValue) .. (options.Suffix or "")
		local alpha = max > min and (obj.CurrentValue - min) / (max - min) or 0
		tween(clip, { Size = UDim2.fromScale(alpha, 1) }, 0.3)
	end

	function obj:Set(n)
		n = math.clamp(min + math.floor((n - min) / step + 0.5) * step, min, max)
		n = math.floor(n * 1000 + 0.5) / 1000
		local different = n ~= self.CurrentValue
		self.CurrentValue = n
		show()
		if different then
			run(options.Callback, n)
			changed(window)
		end
	end
	function obj:Serialize()
		return self.CurrentValue
	end

	draggable(track, function(position, began)
		if began then
			tween(fill, { BackgroundTransparency = 0.15 }, 0.15)
		end
		local alpha = math.clamp((position.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
		obj:Set(min + (max - min) * alpha)
	end, function()
		tween(fill, { BackgroundTransparency = 0 }, 0.15)
	end)
	value.FocusLost:Connect(function()
		local n = tonumber(string.match(value.Text, "-?[%d%.]+"))
		if n then
			obj:Set(n)
		end
		show()
	end)
	obj.CurrentValue = math.clamp(options.CurrentValue or min, min, max)
	show()
	register(window, obj, options)
	return obj
end
