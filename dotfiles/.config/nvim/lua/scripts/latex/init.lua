-- Helper function to get the base path and filename
local function get_tex_info()
	local file = vim.fn.expand("%:p")

	if vim.fn.fnamemodify(file, ":e") ~= "tex" then
		print("Not a .tex file.")
		return nil, nil, nil
	end
	local dir = vim.fn.expand("%:p:h")
	local basename = vim.fn.expand("%:t:r")
	local pdf_file = dir .. "/" .. basename .. ".pdf"
	return file, dir, pdf_file
end

-- Function to compile the .tex file with Tectonic
local function tex_compile()
	local file, _, _ = get_tex_info()
	if not file then
		return
	end

	local tectonic_cmd = "tectonic " .. vim.fn.shellescape(file)

	vim.cmd(string.format("RunBG %s", tectonic_cmd))
end

-- Function to open the compiled PDF with Zathura
local function tex_open()
	local _, _, pdf_file = get_tex_info()
	if not pdf_file then
		return
	end

	if vim.fn.filereadable(pdf_file) == 0 then
		print("Error: PDF file '" .. pdf_file .. "' not found. Did you compile?")
		return
	end

	local zathura_cmd = "zathura " .. vim.fn.shellescape(pdf_file) .. " & disown"

	vim.fn.system(zathura_cmd)
	print("Opened " .. pdf_file)
end

local function tex_compile_and_open()
	tex_compile()
	tex_open()
end

vim.api.nvim_create_user_command("TexCompile", tex_compile, {
	desc = "Compile the current .tex file with Tectonic",
	bang = true,
})

vim.api.nvim_create_user_command("TexOpen", tex_open, {
	desc = "Open the compiled PDF in Zathura",
	bang = true,
})

local tex_augroup = vim.api.nvim_create_augroup("TexAutomation", { clear = true })
vim.api.nvim_create_autocmd("BufWritePost", {
	group = tex_augroup,
	pattern = "*.tex",
	callback = function()
		vim.cmd("TexCompile")
	end,
	desc = "Automatically compile and open .tex files after saving",
})
vim.keymap.set("n", "<leader>ac", tex_compile, { desc = "Compile .tex file with tectonic" })
vim.keymap.set("n", "<leader>ao", tex_open, { desc = "Open .tex file with zathura" })
vim.keymap.set("n", "<leader>ab", tex_compile_and_open, { desc = "Compile and open .tex file" })
