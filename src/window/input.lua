local connections = import("core/connections")
local tween = import("util/tween")
local run = import("util/run")
local draggable = import("components/draggable")
local popups = import("components/popup")

local UserInputService = game:GetService("UserInputService")

local connect = connections.connect
local closePopup = popups.close

local function bindInput(window, frame, header, logo)
	for _, handle in ipairs({ header, logo }) do
		handle.Active = true
		local start, origin
		draggable(handle, function(position, began)
			if began then
				start, origin = position, frame.Position
				closePopup()
			else
				local d = position - start
				tween(frame, { Position = origin + UDim2.fromOffset(d.X, d.Y) }, 0.08)
			end
		end)
	end

	connect(UserInputService.InputBegan, function(input, processed)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then
			return
		end
		local name = input.KeyCode.Name
		local binding = window.binding
		if binding then
			window.binding = nil
			binding.pulse:Cancel()
			binding.button.TextTransparency = 0
			if name == "Escape" then
				binding.button.Text = binding.element.CurrentKeybind
			else
				binding.element:Set(name)
			end
			return
		end
		if name == "K" and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
			window.search:CaptureFocus()
			return
		end
		if processed or UserInputService:GetFocusedTextBox() then
			return
		end
		if name == window.toggleKey then
			window:SetVisibility(not window.visible)
		end
		for _, bind in ipairs(window.keybinds) do
			if bind.element.CurrentKeybind == name then
				run(bind.options.Callback, bind.options.HoldToInteract and true or name)
			end
		end
	end)
	connect(UserInputService.InputEnded, function(input)
		for _, bind in ipairs(window.keybinds) do
			if bind.options.HoldToInteract and input.KeyCode.Name == bind.element.CurrentKeybind then
				run(bind.options.Callback, false)
			end
		end
	end)
end

return bindInput
