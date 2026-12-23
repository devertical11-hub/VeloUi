local new = import("util/create")
local list = import("util/layout")
local connections = import("core/connections")

local Players = game:GetService("Players")

local screen = { scale = 1 }

function screen.ensure()
	if screen.gui then
		return
	end
	local parent = gethui and gethui() or Players.LocalPlayer:WaitForChild("PlayerGui")
	-- A UI left over from an earlier run would draw its notifications over this one.
	for _, old in ipairs(parent:GetChildren()) do
		if old.Name == "Velo" and old:IsA("ScreenGui") then
			old:Destroy()
		end
	end
	screen.gui = new("ScreenGui", {
		Name = "Velo",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		DisplayOrder = 100,
	}, parent)
	screen.gui.Destroying:Connect(function()
		for _, c in ipairs(connections.list) do
			c:Disconnect()
		end
		table.clear(connections.list)
	end)
	screen.overlay = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10 }, screen.gui)
	screen.toasts = new("Frame", {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -16, 1, -16),
		Size = UDim2.new(0, 300, 1, -32),
		BackgroundTransparency = 1,
		ZIndex = 30,
	}, screen.gui)
	screen.toastScale = new("UIScale", {}, screen.toasts)
	list(screen.toasts, 8).VerticalAlignment = Enum.VerticalAlignment.Bottom
end

return screen
