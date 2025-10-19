local Cubes = {}

function Cubes.setup (opts)
	opts = opts or {}
	if opts.package_managers.pnpm == true then
		require("cubes.package_managers.pnpm")
	end
end

return Cubes
