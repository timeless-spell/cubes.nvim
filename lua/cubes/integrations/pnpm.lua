local Pnpm = {}

_G.Pnpm = Pnpm

local validation_msg = "Array or string expected, but got: "

---@param packages string[] | string Npm packages to install.
---@param args string[] | string Npm add options
function Pnpm.add (packages, args)
	if type(packages) ~= "table" and type(packages) ~= "string" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(args) ~= "table" and type(args) ~= "string" and type(args) ~= "nil" then
		vim.notify(validation_msg .. type(args), vim.log.levels.ERROR)
		return
	end

	args = type(args) == "table" and args or { args }
	packages = type(packages) == "table" and packages or { packages }

	local cmd = vim.iter({ "pnpm", "add", args, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param obj vim.SystemCompleted
	local on_exit = function (obj)
		if obj.code ~= 0 then
			vim.notify("Error:\n" .. obj.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Added Succesfully:\n" .. obj.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param packages string[] | string
---@param args string[] | string
function Pnpm.update (packages, args)
	if type(packages) ~= "table" and type(packages) ~= "string" and type(packages) ~= "nil" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(args) ~= "table" and type(args) ~= "string" and type(args) ~= "nil" then
		vim.notify(validation_msg .. type(args), vim.log.levels.ERROR)
		return
	end

	args = type(args) == "table" and args or { args }
	packages = type(packages) == "table" and packages or { packages }

	---@type string[]
	local cmd = vim.iter({ "pnpm", "update", args, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param obj vim.SystemCompleted
	local on_exit = function (obj)
		if obj.code ~= 0 then
			vim.notify("Error:\n" .. obj.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Updated Succesfully:\n" .. obj.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param packages string[] | string
---@param args? string[] | string
function Pnpm.remove (packages, args)
	if type(packages) ~= "table" and type(packages) ~= "string" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(args) ~= "table" and type(args) ~= "string" and type(args) ~= "nil" then
		vim.notify(validation_msg .. type(args), vim.log.levels.ERROR)
		return
	end

	args = type(args) == "table" and args or { args }
	packages = type(packages) == "table" and packages or { packages }

	---@type string[]
	local cmd = vim.iter({ "pnpm", "remove", args, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param obj vim.SystemCompleted
	local on_exit = function (obj)
		if obj.code ~= 0 then
			vim.notify("Error:\n" .. obj.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Removed Succesfully:\n" .. obj.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

return Pnpm
