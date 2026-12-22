local connections = import("core/connections")

local UserInputService = game:GetService("UserInputService")

local connect = connections.connect

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function draggable(obj, fn, done)
	local active
	obj.InputBegan:Connect(function(input)
		if isPress(input) then
			active = input
			fn(input.Position, true)
		end
	end)
	local moved = connect(UserInputService.InputChanged, function(input)
		if active and (input.UserInputType == Enum.UserInputType.MouseMovement or input == active) then
			fn(input.Position, false)
		end
	end)
	local ended = connect(UserInputService.InputEnded, function(input)
		if active and isPress(input) then
			active = nil
			if done then
				done()
			end
		end
	end)
	obj.Destroying:Connect(function()
		moved:Disconnect()
		ended:Disconnect()
	end)
end

return draggable
