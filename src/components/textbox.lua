local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")

local corner = decorate.corner

local function textbox(parent, text, placeholder, width)
	local box = new("TextBox", {
		Size = UDim2.fromOffset(width, 28),
		Text = text,
		PlaceholderText = placeholder or "",
		TextSize = 13,
		Font = Enum.Font.GothamMedium,
		ClearTextOnFocus = false,
		ClipsDescendants = true,
		Theme = { BackgroundColor3 = "hi", TextColor3 = "text", PlaceholderColor3 = "sub" },
	}, parent)
	corner(box, 9)
	local s = new("UIStroke", { Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "accent" } }, box)
	box.Focused:Connect(function()
		tween(s, { Transparency = 0 })
	end)
	box.FocusLost:Connect(function()
		tween(s, { Transparency = 1 })
	end)
	return box
end

return textbox
