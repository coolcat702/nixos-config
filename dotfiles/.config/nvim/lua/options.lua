-- non-plugin specific options and keymaps

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<left>", "")
vim.keymap.set("n", "<right>", "")
vim.keymap.set("n", "<up>", "")
vim.keymap.set("n", "<down>", "")

vim.keymap.set("n", "<C-h>", "<C-w><C-h>")
vim.keymap.set("n", "<C-l>", "<C-w><C-l>")
vim.keymap.set("n", "<C-j>", "<C-w><C-j>")
vim.keymap.set("n", "<C-k>", "<C-w><C-k>")

vim.keymap.set("n", "<leader>bx", function()
	vim.cmd("bdel!")
end, {
	desc = "Close Buffer",
})
vim.keymap.set("n", "<leader>bn", function()
	vim.cmd("enew")
end, {
	desc = "New Buffer",
})

vim.keymap.set({ "i", "v" }, "jk", "<Esc>")

vim.keymap.set("n", "x", '"_d')

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.g.have_nerd_font = true

vim.o.nu = true
vim.o.rnu = true

vim.o.mouse = ""

vim.o.smd = false
vim.o.scl = "number"
vim.o.cb = "unnamedplus"

vim.o.bri = true
vim.o.udf = true

vim.o.ic = true
vim.o.scs = true

vim.o.tgc = true

vim.o.tm = 300

vim.o.spr = true
vim.o.sb = true

vim.o.list = true
vim.o.lcs = "tab:| ,trail:·"

vim.o.cul = true

vim.o.so = 10

vim.o.ai = true
vim.o.ts = 8

vim.o.wrap = false
