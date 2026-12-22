local TweenService = game:GetService("TweenService")

local function tween(obj, props, time, style, direction)
	local t = TweenService:Create(
		obj,
		TweenInfo.new(time or 0.22, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out),
		props
	)
	t:Play()
	return t
end

return tween
