local ts = require("lsp_setup.typescript")

return {
	root_dir = function(bufnr, callback)
		local root_dir = ts.root(bufnr)

		if root_dir and not ts.is_native(root_dir) then
			callback(root_dir)
		end
	end,
}
