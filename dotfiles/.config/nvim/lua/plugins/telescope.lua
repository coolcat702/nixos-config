-- fuzzy finder
return {
	"nvim-telescope/telescope.nvim",
	event = "VimEnter",
	branch = "0.1.x",
	dependencies = {
		"nvim-telescope/telescope-fzf-native.nvim",
		"nvim-lua/plenary.nvim",
	},
	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")
		telescope.setup({
			extensions = {
				fzf = {},
			},
			defaults = {
				width = 0.8,
				height = 0.8,
				theme = "dropdown",
			},
		})
		pcall(telescope.load_extension, "fzf")

		vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "Help" })
		vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "Keymaps" })
		vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "Files" })
		vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "Buffers" })
		vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "Nvim Help" })

		vim.keymap.set("n", "<leader>sb", function()
			builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
				previewer = false,
			}))
		end, { desc = "Current Buffer" })

		vim.keymap.set("n", "<leader>sn", function()
			builtin.find_files({ cwd = vim.fn.stdpath("config") })
		end, { desc = "Search Neovim Files" })

		vim.keymap.set("n", "<leader>sp", function()
			builtin.live_grep({ cwd = vim.fn.getcwd() })
		end, { desc = "Grep Project" })
	end,
}
