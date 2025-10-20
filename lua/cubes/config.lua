---@class cubes.Config.integrations
---@field pnpm boolean

local Config = {}

---@class cubes.Config
---@field integrations cubes.Config.integrations
local defaults = {
	integrations = {
		pnpm = false,
	},
}

Config.options = nil

function Config.set_config (opts)
	Config.options = vim.tbl_deep_extend("force", defaults, opts)
end

return Config
