-- Native TypeScript (7+) language server: `tsc --lsp --stdio`.
local ts = require("lsp_setup.typescript")

return {
	cmd = function(dispatchers, config)
		local bin = vim.fs.joinpath(config.root_dir, "node_modules/.bin/tsc")
		return vim.lsp.rpc.start({ bin, "--lsp", "--stdio" }, dispatchers, { cwd = config.root_dir })
	end,
	root_dir = function(bufnr, callback)
		local root_dir = ts.root(bufnr)

		if root_dir and ts.is_native(root_dir) then
			callback(root_dir)
		end
	end,
}
