return function(opts)
	local root_markers = {
		"pyrightconfig.json",
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		".git",
	}

	vim.lsp.config["basedpyright"] = {
		cmd = { "basedpyright-langserver", "--stdio" },
		filetypes = opts.filetypes,
		root_markers = root_markers,
		settings = {
			basedpyright = {
				analysis = {
					autoSearchPaths = true,
					useLibraryCodeForTypes = true,
					diagnosticMode = "openFilesOnly",
				},
			},
		},
		capabilities = opts.capabilities or nil,
	}

	vim.lsp.config["ruff"] = {
		cmd = { "ruff", "server" },
		filetypes = opts.filetypes,
		root_markers = root_markers,
		capabilities = opts.capabilities or nil,
	}

	vim.lsp.enable("basedpyright")
	vim.lsp.enable("ruff")
end
