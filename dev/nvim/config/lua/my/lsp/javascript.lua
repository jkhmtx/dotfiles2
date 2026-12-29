return function(opts)
	vim.lsp.config["tsgo"] = {
		cmd = { "tsc", "--lsp", "--stdio" },
		filetypes = opts.filetypes,
		capabilities = opts.capabilities,
		root_markers = {
			{ "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lock", "bun.lockb" },
			".git",
		},
	}

	vim.lsp.enable("tsgo")
end
