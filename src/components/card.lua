local screen = import("core/screen")
local new = import("util/create")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")

local corner, pad = decorate.corner, decorate.pad

local BELL = "rbxassetid://10709775704"
local EDGE = 0.88

-- The height is set from the list contents, because nested AutomaticSize can report a stale size.
local function card(parent, title, content, resized)
	local frame = new("CanvasGroup", {
		Size = UDim2.new(1, 0, 0, 48),
		BackgroundTransparency = 0.3,
		GroupTransparency = 1,
		Theme = { BackgroundColor3 = "pop" },
	}, parent)
	corner(frame, 14)
	new("UIStroke", { Thickness = 1, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "text" } }, frame)
	pad(frame, 16, 14)
	new("ImageLabel", { Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Image = BELL, Theme = { ImageColor3 = "accent" } }, frame)
	local body = new("Frame", { Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -32, 1, 0), BackgroundTransparency = 1 }, frame)
	local layout = list(body, 6)
	label(body, title, 14, "text", { Font = Enum.Font.GothamBold })
	if content and content ~= "" then
		label(body, content, 13, "sub", { TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })
	end
	local function fit()
		local height = math.ceil(layout.AbsoluteContentSize.Y / screen.toastScale.Scale) + 28
		frame.Size = UDim2.new(frame.Size.X.Scale, frame.Size.X.Offset, 0, height)
		if resized then
			resized(height)
		end
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit)
	fit()
	return frame, body
end

return { create = card, edge = EDGE }
