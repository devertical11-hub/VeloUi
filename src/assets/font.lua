local Velo = import("core/library")
local customAsset = import("assets/cache")

local HttpService = game:GetService("HttpService")

local fontFamily

local function loadFont()
	if fontFamily then
		return
	end
	local faces = {}
	for _, face in ipairs({ { "Regular", 400, "Inter_400Regular" }, { "Bold", 700, "Inter_700Bold" }, { "ExtraBold", 800, "Inter_800ExtraBold" } }) do
		local id = customAsset(face[3] .. ".ttf", function()
			local body = game:HttpGet(Velo.AssetsURL .. "fonts/" .. face[3] .. ".ttf")
			assert(#body > 1000, "font download failed")
			return body
		end)
		if not id then
			return
		end
		table.insert(faces, { name = face[1], weight = face[2], style = "normal", assetId = id })
	end
	fontFamily = customAsset("Inter.json", function()
		return HttpService:JSONEncode({ name = "Inter", faces = faces })
	end)
end

local function useFont(obj, font)
	if fontFamily then
		local weight = font == Enum.Font.GothamBold and Enum.FontWeight.ExtraBold or Enum.FontWeight.Regular
		obj.FontFace = Font.new(fontFamily, weight)
	end
end

return { load = loadFont, use = useFont }
