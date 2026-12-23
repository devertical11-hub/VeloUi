local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local decorate = import("util/decorate")
local list = import("util/layout")
local cards = import("components/card")
local buttons = import("components/button")
local run = import("util/run")

local corner = decorate.corner
local button = buttons.create

function Velo:Notify(options)
	screen.ensure()
	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1 }, screen.toasts)
	local card, body = cards.create(holder, options.Title or "Notification", options.Content, function(height)
		holder.Size = UDim2.new(1, 0, 0, height)
	end)
	card.Position = UDim2.fromScale(0.3, 0)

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

	groupFade(card, true, 0.25, cards.edge)
	tween(card, { Position = UDim2.fromScale(0, 0) }, 0.35)
	task.delay(duration, close)
end
