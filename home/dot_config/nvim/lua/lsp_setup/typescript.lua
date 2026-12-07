-- Routes JS/TS buffers to the right server:
--   TypeScript >= 7 (native, no tsserver.js) -> tsc --lsp
--   otherwise                                -> ts_ls (typescript-language-server)
-- Deno projects are left to denols.
local M = {}

local major_cache = {} ---@type table<string, integer|false>

---@param root string
---@return integer|false
local function workspace_ts_major(root)
	if major_cache[root] == nil then
		local major = false
		local pkg = vim.fs.joinpath(root, "node_modules/typescript/package.json")
		local ok, lines = pcall(vim.fn.readfile, pkg)
		if ok then
			local decoded_ok, decoded = pcall(vim.json.decode, table.concat(lines, "\n"))
			local version = decoded_ok and vim.version.parse(decoded.version or "") or nil
			major = version and version.major or false
		end
		major_cache[root] = major
	end
	return major_cache[root]
end

---@param bufnr integer
---@return string|nil
function M.root(bufnr)
	if vim.fs.root(bufnr, { "deno.json", "deno.jsonc" }) then
		return nil
	end
	return vim.fs.root(bufnr, { "tsconfig.json", "jsconfig.json", "package.json" })
end

---@param root string
---@return boolean
function M.is_native(root)
	local major = workspace_ts_major(root)
	return major and major >= 7 or false
end

return M
