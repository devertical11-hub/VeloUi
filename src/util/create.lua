local painter = import("core/theme")
local font = import("assets/font")

local function new(class, props, parent)
	local obj = Instance.new(class)
	if obj:IsA("GuiObject") then
		obj.BorderSizePixel = 0
	end
	if class == "TextButton" then
		obj.AutoButtonColor = false
		obj.Text = ""
		obj.ToolTip = ""
	end
	local colors = props.Theme
	props.Theme = nil
	for k, v in pairs(props) do
		obj[k] = v
	end
	if colors then
		painter.paint(obj, colors)
	end
	if props.Font then
		font.use(obj, props.Font)
	end
	obj.Parent = parent
	return obj
end

return new
