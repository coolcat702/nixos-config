return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup()

		vim.filetype.add({ extension = { iota = "iota" } })

		-- tell nvim-treesitter where the Iota parser lives
		vim.api.nvim_create_autocmd("User", {
			pattern = "TSUpdate",
			callback = function()
				require("nvim-treesitter.parsers").iota = {
					install_info = {
						url = "https://github.com/coolcat702/tree-sitter-iota",
						branch = "master",
						queries = "queries",
					},
				}
			end,
		})

		-- highlighting (and optional folding) for Iota buffers
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "iota",
			callback = function()
				vim.treesitter.start()
				vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
			end,
		})
	end,
}
