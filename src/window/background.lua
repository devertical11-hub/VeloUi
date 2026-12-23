local new = import("util/create")
local decorate = import("util/decorate")
local Window = import("window/base")
local iconImage = import("assets/icon")

local corner = decorate.corner

local CARD_TRANSPARENCY = 0.2

local function drawPattern(holder, color)
	local function tinted(props, property)
		if color then
			props[property] = color
		else
			props.Theme = { [property] = "text" }
		end
		return props
	end

	local sheen = new("Frame", tinted({ Size = UDim2.fromScale(1, 1) }, "BackgroundColor3"), holder)
	new("UIGradient", {
		Rotation = 35,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.85),
			NumberSequenceKeypoint.new(0.5, 1),
			NumberSequenceKeypoint.new(1, 1),
		}),
	}, sheen)

	local function ring(x, y, radius, transparency)
		local circle = new("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromOffset(x, y),
			Size = UDim2.fromOffset(radius * 2, radius * 2),
			BackgroundTransparency = 1,
		}, holder)
		corner(circle, radius)
		new("UIStroke", tinted({ Thickness = 1.5, Transparency = transparency }, "Color"), circle)
	end
	for i = 0, 5 do
		ring(800, 0, 80 + i * 60, 0.3 + i * 0.1)
	end
	for i = 0, 2 do
		ring(184, 600, 60 + i * 50, 0.45 + i * 0.15)
	end

	for column = 0, 10 do
		for row = 0, 6 do
			local dot = new("Frame", tinted({
				Position = UDim2.fromOffset(608 + column * 16, 478 + row * 16),
				Size = UDim2.fromOffset(3, 3),
				BackgroundTransparency = 0.85 - (column + row) * 0.04,
			}, "BackgroundColor3"), holder)
			corner(dot, 2)
		end
	end
end

local function redraw(window)
	local holder, settings = window.backdrop, window.background
	for _, child in ipairs(holder:GetChildren()) do
		if child:IsA("GuiObject") then
			child:Destroy()
		end
	end
	local image = settings.image
	if image == nil then
		image = iconImage("background")
	end
	if image then
		new("ImageLabel", {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			Image = type(image) == "number" and "rbxassetid://" .. image or image,
			ImageColor3 = settings.color or Color3.new(1, 1, 1),
			ScaleType = Enum.ScaleType.Crop,
		}, holder)
	else
		drawPattern(holder, settings.color)
	end
	settings.drawn = true
end

local function cardTransparency(window)
	return window.background.enabled and CARD_TRANSPARENCY or 0
end

function Window:SetBackgroundTransparency(value)
	self.background.transparency = math.clamp(value, 0, 1)
	self.backdrop.GroupTransparency = self.background.transparency
end

function Window:SetBackground(value)
	local settings = self.background
	if type(value) == "table" then
		if value.Image ~= nil then
			settings.image = value.Image or nil
			settings.drawn = false
		end
		if value.Color ~= nil then
			settings.color = value.Color or nil
			settings.drawn = false
		end
		if value.Transparency then
			self:SetBackgroundTransparency(value.Transparency)
		end
		settings.enabled = value.Enabled ~= false
	else
		settings.enabled = value == true
	end
	if settings.enabled and not settings.drawn then
		redraw(self)
	end
	self.backdrop.Visible = settings.enabled
	for _, tab in ipairs(self.tabs) do
		for _, section in ipairs(tab.sections) do
			section.card.BackgroundTransparency = cardTransparency(self)
		end
	end
end

return { cardTransparency = cardTransparency }
