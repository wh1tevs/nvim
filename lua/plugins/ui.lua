---@type LazySpec
return {
	{
		"folke/tokyonight.nvim",
		opts = {
			style = "night",
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = function(_, opts)
			opts.options.component_separators = ""
			opts.options.section_separators = ""
			opts.sections.lualine_b = {}
			opts.sections.lualine_z = {}

			opts.sections.lualine_c = {
				LazyVim.lualine.root_dir({ icon = "" }),
				{
					LazyVim.lualine.pretty_path({
						relative = "root",
						modified_sign = " [+]",
						readonly_icon = " [RO]",
						modified_hl = "StatusLine",
						directory_hl = "StatusLine",
						filename_hl = "StatusLine",
					}),
				},
			}

			local icons = LazyVim.config.icons

			local function noice_get_command()
				return require("noice").api.status.command.get()
			end

			local function noice_has_status_command()
				return package.loaded["noice"] and require("noice").api.status.command.has()
			end

			local function noice_has_status_mode()
				return package.loaded["noice"] and require("noice").api.status.mode.has()
			end
			local function noice_get_status_mode()
				return require("noice").api.status.mode.get()
			end

			local function is_dap_loaded()
				return package.loaded["dap"] and require("dap").status() ~= ""
			end

			local function dap_get_status()
				return "  " .. require("dap").status()
			end

			opts.sections.lualine_x = {
				Snacks.profiler.status(),
				{
					noice_get_command,
					cond = noice_has_status_command,
					color = function()
						return { fg = Snacks.util.color("Statement") }
					end,
				},
				{
					noice_get_status_mode,
					cond = noice_has_status_mode,
					color = function()
						return { fg = Snacks.util.color("Constant") }
					end,
				},
				{
					dap_get_status,
					cond = is_dap_loaded,
					color = function()
						return { fg = Snacks.util.color("Debug") }
					end,
				},
				{
					require("lazy.status").updates,
					cond = require("lazy.status").has_updates,
					color = function()
						return { fg = Snacks.util.color("Special") }
					end,
				},
				{
					"diagnostics",
					symbols = {
						error = icons.diagnostics.Error,
						warn = icons.diagnostics.Warn,
						info = icons.diagnostics.Info,
						hint = icons.diagnostics.Hint,
					},
				},
			}
		end,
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
