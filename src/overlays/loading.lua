local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local iconImage = import("assets/icon")

local corner = decorate.corner
local white = Color3.fromRGB(255, 255, 255)
local muted = Color3.fromRGB(133, 134, 142)
local trackColor = Color3.fromRGB(48, 49, 56)

local steps = {
	{ 10, "준비 중" },
	{ 35, "설정 불러오는 중" },
	{ 60, "UI 구성 중" },
	{ 85, "마무리 중" },
	{ 100, "완료" },
}

local function loadingScreen(title, subtitle)
	local shade = new("Frame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.3,
		ZIndex = 20,
	}, screen.gui)

	local card = new("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(520, 220),
		BackgroundColor3 = Color3.fromRGB(11, 12, 14),
		ClipsDescendants = true,
		GroupTransparency = 1,
		ZIndex = 21,
	}, shade)
	corner(card, 28)
	local stroke = new("UIStroke", {
		Color = Color3.fromRGB(36, 37, 42),
		Transparency = 0.15,
		Thickness = 1,
	}, card)

	local background = iconImage("loading")
	new("ImageLabel", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Image = background or "",
		ImageColor3 = white,
		ImageTransparency = 0.08,
		ScaleType = Enum.ScaleType.Crop,
		ZIndex = 21,
	}, card)

	local logo = new("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0),
		Position = UDim2.new(0.5, 0, 0, 25),
		Size = UDim2.new(0.8, 0, 0, 112),
		BackgroundTransparency = 1,
		Text = "VELO",
		TextColor3 = Color3.fromRGB(42, 43, 49),
		TextSize = 102,
		Font = Enum.Font.GothamBlack,
		TextScaled = true,
		ZIndex = 22,
	}, card)
	local outline = new("UIStroke", { Color = Color3.fromRGB(105, 106, 115), Transparency = 0.65, Thickness = 2 }, logo)
	local reveal = new("Frame", {
		Position = logo.Position,
		Size = UDim2.new(0, 0, 0, 112),
		AnchorPoint = Vector2.new(0.5, 0),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 23,
	}, card)
	local brightLogo = new("TextLabel", {
		Size = UDim2.new(1, 0, 1, 0),
		BackgroundTransparency = 1,
		Text = "VELO",
		TextColor3 = white,
		TextSize = 102,
		Font = Enum.Font.GothamBlack,
		TextScaled = true,
		ZIndex = 23,
	}, reveal)

	local status = new("TextLabel", {
		Position = UDim2.new(0, 34, 1, -34),
		Size = UDim2.new(0.75, -34, 0, 20),
		BackgroundTransparency = 1,
		Text = steps[1][2],
		TextColor3 = muted,
		TextSize = 13,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Left,
		ZIndex = 24,
	}, card)
	local percent = new("TextLabel", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -34, 1, -34),
		Size = UDim2.new(0.25, 0, 0, 20),
		BackgroundTransparency = 1,
		Text = "10%",
		TextColor3 = muted,
		TextSize = 13,
		Font = Enum.Font.Gotham,
		TextXAlignment = Enum.TextXAlignment.Right,
		ZIndex = 24,
	}, card)
	local track = new("Frame", {
		Position = UDim2.new(0, 0, 1, -4),
		Size = UDim2.new(1, 0, 0, 4),
		BackgroundColor3 = trackColor,
		ZIndex = 25,
	}, card)
	local fill = new("Frame", {
		Size = UDim2.new(0.1, 0, 1, 0),
		BackgroundColor3 = white,
		ZIndex = 26,
	}, track)

	tween(card, { GroupTransparency = 0 }, 0.25)
	local revealed = 0.1
	for index, step in ipairs(steps) do
		status.Text = step[2]
		percent.Text = tostring(step[1]) .. "%"
		local progress = step[1] / 100
		tween(fill, { Size = UDim2.new(progress, 0, 1, 0) }, 0.75, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		tween(reveal, { Size = UDim2.new(0.8 * progress, 0, 0, 112) }, 0.75, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
		revealed = progress
		task.wait(index == #steps and 0.25 or 0.8)
	end
	tween(card, { GroupTransparency = 1 }, 0.2)
	tween(shade, { BackgroundTransparency = 1 }, 0.2)
	task.wait(0.22)
	shade:Destroy()
end

function Velo:ShowLoading(title, subtitle)
	task.spawn(loadingScreen, title, subtitle)
end

return loadingScreen
