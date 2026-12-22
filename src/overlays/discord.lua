local Velo = import("core/library")
local dialog = import("overlays/dialog")
local buttons = import("components/button")
local storage = import("util/storage")

local button = buttons.create
local readFile, writeFile = storage.read, storage.write

function Velo:ShowDiscordPrompt(invite)
	local card, close = dialog("Join our Discord", "discord.gg/" .. invite, 184)
	button(card, "Copy invite link", 280).MouseButton1Click:Connect(function()
		if setclipboard then
			setclipboard("https://discord.gg/" .. invite)
		end
		close()
	end)
	button(card, "Not now", 280).MouseButton1Click:Connect(close)
end

local function joinPrompt(discord, folder)
	if discord and discord.Enabled then
		local file = "discord_" .. discord.Invite .. ".txt"
		if not (discord.RememberJoins and readFile(folder .. "/" .. file)) then
			local card, close = dialog("Join our Discord", "discord.gg/" .. discord.Invite, 184)
			button(card, "Copy invite link", 280).MouseButton1Click:Connect(function()
				if setclipboard then
					setclipboard("https://discord.gg/" .. discord.Invite)
				end
				writeFile(folder, file, "joined")
				close()
			end)
			button(card, "Not now", 280).MouseButton1Click:Connect(close)
		end
	end
end

return joinPrompt
