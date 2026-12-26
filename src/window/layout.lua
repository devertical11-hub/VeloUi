local screen = import("core/screen")
local new = import("util/create")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local tween = import("util/tween")
local Velo = import("core/library")

local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad

local function buildLayout(window, options)
	local viewport = workspace.CurrentCamera.ViewportSize
	screen.scale = math.min(options.Scale or 1, (viewport.X - 24) / 800, (viewport.Y - 24) / 600)
	screen.toastScale.Scale = math.clamp(screen.scale, 0.8, 1.2)

	local frame = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0.5, -300 * screen.scale),
		Size = UDim2.fromOffset(800, 600),
		Visible = false,
		Theme = { BackgroundColor3 = "base" },
	}, screen.gui)
	corner(frame, 26)
local shadowOk, shadow = pcall(Instance.new, "UIShadow")
if shadowOk then
	shadow.Color = Color3.new(0, 0, 0)
	shadow.Transparency = 0.62
	shadow.BlurRadius = UDim.new(0, 16)
	shadow.Spread = UDim2.fromOffset(2, 2)
	shadow.Offset = UDim2.fromOffset(0, 0)
	shadow.Parent = frame
end
stroke(frame)
	window.frame = frame
	window.scale = new("UIScale", { Scale = screen.scale }, frame)

	local side = new("Frame", { Size = UDim2.new(0, 184, 1, 0), Theme = { BackgroundColor3 = "panel" } }, frame)
	corner(side, 26)
	new("Frame", { Position = UDim2.new(1, -26, 0, 0), Size = UDim2.new(0, 26, 1, 0), Theme = { BackgroundColor3 = "panel" } }, side)
	window.backdrop = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, ZIndex = 2 }, frame)
	corner(window.backdrop, 26)
	local aside = new("Frame", { Size = UDim2.new(0, 184, 1, 0), BackgroundTransparency = 1, ZIndex = 3 }, frame)
	local logo = label(aside, options.Name or "Velo", 28, "text", { Position = UDim2.fromOffset(18, 17), Size = UDim2.new(1, -24, 0, 34), Font = Enum.Font.GothamBold, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2 })
	window.sidebar = new("ScrollingFrame", {
		Position = UDim2.fromOffset(6, 66),
		Size = UDim2.new(1, -12, 1, -76),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 0,
		ScrollBarImageTransparency = 1,
	}, aside)
	list(window.sidebar, 4)
	pad(window.sidebar, 4, 2)

	local grip = new("Frame", { Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, Active = true, ZIndex = 3 }, frame)

	local header = new("Frame", { Position = UDim2.fromOffset(200, 16), Size = UDim2.new(1, -216, 0, 34), BackgroundTransparency = 1, ZIndex = 4 }, frame)
	window.pages = new("Frame", { Position = UDim2.fromOffset(200, 62), Size = UDim2.new(1, -216, 1, -78), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 3 }, frame)

	window.empty = label(window.pages, "No results. Try another name.", 15, "sub", {
		Position = UDim2.fromOffset(0, 30),
		TextXAlignment = Enum.TextXAlignment.Center,
		Visible = false,
		ZIndex = 2,
	})
	new("Frame", { Position = UDim2.fromOffset(183, 0), Size = UDim2.new(0, 1, 1, 0), ZIndex = 3, Theme = { BackgroundColor3 = "line" } }, frame)

	local controls = new("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.fromOffset(68, 34), Theme = { BackgroundColor3 = "hi" } }, header)
	corner(controls, 12)
	pad(controls, 3, 2)
	list(controls, 2, true)
	local function control(rotations, onClick)
		local b = new("TextButton", { Size = UDim2.fromOffset(30, 28), BackgroundTransparency = 1, Theme = { BackgroundColor3 = "text" } }, controls)
		corner(b, 9)
		for _, r in ipairs(rotations) do
			local bar = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(12, 2), Rotation = r, Theme = { BackgroundColor3 = "text" } }, b)
			corner(bar, 1)
		end
		b.MouseEnter:Connect(function()
			tween(b, { BackgroundTransparency = 0.85 }, 0.15)
		end)
		b.MouseLeave:Connect(function()
			tween(b, { BackgroundTransparency = 1 }, 0.15)
		end)
		b.MouseButton1Click:Connect(function()
			b.BackgroundTransparency = 1
			onClick()
		end)
	end
	control({ 0 }, function()
		window:SetVisibility(false)
		Velo:Notify({ Title = "UI hidden", Content = "Press " .. window.toggleBind .. " to open it again." })
	end)
	control({ 45, -45 }, function()
		window:Destroy()
	end)

	return frame, header, logo, grip
end

return buildLayout
