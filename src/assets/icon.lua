local Velo = import("core/library")
local decode = import("assets/base64")
local customAsset = import("assets/cache")

local function iconImage(icon)
	if type(icon) == "number" then
		return "rbxassetid://" .. icon
	end
	local data = Velo.Icons[icon]
	if not data then
		return icon or ""
	end
	if string.sub(data, 1, 3) == "rbx" then
		return data
	end
	return customAsset(icon .. ".png", function()
		return decode(data)
	end) or ""
end

return iconImage
