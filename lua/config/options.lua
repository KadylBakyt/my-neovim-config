local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.wrap = false
opt.autoread = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true
opt.swapfile = false
opt.backup = false
opt.undofile = true

local undo_dir = vim.fn.stdpath("state") .. "/undo"
if vim.fn.isdirectory(undo_dir) == 0 then
  vim.fn.mkdir(undo_dir, "p")
end
opt.undodir = undo_dir

-- Cross-OS clipboard
if vim.fn.has("wsl") == 1 then
  -- WSL: use win32yank for Windows clipboard
  vim.g.clipboard = {
    name = "win32yank-wsl",
    copy = {
      ["+"] = "win32yank.exe -i --crlf",
      ["*"] = "win32yank.exe -i --crlf",
    },
    paste = {
      ["+"] = "win32yank.exe -o --lf",
      ["*"] = "win32yank.exe -o --lf",
    },
    cache_enabled = 0,
  }
else
  -- macOS (pbcopy/pbpaste) and Linux (xclip/xsel/wl-clipboard) via unnamedplus
  opt.clipboard = "unnamedplus"
end

-- Terminal: keep terminal buffer alive when switching windows
opt.hidden = true

-- Reduce key/input latency in terminal + tmux environments
opt.timeoutlen = 300
opt.ttimeoutlen = 0
opt.updatetime = 200