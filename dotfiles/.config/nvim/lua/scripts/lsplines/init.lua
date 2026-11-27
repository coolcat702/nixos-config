-- mapping from diagnostic severity to highlight groups
local highlight_groups = {
	[vim.diagnostic.severity.ERROR] = "DiagnosticVirtualTextError",
	[vim.diagnostic.severity.WARN] = "DiagnosticVirtualTextWarn",
	[vim.diagnostic.severity.INFO] = "DiagnosticVirtualTextInfo",
	[vim.diagnostic.severity.HINT] = "DiagnosticVirtualTextHint",
}

-- convert a column index to display cell width
local function column_to_cell(bufnum, lnum, col)
	local lines = vim.api.nvim_buf_get_lines(bufnum, lnum, lnum + 1, false)
	if not vim.tbl_isempty(lines) then
		local sub = lines[1]:sub(1, col)
		return vim.fn.strdisplaywidth(sub, 0)
	end
	return col
end

-- override the default 'show' handler for virtual lines
vim.diagnostic.handlers.virtual_lines.show = function(namespace, bufnum, diagnostics)
	table.sort(diagnostics, function(a, b)
		if a.lnum ~= b.lnum then
			return a.lnum < b.lnum
		end
		return a.col < b.col
	end)

	local ns = vim.diagnostic.get_namespace(namespace)
	if not ns.user_data.virt_ns then
		ns.user_data.virt_ns = vim.api.nvim_create_namespace("lsp_virt_lines")
	end
	local virt_ns = ns.user_data.virt_ns

	vim.api.nvim_buf_clear_namespace(bufnum, virt_ns, 0, -1)

	-- build a stack of diagnostic elements per line
	local stacks = {}
	local prev_lnum, prev_col = -1, -1
	for _, d in ipairs(diagnostics) do
		stacks[d.lnum] = stacks[d.lnum] or {}
		local stack = stacks[d.lnum]
		local real_col = column_to_cell(bufnum, d.lnum, d.col)

		-- insert spacing or overlap marker
		if d.lnum ~= prev_lnum then
			table.insert(stack, { "space", string.rep(" ", real_col) })
		elseif d.col ~= prev_col then
			table.insert(stack, { "space", string.rep(" ", real_col - prev_col - 1) })
		else
			table.insert(stack, { "overlap", d.severity })
		end

		-- insert blank or diagnostic depending on message content
		if d.message:find("^%s*$") then
			table.insert(stack, { "blank", d })
		else
			table.insert(stack, { "diagnostic", d })
		end

		prev_lnum, prev_col = d.lnum, d.col
	end

	-- render the stacked elements into virtual lines
	for lnum, elems in pairs(stacks) do
		local virt_lines = {}
		for i = #elems, 1, -1 do
			if elems[i][1] == "diagnostic" then
				local d = elems[i][2]
				local left, overlap, multi = {}, false, 0

				-- construct left "gutter" symbols based on stack state
				for j = 1, i - 1 do
					local t, data = elems[j][1], elems[j][2]
					if t == "space" then
						if multi == 0 then
							table.insert(left, { data, "" }) -- just spacing
						else
							table.insert(left, { string.rep("─", #data), highlight_groups[d.severity] })
						end
					elseif t == "diagnostic" then
						if elems[j + 1][1] ~= "overlap" then
							table.insert(left, { "│", highlight_groups[data.severity] })
						end
						overlap = false
					elseif t == "blank" then
						local sym = (multi == 0) and "└" or "┴"
						table.insert(left, { sym, highlight_groups[data.severity] })
						multi = multi + 1
					elseif t == "overlap" then
						overlap = true
					end
				end

				-- determine center symbol based on overlap and multi-line connections
				local center_symbol = (overlap and multi > 0 and "┼")
					or (overlap and "├")
					or (multi > 0 and "┴")
					or "└"
				local center = { { center_symbol .. "──── ", highlight_groups[d.severity] } }

				-- add each line of the diagnostic message as a virtual line
				for msg in d.message:gmatch("([^\n]+)") do
					local vline = {}
					vim.list_extend(vline, left)
					vim.list_extend(vline, center)
					vim.list_extend(vline, { { msg, highlight_groups[d.severity] } })
					table.insert(virt_lines, vline)

					-- prepare center for next line in multi-line message
					if overlap then
						center = { { "│", highlight_groups[d.severity] }, { "     ", "" } }
					else
						center = { { "      ", "" } }
					end
				end
			end
		end

		-- set the final virtual lines for this line number
		vim.api.nvim_buf_set_extmark(bufnum, virt_ns, lnum, 0, {
			id = lnum + 1,
			virt_lines = virt_lines,
			virt_lines_above = false,
		})
	end
end

-- override the 'hide' handler to clear virtual lines
vim.diagnostic.handlers.virtual_lines.hide = function(namespace, bufnum)
	local ns = vim.diagnostic.get_namespace(namespace)
	if ns.user_data.virt_ns then
		vim.api.nvim_buf_clear_namespace(bufnum, ns.user_data.virt_ns, 0, -1)
	end
end

vim.diagnostic.config({ virtual_lines = true })
