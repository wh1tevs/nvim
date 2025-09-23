---@type LazySpec
return {
	{
		"mason-org/mason.nvim",
		opts_extend = { "ensure_installed" },
		opts = {
			ensure_installed = {
				"bash-language-server",
				"html-lsp",
				"css-lsp",
				"css-variables-language-server",
				"cssmodules-language-server",
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		opts = {
			inlay_hints = {
				enabled = false,
			},
		},
	},
}
