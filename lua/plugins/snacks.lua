-- TODO: move to options
local border = "single"

---@type LazySpec
return {
	{
		"folke/snacks.nvim",
		opts = {
			input = { enabled = false },
			picker = {
				prompt = "",
				layouts = {
					default = {
						layout = {
							box = "horizontal",
							width = 0.9,
							height = 0.9,
							{
								box = "vertical",
								border = border,
								{ win = "input", height = 1, border = "bottom" },
								{ win = "list", border = "none" },
							},
							{ win = "preview", border = border, width = 0.5 },
						},
					},
					select = {
						layout = {
							backdrop = false,
							width = 0.5,
							min_width = 80,
							height = 0.4,
							min_height = 3,
							box = "vertical",
							border = border,
							title = "{title}",
							title_pos = "center",
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list", border = "none" },
							{ win = "preview", title = "{preview}", height = 0.4, border = "top" },
						},
					},
					vertical = {
						layout = {
							width = 0.9,
							min_width = 80,
							height = 0.9,
							min_height = 30,
							box = "vertical",
							border = border,
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list" },
							{ win = "preview", height = 0.6, border = "top" },
						},
					},
				},
				sources = {
					explorer = {
						auto_close = true,
						layout = {
							preset = function()
								return vim.o.columns >= 120 and "default" or "vertical"
							end,
						},
					},
				},
			},
			styles = {
				notification = {
					border = border,
				},
				notification_history = {
					border = border,
				},
			},
		},
	},
}
