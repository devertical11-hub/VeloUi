local screen = import("core/screen")
local new = import("util/create")
local tween = import("util/tween")
local groupFade = import("util/groupFade")
local decorate = import("util/decorate")

local corner, stroke = decorate.corner, decorate.stroke
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local stack = {}
local inputBeganConnection, inputEndedConnection
local pendingStack
local stopTracking

local function closeFrom(index)
	if index < 1 or index > #stack then
		return
	end
	for i = #stack, index, -1 do
		local popup = table.remove(stack, i)
		popup.catcher:Destroy()
		groupFade(popup.frame, false, 0.16)
		tween(popup.frame, { Position = popup.frame.Position - UDim2.fromOffset(0, 6) }, 0.18)
		task.delay(0.2, function()
			if popup.cleanup then
				popup.cleanup()
			end
			if popup.frame.Parent then
				popup.frame:Destroy()
			end
		end)
	end
	if #stack == 0 then
		stopTracking()
	end
end

local function closePopup()
	closeFrom(#stack)
end

local function closeAll()
	closeFrom(1)
end

local function isInside(frame, x, y)
	local position, size = frame.AbsolutePosition, frame.AbsoluteSize
	return x >= position.X and x <= position.X + size.X
		and y >= position.Y and y <= position.Y + size.Y
end

local function activeIndex(entry)
	for i, current in ipairs(stack) do
		if current == entry then
			return i
		end
	end
end

local function handlePointer(position, previousStack)
	local inset = GuiService:GetGuiInset()
	local x, y = position.X, position.Y
	if not screen.gui.IgnoreGuiInset then
		x -= inset.X
		y -= inset.Y
	end

	local active = {}
	for _, entry in ipairs(previousStack) do
		if activeIndex(entry) then
			table.insert(active, entry)
		end
	end
	if #active == 0 then
		return
	end

	-- A control inside a parent popup may have opened a child during this same
	-- click. Keep that new child instead of treating the click as outside it.
	for i = #stack, 1, -1 do
		local isPrevious = false
		for _, entry in ipairs(previousStack) do
			if entry == stack[i] then
				isPrevious = true
				break
			end
		end
		if not isPrevious and isInside(stack[i].anchor, x, y) then
			return
		end
	end

	-- Re-clicking a dropdown trigger closes that popup even when the full-screen
	-- catcher prevents the trigger button itself from receiving the click.
	for i = #active, 1, -1 do
		if isInside(active[i].anchor, x, y) then
			local index = activeIndex(active[i])
			if index then
				closeFrom(index)
			end
			return
		end
	end

	local containing
	for i = #active, 1, -1 do
		if isInside(active[i].frame, x, y) then
			containing = active[i]
			break
		end
	end
	if containing then
		local index = activeIndex(containing)
		if index and index < #stack then
			closeFrom(index + 1)
		end
	else
		closeAll()
	end
end

stopTracking = function()
	if inputBeganConnection then
		inputBeganConnection:Disconnect()
		inputBeganConnection = nil
	end
	if inputEndedConnection then
		inputEndedConnection:Disconnect()
		inputEndedConnection = nil
	end
	pendingStack = nil
end

local function startTracking()
	if inputBeganConnection then
		return
	end
	inputBeganConnection = UserInputService.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			pendingStack = table.clone(stack)
		end
	end)
	inputEndedConnection = UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		local previousStack = pendingStack or {}
		pendingStack = nil
		local position = Vector2.new(input.Position.X, input.Position.Y)
		task.defer(function()
			handlePointer(position, previousStack)
		end)
	end)
end

local function openPopup(anchor, width, height, build, toRight)
	for i = #stack, 1, -1 do
		if stack[i].anchor == anchor then
			closeFrom(i)
			return nil
		end
	end

	local ownerIndex
	for i = #stack, 1, -1 do
		if anchor == stack[i].frame or anchor:IsDescendantOf(stack[i].frame) then
			ownerIndex = i
			break
		end
	end
	if ownerIndex then
		closeFrom(ownerIndex + 1)
	else
		closeAll()
	end

	local depth = #stack + 1
	local catcher = new("TextButton", {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ZIndex = depth * 2 - 1,
	}, screen.overlay)

	local at = anchor.AbsolutePosition - screen.overlay.AbsolutePosition
	local size, bounds = anchor.AbsoluteSize, screen.overlay.AbsoluteSize
	local x = toRight and at.X + size.X + 10 or at.X + size.X - width * screen.scale
	local y = toRight and at.Y - 10 or at.Y + size.Y + 6
	x = math.clamp(x, 8, math.max(8, bounds.X - width * screen.scale - 8))
	y = math.clamp(y, 8, math.max(8, bounds.Y - height * screen.scale - 8))

	local frame = new("CanvasGroup", {
		Position = UDim2.fromOffset(x - (toRight and 8 or 0), y - (toRight and 0 or 6)),
		Size = UDim2.fromOffset(width, height),
		GroupTransparency = 1,
		ZIndex = depth * 2,
		Active = true,
		Theme = { BackgroundColor3 = "pop" },
	}, screen.overlay)
	corner(frame, 14)
	stroke(frame, "edge")
	frame:FindFirstChildOfClass("UIStroke").Transparency = 1
	new("UIScale", { Scale = screen.scale }, frame)
	local cleanup = build(frame)
	local entry = { anchor = anchor, frame = frame, catcher = catcher, width = width, cleanup = cleanup }
	table.insert(stack, entry)
	startTracking()
	groupFade(frame, true, 0.18)
	tween(frame, { Position = UDim2.fromOffset(x, y) }, 0.18)
	return catcher
end

return { open = openPopup, close = closePopup, closeAll = closeAll }
