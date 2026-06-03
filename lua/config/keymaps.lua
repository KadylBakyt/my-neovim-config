local map = vim.keymap.set

-- Save / Quit
map("n", "<leader>w", function()
  local ok, err = pcall(vim.cmd, "write")
  if ok then
    vim.notify("Saved successfully", vim.log.levels.INFO, { title = "Write" })
    return
  end

  vim.notify(err, vim.log.levels.ERROR, { title = "Write failed" })
end, { desc = "Save file with status", silent = true })
map("n", "<leader>q", ":q<CR>")

-- Clear highlight
map("n", "<leader>h", ":nohlsearch<CR>")

-- Explorer (stable)
map("n", "<leader>e", function()
  vim.cmd("NvimTreeFocus")
end, { desc = "Explorer focus", silent = true })

map("n", "<leader>E", function()
  vim.cmd("NvimTreeToggle")
end, { desc = "Explorer toggle", silent = true })

map("n", "<leader>ef", function()
  vim.cmd("NvimTreeFindFile")
end, { desc = "Explorer find current file", silent = true })

-- Telescope
map("n", "<leader>ff", function()
  vim.cmd("Telescope find_files")
end, { desc = "Find files", silent = true })

map("n", "<leader>fg", function()
  vim.cmd("Telescope live_grep")
end, { desc = "Live grep", silent = true })

map("n", "<leader>fb", function()
  vim.cmd("Telescope buffers")
end, { desc = "Buffers", silent = true })

map("n", "<C-p>", function()
  vim.cmd("Telescope find_files")
end, { desc = "Find files (alt)", silent = true })

map("n", "<leader>sg", function()
  vim.cmd("Telescope live_grep")
end, { desc = "Search by grep (alt)", silent = true })

-- Terminal tools
map("n", "<leader>cc", function()
  vim.cmd("ClaudeCode")
end, { desc = "Claude Code", silent = true })

map("n", "<leader>lg", function()
  vim.cmd("LazyGit")
end, { desc = "Lazygit", silent = true })

map("n", "<leader>ld", function()
  vim.cmd("LazyDocker")
end, { desc = "Lazydocker", silent = true })

-- Window splits
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontal" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close split" })

-- Tab pages
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Next tab" })
map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "<leader>tt", "<cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close tab" })

-- Buffer navigation
map("n", "<S-l>", ":bnext<CR>", { desc = "Next buffer" })
map("n", "<S-h>", ":bprev<CR>", { desc = "Prev buffer" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- LSP Keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = vim.keymap.set
    local opts = { buffer = args.buf }

    map("n", "gd", vim.lsp.buf.definition, opts)
    map("n", "gD", vim.lsp.buf.declaration, opts)
    map("n", "gi", vim.lsp.buf.implementation, opts)
    map("n", "gr", vim.lsp.buf.references, opts)
    map("n", "K", vim.lsp.buf.hover, opts)
    map("n", "<leader>rn", vim.lsp.buf.rename, opts)
    map("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  end,
})

-- Diagnostics
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "<leader>de", vim.diagnostic.open_float)

-- Auto-refresh buffers changed by external tools like Claude Code
vim.api.nvim_create_augroup("AutoReadExternalChanges", { clear = true })
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = "AutoReadExternalChanges",
  callback = function()
    if vim.bo.buftype == "" and not vim.bo.modified then
      vim.cmd("checktime")
    end
  end,
})