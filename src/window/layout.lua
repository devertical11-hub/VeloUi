local screen = import("core/screen")
local new = import("util/create")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local buttons = import("components/button")
local Velo = import("core/library")

local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad
local button = buttons.create

local function buildLayout(window, options)
	local viewport = workspace.CurrentCamera.ViewportSize
	screen.scale = math.min(1, (viewport.X - 24) / 900, (viewport.Y - 24) / 700)

	local frame = new("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.5, -350 * screen.scale),
		Size = UDim2.fromOffset(900, 700),
		GroupTransparency = 1,
		Theme = { BackgroundColor3 = "base" },
	}, screen.gui)
	corner(frame, 26)
	stroke(frame)
	window.frame = frame
	window.scale = new("UIScale", { Scale = screen.scale * 0.92 }, frame)

	local aside = new("Frame", { Size = UDim2.new(0, 184, 1, 0), Theme = { BackgroundColor3 = "panel" } }, frame)
	local logo = label(aside, options.Name or "Velo", 19, "text", { Position = UDim2.fromOffset(20, 20), Font = Enum.Font.GothamBold })
	window.sidebar = new("ScrollingFrame", {
		Position = UDim2.fromOffset(10, 58),
		Size = UDim2.new(1, -20, 1, -68),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
	}, aside)
	list(window.sidebar, 4)

	local header = new("Frame", { Position = UDim2.fromOffset(200, 16), Size = UDim2.new(1, -216, 0, 34), BackgroundTransparency = 1, ZIndex = 2 }, frame)
	window.pages = new("Frame", { Position = UDim2.fromOffset(200, 62), Size = UDim2.new(1, -216, 0, 622), BackgroundTransparency = 1, ClipsDescendants = true }, frame)

	window.empty = label(window.pages, "No results. Try another name.", 15, "sub", {
		Position = UDim2.fromOffset(0, 30),
		TextXAlignment = Enum.TextXAlignment.Center,
		Visible = false,
		ZIndex = 2,
	})
	new("Frame", { Position = UDim2.fromOffset(183, 0), Size = UDim2.new(0, 1, 1, 0), Theme = { BackgroundColor3 = "line" } }, frame)

	local controls = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(68, 34), Theme = { BackgroundColor3 = "hi" } }, header)
	corner(controls, 12)
	pad(controls, 3, 2)
	list(controls, 2, true)
	local function control(rotations)
		local b = button(controls, "", 30)
		for _, r in ipairs(rotations) do
			local bar = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 2), Rotation = r, Theme = { BackgroundColor3 = "text" } }, b)
			corner(bar, 1)
		end
		return b
	end
	control({ 0 }).MouseButton1Click:Connect(function()
		window:Minimize()
	end)
	control({ 45, -45 }).MouseButton1Click:Connect(function()
		window:SetVisibility(false)
		Velo:Notify({ Title = "UI hidden", Content = "Press " .. window.toggleKey .. " to open it again." })
	end)

	return frame, header, logo
end

return buildLayout
