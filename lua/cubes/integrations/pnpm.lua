local Pnpm = {}

_G.Pnpm = Pnpm

local validation_msg = "Array or string expected, but got: "

---@param packages string[] | string Npm packages to install.
---@param options string[] | string Npm add options
function Pnpm.add (packages, options)
	if type(packages) ~= "table" and type(packages) ~= "string" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(options) ~= "table" and type(options) ~= "string" and type(options) ~= "nil" then
		vim.notify(validation_msg .. type(options), vim.log.levels.ERROR)
		return
	end

	options = type(options) == "table" and options or { options }
	packages = type(packages) == "table" and packages or { packages }

	local cmd = vim.iter({ "pnpm", "add", options, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param result vim.SystemCompleted
	local on_exit = function (result)
		if result.code ~= 0 then
			vim.notify("Error:\n" .. result.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Added Succesfully:\n" .. result.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param options string[] | string Npm install options
function Pnpm.install (options)
	if type(options) ~= "table" and type(options) ~= "string" and type(options) ~= "nil" then
		vim.notify(validation_msg .. type(options), vim.log.levels.ERROR)
		return
	end

	options = type(options) == "table" and options or { options }

	local cmd = vim.iter({ "pnpm", "install", options }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param result vim.SystemCompleted
	local on_exit = function (result)
		if result.code ~= 0 then
			vim.notify("Error:\n" .. result.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Installation Succes:\n" .. result.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param packages string[] | string
---@param options string[] | string
function Pnpm.update (packages, options)
	if type(packages) ~= "table" and type(packages) ~= "string" and type(packages) ~= "nil" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(options) ~= "table" and type(options) ~= "string" and type(options) ~= "nil" then
		vim.notify(validation_msg .. type(options), vim.log.levels.ERROR)
		return
	end

	options = type(options) == "table" and options or { options }
	packages = type(packages) == "table" and packages or { packages }

	---@type string[]
	local cmd = vim.iter({ "pnpm", "update", options, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param result vim.SystemCompleted
	local on_exit = function (result)
		if result.code ~= 0 then
			vim.notify("Error:\n" .. result.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Updated Succesfully:\n" .. result.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param packages string[] | string
---@param options? string[] | string
function Pnpm.remove (packages, options)
	if type(packages) ~= "table" and type(packages) ~= "string" then
		vim.notify(validation_msg .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(options) ~= "table" and type(options) ~= "string" and type(options) ~= "nil" then
		vim.notify(validation_msg .. type(options), vim.log.levels.ERROR)
		return
	end

	options = type(options) == "table" and options or { options }
	packages = type(packages) == "table" and packages or { packages }

	---@type string[]
	local cmd = vim.iter({ "pnpm", "remove", options, packages }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param result vim.SystemCompleted
	local on_exit = function (result)
		if result.code ~= 0 then
			vim.notify("Error:\n" .. result.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Removed Succesfully:\n" .. result.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

---@param script string[] | string
---@param options string[] | string
function Pnpm.run (script, options)
	if type(script) ~= "table" and type(script) ~= "string" and type(script) ~= "nil" then
		vim.notify(validation_msg .. type(script), vim.log.levels.ERROR)
		return
	end

	if type(options) ~= "table" and type(options) ~= "string" and type(options) ~= "nil" then
		vim.notify(validation_msg .. type(options), vim.log.levels.ERROR)
		return
	end

	script = type(script) == "table" and script or { script }
	options = type(options) == "table" and options or { options }

	---@type string[]
	local cmd = vim.iter({ "pnpm", "run", options, script }):flatten():totable()

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param result vim.SystemCompleted
	local on_exit = function (result)
		if result.code ~= 0 then
			vim.notify("Error:\n" .. result.stdout, vim.log.levels.ERROR)
		else
			vim.notify("Result:\n" .. result.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

return Pnpm
