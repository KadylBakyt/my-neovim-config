return {
  {
    "williamboman/mason.nvim",
    config = true,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim" },
    opts = {
      ensure_installed = {
        "ts_ls",
        "eslint",
        "phpactor",
        "html",
        "cssls",
        "jsonls",
        "dockerls",
        "bashls",
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = { "mason-lspconfig.nvim" },
    config = function()
      -- 🔥 Neovim 0.11 Native LSP Setup

      vim.lsp.config("ts_ls", {})
      vim.lsp.enable("ts_ls")

      vim.lsp.config("eslint", {})
      vim.lsp.enable("eslint")

      vim.lsp.config("phpactor", {})
      vim.lsp.enable("phpactor")

      vim.lsp.config("html", {})
      vim.lsp.enable("html")

      vim.lsp.config("cssls", {})
      vim.lsp.enable("cssls")

      vim.lsp.config("jsonls", {})
      vim.lsp.enable("jsonls")

      vim.lsp.config("dockerls", {})
      vim.lsp.enable("dockerls")

      vim.lsp.config("bashls", {})
      vim.lsp.enable("bashls")
    end,
  },
}