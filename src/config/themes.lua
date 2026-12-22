local function rgb(hex)
	return Color3.fromHex(hex)
end

local KEYS = { "base", "panel", "card", "hi", "line", "edge", "pop", "text", "sub", "accent", "on" }
local function palette(list)
	local t, i = {}, 0
	for hex in string.gmatch(list, "%x+") do
		i += 1
		t[KEYS[i]] = rgb(hex)
	end
	return t
end

local themes = {
	Dark = palette("0b0c0e 121316 17181c 222328 24252a 303138 1d1e23 ececef 85868e ffffff 121316"),
	Light = palette("e6e6ea f4f4f6 ffffff e8e8ec dedee3 cfd0d6 ffffff 17181c 6b6c75 17181c ffffff"),
	Amethyst = palette("110d19 1a1425 221a30 30263f 33294a 453760 261d36 f1ecfa 9d8fb8 a678f0 ffffff"),
	Ocean = palette("081218 0e1a22 132430 1d3340 21394a 2e4d60 172b38 e6f4fa 7fa3b5 3fb6e0 06222e"),
	Green = palette("09100b 101a13 16231a 213327 263a2c 335040 1a2a1f e9f6ec 85a68e 4fd17a 08240f"),
	Amber = palette("140e08 1e150d 291d12 3a2a1a 40301f 58422c 302216 faf0e4 b39a7e f0a040 2a1800"),
}

return themes
