return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    ensure_installed = {
      "lua","javascript","typescript","php",
      "html","css","json","bash","dockerfile"
    },
    highlight = { enable = true },
  },
}