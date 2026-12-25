local Window = import("window/base")
local base = import("elements/container")
local painter = import("core/theme")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local background = import("window/background")
local popups = import("components/popup")
local iconImage = import("assets/icon")

import("elements/button")
import("elements/toggle")
import("elements/slider")
import("elements/input")
import("elements/dropdown")
import("elements/keybind")
import("elements/colorPicker")
import("elements/label")
import("elements/paragraph")
import("elements/divider")

local Container = base.Container
local theme = painter.theme
local corner, pad = decorate.corner, decorate.pad
local closePopup = popups.close

local Tab = setmetatable({}, Container)
Tab.__index = Tab

function Tab:CreateSection(name, side)
	local column = self.columns[side == "Left" and 1 or side == "Right" and 2 or self.count % 2 + 1]
	self.count += 1
	self.columns[1].Size = self.count == 1 and UDim2.new(1, -8, 0, 0) or UDim2.new(0.5, -10, 0, 0)
	local frame = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = self.count }, column)
	list(frame, 7)
	label(frame, "    " .. name, 12, "sub")
	local card = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Theme = { BackgroundColor3 = "panel" } }, frame)
	card.BackgroundTransparency = background.cardTransparency(self.window)
	corner(card, 18)
	pad(card, 14)
	list(card)
	local section = setmetatable({ window = self.window, rows = {}, frame = frame, name = string.lower(name), card = card }, Container)
	function section:_card()
		return card
	end
	table.insert(self.sections, section)
	self.current = section
	return section
end

for name, method in pairs(Container) do
	if string.sub(name, 1, 6) == "Create" then
		Tab[name] = function(self, ...)
			return method(self.current or self:CreateSection("General"), ...)
		end
	end
end

function Window:CreateTabGroup(name)
	self.order += 1
	label(self.sidebar, "  " .. name, 12, "sub", { Size = UDim2.new(1, 0, 0, 30), LayoutOrder = self.order, TextYAlignment = Enum.TextYAlignment.Bottom })
end

function Window:CreateTab(name, icon)
	self.order += 1
	local b = new("TextButton", { Size = UDim2.new(1, 0, 0, 38), LayoutOrder = self.order, BackgroundTransparency = 1, Theme = { BackgroundColor3 = "hi" } }, self.sidebar)
	corner(b, 12)
	local offset = 12
	local iconScale
	if icon then
		local image = new("ImageLabel", {
			Position = UDim2.fromOffset(10, 10),
			Size = UDim2.fromOffset(18, 18),
			BackgroundTransparency = 1,
			Image = iconImage(icon),
			Theme = { ImageColor3 = "text" },
		}, b)
		iconScale = new("UIScale", {}, image)
		offset = 38
	end
	local title = label(b, name, 15, "text", { Position = UDim2.fromOffset(offset, 9), Size = UDim2.new(1, -offset, 0, 20) })

	local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, self.pages)
	local scroll = new("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = 0,
		ScrollBarImageTransparency = 1,
		Theme = { ScrollBarImageColor3 = "edge" },
	}, page)
	local columns = {}
	for i = 1, 2 do
		columns[i] = new("Frame", {
			Position = UDim2.new((i - 1) * 0.5, (i - 1) * 2, 0, 0),
			Size = UDim2.new(0.5, -10, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
		}, scroll)
		list(columns[i], 12)
		pad(columns[i], 0, 6)
	end

	local tab = setmetatable({ window = self, page = page, scroll = scroll, columns = columns, sections = {}, count = 0, button = b, title = title, iconScale = iconScale }, Tab)
	table.insert(self.tabs, tab)
	b.MouseButton1Click:Connect(function()
		self:SelectTab(tab)
	end)
	local function hover(transparency)
		if self.selected ~= tab then
			tween(b, { BackgroundTransparency = transparency }, 0.15)
		end
	end
	b.MouseEnter:Connect(function()
		hover(0.5)
	end)
	b.MouseLeave:Connect(function()
		hover(1)
	end)
	if not self.selected then
		self:SelectTab(tab)
	else
		title.TextColor3 = theme.sub
	end
	return tab
end

local function reveal(tab)
	tab.turn = (tab.turn or 0) + 1
	local turn = tab.turn
	local canvas = tab.stage
	if not canvas then
		canvas = new("CanvasGroup", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, tab.page)
		tab.scroll.Parent = canvas
		tab.stage = canvas
	end
	canvas.Position = UDim2.fromOffset(0, 28)
	canvas.GroupTransparency = 1
	tween(canvas, { Position = UDim2.new(), GroupTransparency = 0 }, 0.35, Enum.EasingStyle.Quart)
	task.delay(0.4, function()
		if tab.turn == turn and not tab.window.destroyed then
			tab.scroll.Parent = tab.page
			tab.stage = nil
			canvas:Destroy()
		end
	end)
end

function Window:SelectTab(tab)
	closePopup()
	local switched = self.selected ~= nil and self.selected ~= tab
	self.selected = tab
	for _, other in ipairs(self.tabs) do
		local on = other == tab
		other.page.Visible = on
		local image = other.button:FindFirstChildOfClass("ImageLabel")
		if image then
			tween(image, { ImageColor3 = on and theme.text or theme.sub })
		end
		if other.iconScale then
			tween(other.iconScale, { Scale = on and 1.12 or 1 })
		end
		tween(other.button, { BackgroundTransparency = on and 0 or 1 })
		tween(other.title, { TextColor3 = on and theme.text or theme.sub })
	end
	self:_filter()
	if switched then
		reveal(tab)
	end
end
