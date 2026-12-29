--- @class my.lsp.LspConfigOpts
--- @field [1] string
--- @field ft string[]

local fidget_loaded = false

local load_fidget_once = function()
	require("lze").load({
		"fidget.nvim",
		after = function()
			if not fidget_loaded then
				fidget_loaded = true
				require("fidget").setup({})
			end
		end,
	})
end

local capabilities = require("my.completions.lib").get_capabilities()

--- @param opts my.lsp.LspConfigOpts
local lsp_config = function(opts)
	local name = opts[1]

	return vim.tbl_extend("force", {
		name,
		before = function()
			load_fidget_once()

			local lsp_modules_opts = {
				capabilities = capabilities,
				filetypes = opts.ft,
			}

			require(name)(lsp_modules_opts)
		end,
	}, opts)
end

require("lze").load({
	lsp_config({
		"my.lsp.bash",
		ft = { "bash", "sh" },
	}),
	lsp_config({
		"my.lsp.lua",
		ft = { "lua" },
	}),
	lsp_config({
		"my.lsp.nix",
		ft = { "nix" },
	}),
	lsp_config({
		"my.lsp.rust",
		ft = { "rust" },
	}),
	lsp_config({
		"my.lsp.terraform",
		ft = { "terraform", "terraform-vars" },
	}),
	lsp_config({
		"my.lsp.javascript",
		ft = {
			"javascript",
			"javascriptreact",
			"typescript",
			"typescriptreact",
		},
	}),
	lsp_config({
		"my.lsp.jq",
		ft = { "jq" },
	}),
	lsp_config({
		"my.lsp.python",
		ft = { "python" },
	}),
})
