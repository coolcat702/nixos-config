-- status line
return {
	"nvim-lualine/lualine.nvim",
	config = function()
		local function diff_source()
			local gitsigns = vim.b.gitsigns_status_dict
			if not gitsigns then
				return
			end
			return {
				added = gitsigns.added,
				modified = gitsigns.changed,
				removed = gitsigns.removed,
			}
		end

		local mode_map = {
			["NORMAL"] = " Normal",
			["INSERT"] = " Insert",
			["REPLACE"] = " Replace",
			["VISUAL"] = " Visual",
			["V-LINE"] = " V-Line",
			["V-BLOCK"] = " V-Block",
			["COMMAND"] = " Cmd",
			["O-PENDING"] = " Pending",
		}

		local function buffer_count()
			local count = #vim.fn.getbufinfo({ buflisted = 1 })
			return count > 1 and count or ""
		end

		require("lualine").setup({
			sections = {
				lualine_a = {
					{
						"mode",
						fmt = function(s)
							return mode_map[s] or s
						end,
					},
				},
				lualine_b = { "branch", { "diff", source = diff_source } },
				lualine_c = {
					buffer_count,
					{
						"filename",
						file_status = true,
						newfile_status = true,
						path = 1,
						symbols = {
							modified = "",
							readonly = "",
							unnamed = "",
						},
					},
				},
				lualine_x = {
					"diagnostics",
					{
						"trouble",
						padding = { left = 1, right = 1 },
					},
				},
				lualine_y = { "filetype" },
				lualine_z = { "location" },
			},
			options = {
				section_separators = { left = "", right = "" },
				component_separators = { left = "|", right = "|" },
			},
		})
	end,
}
