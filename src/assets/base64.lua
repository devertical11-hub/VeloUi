local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

local function decode(data)
	local out, buffer, bits = {}, 0, 0
	for char in string.gmatch(data, "[%w%+/]") do
		buffer = buffer * 64 + string.find(B64, char, 1, true) - 1
		bits += 6
		if bits >= 8 then
			bits -= 8
			table.insert(out, string.char(math.floor(buffer / 2 ^ bits)))
			buffer %= 2 ^ bits
		end
	end
	return table.concat(out)
end

return decode
