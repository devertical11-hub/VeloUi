local Velo = import("core/library")
local dialog = import("overlays/dialog")
local textbox = import("components/textbox")
local buttons = import("components/button")
local storage = import("util/storage")

local button = buttons.create
local readFile, writeFile = storage.read, storage.write

local function keySystem(settings, folder)
	local keys = type(settings.Key) == "table" and settings.Key or { settings.Key }
	if settings.GrabKeyFromSite then
		local fetched = {}
		for _, url in ipairs(keys) do
			local ok, body = pcall(game.HttpGet, game, url)
			if ok then
				table.insert(fetched, (body:gsub("%s+$", "")))
			end
		end
		keys = fetched
	end
	local file = (settings.FileName or "Key") .. ".txt"
	if settings.SaveKey and table.find(keys, readFile(folder .. "/" .. file)) then
		return
	end
	local card, close = dialog(settings.Title or "Key system", settings.Note or "Enter your key.")
	local box = textbox(card, "", "Enter key", 0)
	box.Size = UDim2.new(1, 0, 0, 28)
	local submit = button(card, "Submit")
	submit.Size = UDim2.new(1, 0, 0, 28)
	local passed = Instance.new("BindableEvent")
	submit.MouseButton1Click:Connect(function()
		if table.find(keys, box.Text) then
			if settings.SaveKey then
				writeFile(folder, file, box.Text)
			end
			close()
			passed:Fire()
		else
			Velo:Notify({ Title = "Wrong key", Content = "Please check it and try again." })
		end
	end)
	passed.Event:Wait()
	passed:Destroy()
end

function Velo:ShowKeyPrompt(settings)
	task.spawn(keySystem, settings, "Velo")
end

return keySystem
