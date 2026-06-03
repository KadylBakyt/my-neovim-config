return {
  {
    "zbirenbaum/copilot.lua",
    lazy = false,
    config = function()
      require("copilot").setup({
        auth_provider_url = "https://github.com/",
        suggestion = {
          enabled = true,
          auto_trigger = true,
          -- <Tab> accept is handled by nvim-cmp smart mapping (see cmp.lua).
          -- Alt keys work on both Linux and macOS without tmux conflicts.
          keymap = {
            accept        = false,    -- handled by cmp smart <Tab>
            accept_word   = "<M-w>",  -- accept one word
            next          = "<M-]>",  -- next suggestion  (Alt + ])
            prev          = "<M-[>",  -- prev suggestion  (Alt + [)
            dismiss       = "<C-x>",  -- dismiss ghost text
          },
        },
        panel = { enabled = false },
      })
    end,
  },
}