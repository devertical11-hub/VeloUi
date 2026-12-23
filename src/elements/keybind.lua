local base = import("elements/container")
local tween = import("util/tween")
local new = import("util/create")
local buttons = import("components/button")
local run = import("util/run")

local Container, element, register, changed = base.Container, base.element, base.register, base.changed
local TweenService = game:GetService("TweenService")
local button = buttons.create

function Container:CreateKeybind(options)
	local window = self.window
	local row, right, left, text = self:_row(options.Name)
	local obj = element(self, options, row, left, text)
	local b = button(right, "", 64)
	b.AutomaticSize = Enum.AutomaticSize.X
	new("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, b)
	obj.CurrentKeybind = options.CurrentKeybind or "F"
	b.Text = obj.CurrentKeybind

	function obj:Set(name)
		self.CurrentKeybind = name
		b.Text = name
		b.TextTransparency = 1
		tween(b, { TextTransparency = 0 })
		run(options.OnChanged, name)
		changed(window)
	end
	function obj:Serialize()
		return self.CurrentKeybind
	end
	b.MouseButton1Click:Connect(function()
		window.binding = { element = obj, button = b }
		b.Text = "..."
		local pulse = TweenService:Create(b, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { TextTransparency = 0.7 })
		window.binding.pulse = pulse
		pulse:Play()
	end)
	table.insert(window.keybinds, { element = obj, options = options })
	register(window, obj, options)
	return obj
end
