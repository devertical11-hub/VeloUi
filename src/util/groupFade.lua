local tween = import("util/tween")

local function groupFade(group, shown, time, edge)
	local direction = shown and Enum.EasingDirection.Out or Enum.EasingDirection.In
	tween(group, { GroupTransparency = shown and 0 or 1 }, time, Enum.EasingStyle.Sine, direction)
	local stroke = group:FindFirstChildOfClass("UIStroke")
	if stroke then
		tween(stroke, { Transparency = shown and (edge or 0) or 1 }, time, Enum.EasingStyle.Sine, direction)
	end
end

return groupFade
