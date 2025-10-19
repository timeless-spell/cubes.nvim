local Pnpm = {}

---@param packages string[] | string
---@param args string[] | string
function Pnpm.add (packages, args)
	if type(packages) ~= "table" and type(packages) ~= "string" then
		vim.notify("Array or string expected, but got" .. type(packages), vim.log.levels.ERROR)
		return
	end

	if type(args) ~= "table" and type(packages) ~= "string" then
		vim.notify("Array or string expected, but got" .. type(args), vim.log.levels.ERROR)
		return
	end

	args = args or {}

	local cmd = vim.iter({ "add", args, packages }):flatten(2)

	---@type vim.SystemOpts
	local opts = { text = true }

	---@param obj vim.SystemCompleted
	local on_exit = function (obj)
		if obj.code ~= 0 then
			vim.notify(obj.stderr, vim.log.levels.ERROR)
		else
			vim.notify("Added Succesfully:\n" .. obj.stdout, vim.log.levels.INFO)
		end
	end

	vim.system(cmd, opts, on_exit)
end

function Pnpm.update () end

function Pnpm.remove () end

return Pnpm
