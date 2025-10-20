local Cubes = {}

_G.Cubes = Cubes

---@param opts cubes.Config
function Cubes.setup (opts)
	local config = require("cubes.config")
	opts = opts or {}
	config.set_config(opts)

	if config.options.integrations.pnpm then
		Cubes.pnpm = require("cubes.integrations.pnpm")
	end
end

return Cubes
