local Velo = import("core/library")
local storage = import("util/storage")
local Window = import("window/base")

local HttpService = game:GetService("HttpService")

local readFile, writeFile = storage.read, storage.write

function Window:_path(profile)
	return self.folder, self.fileName .. "_" .. (profile or self.profile) .. ".json"
end

function Window:SaveConfiguration()
	if not self.saving then
		return
	end
	local data = {}
	for flag, obj in pairs(Velo.Flags) do
		data[flag] = obj:Serialize()
	end
	local folder, file = self:_path()
	writeFile(folder, file, HttpService:JSONEncode(data))
end

local function apply(data)
	for flag, value in pairs(data) do
		local obj = Velo.Flags[flag]
		if obj then
			if obj.Color then
				value = Color3.fromHex(value)
			end
			pcall(obj.Set, obj, value)
		end
	end
end

function Window:LoadConfiguration()
	if not self.saving then
		return false
	end
	local folder, file = self:_path()
	local raw = readFile(folder .. "/" .. file)
	local ok, data = pcall(HttpService.JSONDecode, HttpService, raw or "")
	self.loading = true
	if ok then
		apply(data)
	end
	self.loading = false
	self.autoSave = true
	return ok
end

function Window:ResetConfiguration()
	self.loading = true
	apply(self.defaults)
	self.loading = false
	self:SaveConfiguration()
end

function Window:ResetToDefaultsForProfile()
	self.loading = true
	apply(self.defaults)
	self.loading = false
	self:LoadConfiguration()
end
