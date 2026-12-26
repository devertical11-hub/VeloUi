local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local buttons = import("components/button")
local popups = import("components/popup")
local scroller = import("components/scroller")

local pad = decorate.pad
local animateButton = buttons.animate
local openPopup = popups.open

local Container = {}
Container.__index = Container

local function register(window, element, options)
	if options.Flag then
		Velo.Flags[options.Flag] = element
		window.defaults[options.Flag] = element:Serialize()
	end
end

local function changed(window)
	if window.autoSave and not window.loading then
		window:SaveConfiguration()
	end
end

local function updateLines(rows)
	local visible = {}
	for _, info in ipairs(rows) do
		info.line.Visible = false
		if info.match ~= false then
			table.insert(visible, info)
		end
	end
	local lastContent = visible[#visible]
	if lastContent and lastContent.divider then
		lastContent = visible[#visible - 1]
	end
	for _, info in ipairs(rows) do
		if info.paragraph then
			local trailing = info == lastContent
			if info.trailingParagraph ~= trailing then
				info.trailingParagraph = trailing
				if info.resize then
					info.resize(true)
				end
			end
		end
	end

	for i, info in ipairs(visible) do
		local previous, following = visible[i - 1], visible[i + 1]
		if info.divider then
			local hasFollowing = following ~= nil
			if hasFollowing then
				if info.collapsed then
					info.frame.Visible = true
					info.frame.Size = UDim2.new(1, 0, 0, info.height)
					info.collapsed = false
				end
				info.line.Visible = previous ~= nil
			else
				info.frame.Visible = false
				info.frame.Size = UDim2.new(1, 0, 0, 0)
				info.collapsed = true
			end
		else
			info.line.Visible = previous ~= nil and not previous.divider
		end
	end
end

function Container:_row(name, height)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, height or 44), BackgroundTransparency = 1, ClipsDescendants = true }, self:_card())
	row.LayoutOrder = #row.Parent:GetChildren()
	local line = new("Frame", { Size = UDim2.new(1, 0, 0, 1), Theme = { BackgroundColor3 = "line" } }, row)
	local left = new("Frame", { Size = UDim2.new(0.55, 0, 1, 0), BackgroundTransparency = 1, ClipsDescendants = true }, row)
	list(left, 6, true)
	local text = label(left, name, 15, "text", { Size = UDim2.new(0, 0, 0, 20), AutomaticSize = Enum.AutomaticSize.X })
	local right = new("Frame", {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.new(1, -5, 0, 0),
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
	}, row)
	list(right, 6, true, Enum.HorizontalAlignment.Right)
	table.insert(self.rows, { frame = row, line = line, name = string.lower(name), height = height or 44, match = true })
	updateLines(self.rows)
	return row, right, left, text
end

local function element(container, options, row, left, text)
	local self = { Name = options.Name, Frame = row }

	function self:SetVisible(visible)
		for _, info in ipairs(container.rows) do
			if info.frame == row then
				info.hidden = not visible
			end
		end
		container.window:_filter()
	end

	function self:AddOptions()
		local sub = setmetatable({ window = container.window, rows = {} }, Container)
		local panel = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1,
			Visible = false,
		}, screen.gui)
		pad(panel, 14, 8)
		list(panel)
		label(panel, options.Name .. " settings", 12, "sub")
		function sub:_card()
			return panel
		end
		local dots = new("TextButton", {
			Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1,
			Text = "•••",
			TextSize = 11,
			Font = Enum.Font.GothamBold,
			Theme = { TextColor3 = "sub" },
		}, left)
		animateButton(dots)
		dots.MouseButton1Click:Connect(function()
			local height = 36
			for _, info in ipairs(sub.rows) do
				height += info.height
			end
			local shown = math.min(height, 320)
			openPopup(dots, 260, shown, function(frame)
				panel.Parent = scroller(frame, shown)
				local holder = panel.Parent
				panel.Visible = true
				return function()
					if panel.Parent == holder then
						panel.Visible = false
						panel.Parent = screen.gui
					end
				end
			end, true)
		end)
		return sub
	end

	return self
end

return { Container = Container, element = element, register = register, changed = changed, updateLines = updateLines }
