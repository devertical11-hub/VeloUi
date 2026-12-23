local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local buttons = import("components/button")
local run = import("util/run")

local corner, pad = decorate.corner, decorate.pad
local button = buttons.create

local BELL = "rbxassetid://10709775704"

function Velo:Notify(options)
	screen.ensure()
	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, screen.toasts)
	local card = new("CanvasGroup", {
		Position = UDim2.fromScale(0.3, 0),
		GroupTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 0.3,
		Theme = { BackgroundColor3 = "pop" },
	}, holder)
	corner(card, 14)
	new("UIStroke", { Thickness = 1, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "text" } }, card)
	pad(card, 16, 14)
	new("ImageLabel", { Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Image = BELL, Theme = { ImageColor3 = "accent" } }, card)
	local body = new("Frame", { Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -32, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, card)
	list(body, 6)
	label(body, options.Title or "Notification", 14, "text", { Font = Enum.Font.GothamBold })
	if options.Content and options.Content ~= "" then
		label(body, options.Content, 13, "sub", { TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })
	end

	local closed = false
	local function close()
		if closed or not holder.Parent then
			return
		end
		closed = true
		groupFade(card, false, 0.22)
		tween(card, { Position = UDim2.fromScale(0.3, 0) }, 0.25)
		task.delay(0.26, function()
			holder:Destroy()
		end)
	end

	if options.Actions then
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, body)
		list(row, 6, true)
		for _, action in ipairs(options.Actions) do
			button(row, action.Name, 76).MouseButton1Click:Connect(function()
				close()
				run(action.Callback)
			end)
		end
	end

	local duration = options.Duration or 4
	local track = new("Frame", { Size = UDim2.new(1, 0, 0, 2), BackgroundTransparency = 0.9, Theme = { BackgroundColor3 = "text" } }, body)
	corner(track, 1)
	local timer = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.4, Theme = { BackgroundColor3 = "accent" } }, track)
	corner(timer, 1)
	tween(timer, { Size = UDim2.fromScale(0, 1) }, duration, Enum.EasingStyle.Linear)

	groupFade(card, true, 0.25, 0.88)
	tween(card, { Position = UDim2.fromScale(0, 0) }, 0.35)
	task.delay(duration, close)
end
