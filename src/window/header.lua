local painter = import("core/theme")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local list = import("util/layout")
local buttons = import("components/button")
local textbox = import("components/textbox")
local addChevron = import("components/chevron")
local choiceItem = import("components/choice")
local popups = import("components/popup")
local scroller = import("components/scroller")
local iconImage = import("assets/icon")

local paint, pad = painter.paint, decorate.pad
local button = buttons.create
local openPopup, closePopup = popups.open, popups.close

local function buildHeader(window, options, header)
	window.search = textbox(header, "", "Search", 220)
	window.search.AnchorPoint = Vector2.new(1, 0)
	window.search.Position = UDim2.new(1, -78, 0, 0)
	window.search.Size = UDim2.fromOffset(230, 34)
	window.search.TextXAlignment = Enum.TextXAlignment.Left
	window.search:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
	pad(window.search, 0)
	window.search:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, 34)
	local glass = new("ImageLabel", { Position = UDim2.fromOffset(-22, 10), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Image = iconImage("search"), Theme = { ImageColor3 = "sub" } }, window.search)
	paint(window.search, { BackgroundColor3 = "panel" })
	window.search:GetPropertyChangedSignal("Text"):Connect(function()
		window:_filter()
	end)

	if options.Profiles then
		local picker = button(header, window.profile, 150, "panel")
		picker.Size = UDim2.fromOffset(150, 34)
		picker:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
		local pickerChevron = addChevron(picker)
		picker.MouseButton1Click:Connect(function()
			local height = math.min(#options.Profiles, 7) * 32 + 10
			tween(pickerChevron, { Rotation = 180 }, 0.15)
			local opened = openPopup(picker, 150, height, function(f)
				local inner = scroller(f, height)
				pad(inner, 5, 5)
				list(inner, 2)
				for _, name in ipairs(options.Profiles) do
					local item, setOn = choiceItem(inner, name)
					setOn(name == window.profile)
					item.MouseButton1Click:Connect(function()
						window:SaveConfiguration()
						window.profile = name
						picker.Text = name
						window:ResetToDefaultsForProfile()
						closePopup()
					end)
				end
			end)
			opened.Destroying:Connect(function()
				tween(pickerChevron, { Rotation = 0 }, 0.15)
			end)
		end)
	end

	window.opener = button(screen.gui, "Open " .. (options.Name or "Velo"), 140, "panel")
	window.opener.AnchorPoint = Vector2.new(0.5, 0)
	window.opener.Position = UDim2.new(0.5, 0, 0, 12)
	window.opener.Visible = false
	window.opener.MouseButton1Click:Connect(function()
		window:SetVisibility(true)
	end)
end

return buildHeader
