local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local fade = import("util/fade")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local buttons = import("components/button")
local run = import("util/run")

local corner, pad = decorate.corner, decorate.pad
local button = buttons.create

local function bell(parent)
	local badge = new("Frame", { Size = UDim2.fromOffset(34, 34), BackgroundTransparency = 0.85, Theme = { BackgroundColor3 = "accent" } }, parent)
	corner(badge, 11)
	local function part(x, y, width, height, radius)
		local piece = new("Frame", { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height), Theme = { BackgroundColor3 = "accent" } }, badge)
		corner(piece, radius)
	end
	part(16, 7, 2, 4, 1)
	part(11, 10, 12, 14, 6)
	part(11, 17, 12, 7, 1)
	part(8, 22, 18, 3, 2)
	part(15, 26, 4, 3, 2)
end

function Velo:Notify(options)
	screen.ensure()
	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, screen.toasts)
	local card = new("Frame", {
		Position = UDim2.fromScale(1.2, 0),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 0.12,
		Theme = { BackgroundColor3 = "pop" },
	}, holder)
	corner(card, 16)
	new("UIStroke", { Thickness = 1, Transparency = 0.35, ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Theme = { Color = "edge" } }, card)
	pad(card, 14, 14)
	bell(card)
	local body = new("Frame", { Position = UDim2.fromOffset(46, 0), Size = UDim2.new(1, -46, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, card)
	list(body, 5)
	label(body, options.Title or "Notification", 15, "text", { Font = Enum.Font.GothamBold })
	label(body, options.Content or "", 13, "sub", { TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })

	local closed = false
	local function close()
		if closed or not holder.Parent then
			return
		end
		closed = true
		fade.to(card, false, 0.25)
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
	local track = new("Frame", { Size = UDim2.new(1, 0, 0, 2), BackgroundTransparency = 0.6, Theme = { BackgroundColor3 = "edge" } }, body)
	local timer = new("Frame", { Size = UDim2.fromScale(1, 1), Theme = { BackgroundColor3 = "accent" } }, track)
	tween(timer, { Size = UDim2.fromScale(0, 1) }, duration, Enum.EasingStyle.Linear)

	tween(card, { Position = UDim2.fromScale(0, 0) }, 0.35)
	task.delay(duration, close)
end
