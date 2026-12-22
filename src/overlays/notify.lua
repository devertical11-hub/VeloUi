local Velo = import("core/library")
local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local decorate = import("util/decorate")
local list = import("util/layout")
local label = import("components/label")
local buttons = import("components/button")
local run = import("util/run")

local corner, stroke, pad = decorate.corner, decorate.stroke, decorate.pad
local button = buttons.create

function Velo:Notify(options)
	screen.ensure()
	local holder = new("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, screen.toasts)
	local card = new("Frame", {
		Position = UDim2.fromScale(1.2, 0),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Theme = { BackgroundColor3 = "pop" },
	}, holder)
	corner(card, 14)
	stroke(card, "edge")
	pad(card, 14, 12)
	list(card, 4)
	label(card, options.Title or "Notification", 14)
	label(card, options.Content or "", 13, "sub", { TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })

	local closed = false
	local function close()
		if closed then
			return
		end
		closed = true
		tween(card, { Position = UDim2.fromScale(1.2, 0) }, 0.25)
		task.delay(0.26, function()
			holder:Destroy()
		end)
	end

	if options.Actions then
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, card)
		list(row, 6, true)
		for _, action in ipairs(options.Actions) do
			button(row, action.Name, 76).MouseButton1Click:Connect(function()
				close()
				run(action.Callback)
			end)
		end
	end

	tween(card, { Position = UDim2.fromScale(0, 0) }, 0.35)
	task.delay(options.Duration or 4, close)
end
