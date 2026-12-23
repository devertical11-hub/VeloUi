local tween = import("util/tween")

local states = setmetatable({}, { __mode = "k" })

local function properties(obj)
	if obj:IsA("UIStroke") then
		return { "Transparency" }
	end
	if not obj:IsA("GuiObject") or (obj.Parent and obj.Parent:IsA("CanvasGroup")) then
		return {}
	end
	if obj:IsA("CanvasGroup") then
		return { "GroupTransparency" }
	end
	local props = { "BackgroundTransparency" }
	if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		table.insert(props, "TextTransparency")
	elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
		table.insert(props, "ImageTransparency")
	elseif obj:IsA("ScrollingFrame") then
		table.insert(props, "ScrollBarImageTransparency")
	end
	return props
end

local function targets(root)
	local found = root:GetDescendants()
	table.insert(found, root)
	return found
end

local function fade(root, shown, time)
	local state = states[root]
	if not state then
		if shown then
			return
		end
		state = { values = {} }
		states[root] = state
	end
	local hidden = state.hidden
	state.hidden = false
	state.id = (state.id or 0) + 1
	local id = state.id
	for _, obj in ipairs(targets(root)) do
		local saved = state.values[obj]
		if not saved and not shown then
			saved = {}
			for _, prop in ipairs(properties(obj)) do
				saved[prop] = obj[prop]
			end
			state.values[obj] = saved
		end
		local goal = {}
		for prop, value in pairs(saved or {}) do
			if not shown then
				goal[prop] = 1
			elseif not hidden or obj[prop] == 1 then
				goal[prop] = value
			end
		end
		if next(goal) then
			if time == 0 then
				for prop, value in pairs(goal) do
					obj[prop] = value
				end
			else
				tween(obj, goal, time)
			end
		end
	end
	task.delay(time, function()
		if state.id ~= id then
			return
		end
		if shown then
			states[root] = nil
		else
			state.hidden = true
		end
	end)
end

local function reset(root)
	local state = states[root]
	if not state then
		return
	end
	states[root] = nil
	for obj, saved in pairs(state.values) do
		for prop, value in pairs(saved) do
			obj[prop] = value
		end
	end
end

return { to = fade, reset = reset }
