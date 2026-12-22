local Velo = import("core/library")

local theme = table.clone(Velo.Themes.Dark)
local painted = {}
local refreshers = {}

local function paint(obj, map)
	if not painted[obj] then
		painted[obj] = {}
		obj.Destroying:Connect(function()
			painted[obj] = nil
		end)
	end
	for prop, key in pairs(map) do
		painted[obj][prop] = key
		obj[prop] = theme[key]
	end
end

return { theme = theme, painted = painted, refreshers = refreshers, paint = paint }
