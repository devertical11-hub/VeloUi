local function run(callback, ...)
	if callback then
		task.spawn(callback, ...)
	end
end

return run
