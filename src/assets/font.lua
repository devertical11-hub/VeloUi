local family = "rbxassetid://12187365364"

local function useFont(obj, font)
	local weight = font == Enum.Font.GothamBold and Enum.FontWeight.Bold or Enum.FontWeight.Medium
	obj.FontFace = Font.new(family, weight)
end

return { use = useFont }
