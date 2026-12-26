local themes = import("config/themes")
local icons = import("config/icons")

local Velo = { Flags = {}, Version = "1.2.16" }

Velo.Themes = themes
Velo.AssetsURL = "https://raw.githubusercontent.com/smin0/VeloUi/main/assets/"
Velo.Icons = icons

return Velo
