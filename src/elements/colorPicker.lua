local base = import("elements/container")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local buttons = import("components/button")
local textbox = import("components/textbox")
local popups = import("components/popup")
local draggable = import("components/draggable")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed
local corner, stroke = decorate.corner, decorate.stroke
local animateButton = buttons.animate
local openPopup = popups.open

function Container:CreateColorPicker(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name, 28)
	local obj = element(self, options, row, left, text)
	local swatch = new("TextButton", { Size = UDim2.fromOffset(22, 22), BackgroundColor3 = options.Color or Color3.new(1, 1, 1) }, right)
	corner(swatch, 7)
	stroke(swatch, "edge")
	animateButton(swatch)
	obj.Color = swatch.BackgroundColor3
	local sync

	function obj:Set(color)
		self.Color = color
		tween(swatch, { BackgroundColor3 = color })
		if sync then
			sync()
		end
		run(options.Callback, color)
		changed(window)
	end
	function obj:Serialize()
		return self.Color:ToHex()
	end

	swatch.MouseButton1Click:Connect(function()
		openPopup(swatch, 200, 246, function(frame)
			local h, s, v = obj.Color:ToHSV()
			local radius = 75
			local wheel = new("TextButton", { Position = UDim2.fromOffset(25, 14), Size = UDim2.fromOffset(150, 150), BackgroundTransparency = 1 }, frame)
			for y = 0, 149 do
				local dy = y + 0.5 - radius
				local half = math.floor(math.sqrt(radius * radius - dy * dy) + 0.5)
				local stops = {}
				for i = 0, 16 do
					local dx = (i / 8 - 1) * half
					local hue = (math.atan2(dy, dx) / (math.pi * 2)) % 1
					local saturation = math.min(math.sqrt(dx * dx + dy * dy) / radius, 1)
					table.insert(stops, ColorSequenceKeypoint.new(i / 16, Color3.fromHSV(hue, saturation, 1)))
				end
				local line = new("Frame", {
					Position = UDim2.fromOffset(radius - half, y),
					Size = UDim2.fromOffset(half * 2, y < 149 and 2 or 1),
					BackgroundColor3 = Color3.new(1, 1, 1),
				}, wheel)
				new("UIGradient", { Color = ColorSequence.new(stops) }, line)
			end
			local dim = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, ZIndex = 2 }, wheel)
			corner(dim, radius)
			local ring = new("Frame", { Position = UDim2.fromOffset(1, 1), Size = UDim2.fromOffset(148, 148), BackgroundTransparency = 1, ZIndex = 3 }, wheel)
			corner(ring, radius - 1)
			new("UIStroke", { Thickness = 3, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "pop" } }, ring)
			local knob = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 4 }, wheel)
			corner(knob, 6)
			new("UIStroke", { Thickness = 2, Color = Color3.new() }, knob)
			local bright = new("TextButton", { Position = UDim2.fromOffset(12, 176), Size = UDim2.fromOffset(176, 16), BackgroundColor3 = Color3.new(1, 1, 1) }, frame)
			corner(bright, 6)
			local gradient = new("UIGradient", {}, bright)
			local mark = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 20), Theme = { BackgroundColor3 = "text" } }, bright)
			local hex = textbox(frame, "", "#FFFFFF", 176)
			hex.Position = UDim2.fromOffset(12, 204)

			sync = function()
				local nh, ns, nv = obj.Color:ToHSV()
				if nv > 0 then
					h, s = nh, ns
				end
				v = nv
				local angle = h * math.pi * 2
				knob.Position = UDim2.fromOffset(radius + math.cos(angle) * s * radius, radius + math.sin(angle) * s * radius)
				gradient.Color = ColorSequence.new(Color3.new(), Color3.fromHSV(h, s, 1))
				mark.Position = UDim2.new(v, (0.5 - v) * 4, 0.5, 0)
				dim.BackgroundTransparency = math.max(v, 0.15)
				hex.Text = "#" .. string.upper(obj.Color:ToHex())
			end
			sync()

			draggable(wheel, function(position)
				local d = Vector2.new(position.X, position.Y) - (wheel.AbsolutePosition + wheel.AbsoluteSize / 2)
				h = (math.atan2(d.Y, d.X) / (math.pi * 2)) % 1
				s = math.clamp(d.Magnitude / math.max(wheel.AbsoluteSize.X / 2, 1), 0, 1)
				v = v > 0 and v or 1
				obj:Set(Color3.fromHSV(h, s, v))
			end)
			draggable(bright, function(position)
				v = math.clamp((position.X - bright.AbsolutePosition.X) / math.max(bright.AbsoluteSize.X, 1), 0, 1)
				obj:Set(Color3.fromHSV(h, s, v))
			end)
			hex.FocusLost:Connect(function()
				local ok, color = pcall(Color3.fromHex, hex.Text)
				if ok then
					obj:Set(color)
				else
					sync()
				end
			end)
		end)
	end)
	register(window, obj, options)
	return obj
end
