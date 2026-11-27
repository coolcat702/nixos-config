-- extra plugins with minimal configuration
return {
	-- autopairs plugin
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	-- emmet integration (html abbreviations)
	{
		"olrtg/nvim-emmet",
		event = "InsertEnter",
		config = function()
			vim.keymap.set(
				{ "n", "v" },
				"<leader>le",
				require("nvim-emmet").wrap_with_abbreviation,
				{ desc = "Wrap with Emmet Abbreviation" }
			)
		end,
	},
	-- show keystrokes
	{
		"coolcat702/keystrokes",
		event = "VimEnter",
		keys = {
			{ "<leader>tk", "<cmd>KeystrokesToggle<cr>", desc = "Toggle Keystrokes" },
		},
		config = function()
			local keystrokes = require("keystrokes")
			keystrokes.setup()
			keystrokes.open()
		end,
	},
	-- targets
	{
		"coolcat702/targets.nvim",
		config = function()
			require("targets").setup()
		end,
	},
	-- render markdown
	{
		"OXY2DEV/markview.nvim",
		ft = { "markdown", "vimwiki" },
		opts = {
			preview = {
				filetypes = { "markdown", "vimwiki" },
				ignore_buftypes = {},
				icon_provider = "devicons",
			},
			max_length = 99999,
		},
	},
	-- notifications
	{
		"RCarriga/nvim-notify",
		lazy = false,
		opts = {
			timeout = 2,
			stages = "fade",
		},
		config = function(_, opts)
			local notify = require("notify")
			notify.setup(opts)
			vim.notify = notify
		end,
	},
	-- lua editing
	{
		"folke/lazydev.nvim",
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				"vim",
				{
					path = "${3rd}/luv/library",
					words = { "vim%.uv" },
				},
			},
		},
	},
	-- file explorer
	{
		"stevearc/oil.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "-", "<cmd>Oil<cr>", desc = "Open Directory in Oil" },
		},
		lazy = false,
		opts = {
			default_file_explorer = true,
			columns = {
				"icon",
				"size",
			},
			keymaps = {
				["<C-h>"] = false,
				["<C-s>"] = false,
				["<C-t>"] = false,
				["<C-l>"] = false,
				["<tab>"] = "actions.preview",
			},
			view_options = {
				show_hidden = true,
			},
		},
	},
	-- treesitter integration
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		main = "nvim-treesitter.config",
		opts = {
			ensure_installed = {
				"bash",
				"c",
				"cpp",
				"diff",
				"html",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"query",
				"vim",
				"vimdoc",
				"latex",
				"bibtex",
			},
			parsers = {
				latex = {
					install_info = {
						url = "https://github.com/latex-lsp/tree-sitter-latex",
						files = { "src/parser.c" },
						branch = "main",
					},
					filetype = "tex",
				},
			},
			auto_install = true,
			highlight = {
				enable = true,
			},
		},
		config = function(_, opts)
			require("nvim-treesitter.config").setup(opts)
		end,
	},
	-- show keybinds
	{
		"folke/which-key.nvim",
		event = "VimEnter",
		opts = {
			icons = {
				mappings = true,
				keys = vim.g.have_nerd_font and {} or {},
			},
			spec = {
				{ "<leader>s", group = "Search" },
				{ "<leader>t", group = "Toggle" },
				{ "<leader>l", group = "LSP" },
				{ "<leader>lg", group = "Goto" },
				{ "<leader>b", group = "Buffer" },
				{ "<leater>a", group = "Tex" },
			},
		},
	},
}
