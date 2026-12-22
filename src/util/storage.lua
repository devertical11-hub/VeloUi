local memory = {}

local function readFile(path)
	if isfile and readfile and isfile(path) then
		return readfile(path)
	end
	return memory[path]
end

local function writeFile(folder, name, content)
	local path = folder .. "/" .. name
	memory[path] = content
	if writefile then
		pcall(function()
			if isfolder and makefolder and not isfolder(folder) then
				makefolder(folder)
			end
			writefile(path, content)
		end)
	end
end

return { read = readFile, write = writeFile }
