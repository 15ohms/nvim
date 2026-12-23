-- COLORSCHEME / THEMING
vim.cmd[[colorscheme kanagawa]]

-- VIM OPTIONS
vim.g.mapleader = " "

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2

vim.opt.number = true
vim.opt.relativenumber = true

vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function(args)
    local ext = vim.fn.fnamemodify(args.file, ":e"):lower()
    if vim.tbl_contains({ "cpp", "hpp", "h", "c", "cxx" }, ext) then
      vim.lsp.buf.format({ bufnr = args.buf, name = "clangd" })
    end
  end,
})


-- VIM KEYBINDS
local map = function(mode, keys, func, desc)
	vim.keymap.set(mode, keys, func, {desc = desc})
end

map("n", "<C-t>", ":tabnew<cr>", "Creates a new tab")
map("n", "<C-S-w>", ":tabclose<cr>", "Closes focused tab")
map("n", "<C-v>", ":vsplit<cr>", "Splits Tab [V]ertically")
map("n", "<C-h>", ":split<cr>", "Splits [H]orizontally")
map("n", "<leader>fe", ":Ex<cr>", "[F]ile [E]xplorer")
vim.keymap.set("n", "H", vim.diagnostic.open_float, {
  desc = "Show diagnostics",
})

-- NOW AT THE END: LOAD THE PLUGIN SETTINGS
require("config.editor")
require("config.telescope")
