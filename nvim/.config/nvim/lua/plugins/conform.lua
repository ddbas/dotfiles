return {
	"stevearc/conform.nvim",
	opts = {},
	config = function()
		require("conform").setup({
			formatters_by_ft = {
				c = { "clang-format" },
				css = { "biome-check", "prettier", stop_after_first = true },
				html = { "prettier" },
				javascript = { "biome-check", "prettier", stop_after_first = true },
				javascriptreact = { "biome-check", "prettier", stop_after_first = true },
				json = { "biome-check", "prettier", stop_after_first = true },
				lua = { "stylua" },
				markdown = { "biome-check", "prettier", stop_after_first = true },
				rust = { "rustfmt" },
				sh = { "shfmt" },
				typescript = { "biome-check", "prettier", stop_after_first = true },
				typescriptreact = { "biome-check", "prettier", stop_after_first = true },
				yaml = { "biome-check", "prettier", stop_after_first = true },
        ["_"] = { "trim_whitespace" },
			},
			notify_on_error = true,
			notify_no_formatters = true,
		})

		-- Define 'Format' command
		-- Source: https://github.com/stevearc/conform.nvim/blob/master/doc/recipes.md#format-command
		vim.api.nvim_create_user_command("Format", function(args)
			local range = nil
			if args.count ~= -1 then
				local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
				range = {
					start = { args.line1, 0 },
					["end"] = { args.line2, end_line:len() },
				}
			end
			require("conform").format({ async = true, lsp_format = "fallback", range = range })
		end, { range = true })
	end,
}
