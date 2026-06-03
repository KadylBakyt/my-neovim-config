vim.g.mapleader = " "
vim.opt.termguicolors = true

-- Disable netrw so directory buffers do not open as "Netrw Directory Listing".
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.lazy")
require("config.options")
require("config.keymaps")


