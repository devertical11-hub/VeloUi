local Velo = import("core/library")
local storage = import("util/storage")

local readFile, writeFile = storage.read, storage.write

local function invitePrompt(invite, joined)
	Velo:Notify({
		Title = "Join our Discord",
		Content = "discord.gg/" .. invite,
		Duration = 15,
		Actions = {
			{
				Name = "Copy link",
				Callback = function()
					if setclipboard then
						setclipboard("https://discord.gg/" .. invite)
					end
					if joined then
						joined()
					end
				end,
			},
			{ Name = "Not now" },
		},
	})
end

function Velo:ShowDiscordPrompt(invite)
	invitePrompt(invite)
end

local function joinPrompt(discord, folder)
	if discord and discord.Enabled then
		local file = "discord_" .. discord.Invite .. ".txt"
		if not (discord.RememberJoins and readFile(folder .. "/" .. file)) then
			invitePrompt(discord.Invite, function()
				writeFile(folder, file, "joined")
			end)
		end
	end
end

return joinPrompt
