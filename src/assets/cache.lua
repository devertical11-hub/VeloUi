local function customAsset(name, getContent)
	if not (getcustomasset and writefile and isfile) then
		return nil
	end
	local ok, result = pcall(function()
		if isfolder and makefolder then
			for _, folder in ipairs({ "Velo", "Velo/assets" }) do
				if not isfolder(folder) then
					makefolder(folder)
				end
			end
		end
		local path = "Velo/assets/" .. name
		if not isfile(path) then
			writefile(path, getContent())
		end
		return getcustomasset(path)
	end)
	return ok and result or nil
end

return customAsset
