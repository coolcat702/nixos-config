-- color scheme
return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			-- flavour = "latte",
			-- transparent_background = false,
			flavour = "mocha",
			transparent_background = true,
			show_end_of_buffer = false,
			term_colors = true,

			integrations = {
				cmp = true,
				gitsigns = true,
				treesitter = true,
				notify = true,
				which_key = true,
				telescope = {
					enabled = true,
				},
			},
			-- color_overrides = {
			-- 	all = {
			-- 		base = "#FFFFFF",
			-- 	},
			-- },
			custom_highlights = function(C)
				return {
					-- completion colors
					CmpItemKindSnippet = { bg = C.base, fg = C.mauve },
					CmpItemKindKeyword = { bg = C.base, fg = C.red },
					CmpItemKindText = { bg = C.base, fg = C.teal },
					CmpItemKindMethod = { bg = C.base, fg = C.blue },
					CmpItemKindConstructor = { bg = C.base, fg = C.blue },
					CmpItemKindFunction = { bg = C.base, fg = C.blue },
					CmpItemKindFolder = { bg = C.base, fg = C.blue },
					CmpItemKindModule = { bg = C.base, fg = C.blue },
					CmpItemKindConstant = { bg = C.base, fg = C.peach },
					CmpItemKindField = { bg = C.base, fg = C.green },
					CmpItemKindProperty = { bg = C.base, fg = C.green },
					CmpItemKindEnum = { bg = C.base, fg = C.green },
					CmpItemKindUnit = { bg = C.base, fg = C.green },
					CmpItemKindClass = { bg = C.base, fg = C.yellow },
					CmpItemKindVariable = { bg = C.base, fg = C.flamingo },
					CmpItemKindFile = { bg = C.base, fg = C.blue },
					CmpItemKindInterface = { bg = C.base, fg = C.yellow },
					CmpItemKindColor = { bg = C.base, fg = C.red },
					CmpItemKindReference = { bg = C.base, fg = C.red },
					CmpItemKindEnumMember = { bg = C.base, fg = C.red },
					CmpItemKindStruct = { bg = C.base, fg = C.blue },
					CmpItemKindValue = { bg = C.base, fg = C.peach },
					CmpItemKindEvent = { bg = C.base, fg = C.blue },
					CmpItemKindOperator = { bg = C.base, fg = C.blue },
					CmpItemKindTypeParameter = { bg = C.base, fg = C.blue },
				}
			end,
		})
		vim.cmd.colorscheme("catppuccin")
	end,
}
