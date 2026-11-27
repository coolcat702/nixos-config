return {
	{
		-- mason
		"williamboman/mason.nvim",
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},

	{
		-- core LSP
		"neovim/nvim-lspconfig",
		cmd = { "LspInfo", "LspStart" },
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			{ "hrsh7th/cmp-nvim-lsp" },
			{ "williamboman/mason.nvim" },
			{ "williamboman/mason-lspconfig.nvim" },
		},
		config = function()
			-- global capabilities
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

			-- LspAttach keymaps
			vim.api.nvim_create_autocmd("LspAttach", {
				desc = "LSP actions",
				callback = function(event)
					local buf = event.buf

					vim.keymap.set("n", "<leader>lgd", vim.lsp.buf.definition, {
						desc = "Definition",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lgD", vim.lsp.buf.declaration, {
						desc = "Declaration",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lgi", vim.lsp.buf.implementation, {
						desc = "Implementation",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lgo", vim.lsp.buf.type_definition, {
						desc = "Type Definition",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lgr", vim.lsp.buf.references, {
						desc = "References",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lgs", vim.lsp.buf.signature_help, {
						desc = "Signature Help",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, {
						desc = "Rename",
						buffer = buf,
					})
					vim.keymap.set("n", "<leader>lc", vim.lsp.buf.code_action, {
						desc = "Code Action",
						buffer = buf,
					})
				end,
			})

			-- define configs
			vim.lsp.config("ccls", {
				cmd = { "ccls" },
				capabilities = capabilities,
				init_options = {
					cache = {
						directory = vim.fn.stdpath("cache") .. "/ccls",
					},
					clang = {
						extraArgs = {
							"-std=C23",
							"-Wall",
							"-Iinclude",
							"-D_GNU_SOURCE",
						},
					},
				},
				root_dir = function()
					return vim.fn.getcwd()
				end,
			})

			vim.lsp.config("rust_analyzer", {
				cmd = { "rust-analyzer" },
				capabilities = capabilities,
				settings = {
					["rust-analyzer"] = {
						checkOnSave = true,
					},
				},
			})

			require("mason-lspconfig").setup({
				automatic_installation = true,
				ensure_installed = {
					"rust_analyzer",
				},
				handlers = {
					-- default handler for servers without custom vim.lsp.config
					function(server)
						if not vim.lsp.get_configs()[server] then
							vim.lsp.config(server, {
								capabilities = capabilities,
							})
						end
						vim.lsp.enable(server)
					end,

					["ccls"] = function()
						vim.lsp.enable("ccls")
					end,

					["rust_analyzer"] = function()
						vim.lsp.enable("rust_analyzer")
					end,
				},
			})
		end,
	},

	{
		-- manage diagnostics
		"folke/trouble.nvim",
		opts = {
			auto_close = true,
		},
		cmd = "Trouble",
		keys = {
			{
				"<leader>tx",
				"<cmd>Trouble diagnostics toggle<cr>",
				desc = "Diagnostics (Trouble)",
			},
			{
				"<leader>tb",
				"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
				desc = "Buffer Diagnostics (Trouble)",
			},
			{
				"<leader>ts",
				"<cmd>Trouble symbols toggle<cr>",
				desc = "Symbols (Trouble)",
			},
		},
	},
}
