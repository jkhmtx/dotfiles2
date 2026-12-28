local js_ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" }

local linters_by_ft = {
	sh = { "shellcheck" },
	bash = { "shellcheck" },
	terraform = { "tflint" },
}

local biome_configs = { "biome.json", "biome.jsonc" }
local eslint_configs = {
	"eslint.config.js",
	"eslint.config.mjs",
	"eslint.config.cjs",
	"eslint.config.ts",
	".eslintrc",
	".eslintrc.js",
	".eslintrc.cjs",
	".eslintrc.json",
	".eslintrc.yml",
	".eslintrc.yaml",
}

local js_linters = function(bufnr)
	local linters = {}
	if vim.fs.root(bufnr, biome_configs) then
		table.insert(linters, "biomejs")
	end
	if vim.fs.root(bufnr, eslint_configs) then
		table.insert(linters, "eslint")
	end
	return linters
end

require("lze").load({
	{
		"nvim-lint",
		ft = vim.list_extend(vim.tbl_keys(linters_by_ft), js_ft),
		after = function(_)
			require("lint").linters_by_ft = linters_by_ft

			vim.api.nvim_create_autocmd({ "BufWritePost" }, {
				callback = function(args)
					if vim.tbl_contains(js_ft, vim.bo[args.buf].filetype) then
						require("lint").try_lint(js_linters(args.buf))
					else
						require("lint").try_lint()
					end
				end,
			})
		end,
	},
})
