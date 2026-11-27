-- formatting
return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	keys = {
		{
			"<leader>bf",
			function()
				require("conform").format()
			end,
			mode = { "n", "v" },
			desc = "Format Buffer",
		},
	},
	config = function()
		require("conform").setup({
			-- :h conform-formatters
			formatters_by_ft = {
				html = { "prettier" },
				css = { "prettier" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				svelte = { "prettier" },
				lua = { "stylua" },
				rust = { "rustfmt" },
				c = { "astyle" },
				cpp = { "astyle" },
				cs = { "astyle" },
				java = { "astyle" },
				tex = { "tex-fmt" },
			},
			formatters = {
				prettier = {
					prepend_args = {
						-- "--plugin-search-dir=/usr/lib/node_modules",
						-- "--plugin=prettier-plugin-svelte",
						-- "--plugin=prettier-plugin-tailwindcss",
						"--use-tabs",
						"--tab-width",
						"8",
						"--experimental-ternaries",
						"--object-wrap",
						"collapse",
						"--bracket-same-line",
						"--arrow-parens",
						"avoid",
					},
				},
				astyle = {
					prepend_args = { "--indent=force-tab=8" },
				},
			},
			format_on_save = {
				lsp_fallback = true,
				async = false,
				timeout_ms = 1000,
			},
		})
	end,
}
