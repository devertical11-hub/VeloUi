local connections = import("core/connections")
local run = import("util/run")
local draggable = import("components/draggable")
local popups = import("components/popup")

local UserInputService = game:GetService("UserInputService")

local connect = connections.connect
local closePopup = popups.close

local function bindInput(window, frame, header, logo, grip)
	for _, handle in ipairs({ header, logo, grip }) do
		handle.Active = true
		local start, origin
		draggable(handle, function(position, began)
			if began then
				start, origin = position, frame.Position
				closePopup()
			else
				local d = position - start
				frame.Position = origin + UDim2.fromOffset(d.X, d.Y)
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
		if name == window.searchBind and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
			window.search:CaptureFocus()
			return
		end
		local shift = name == "LeftShift" or name == "RightShift"
		if UserInputService:GetFocusedTextBox() or (processed and not shift) then
			return
		end
		if name == window.toggleBind or (shift and window.toggleBind == "Shift") then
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
