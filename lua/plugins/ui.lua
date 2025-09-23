---@type LazySpec
return {
	{
		"folke/tokyonight.nvim",
		opts = {
			style = "night",
		},
	},
	{
		"folke/noice.nvim",
		enabled = true,
		opts = {
			cmdline = {
				view = "cmdline",
				format = {
					input = { view = "cmdline" },
				},
			},
		},
	},
}
