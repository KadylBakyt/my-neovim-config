return {

  -- Terminal manager: Claude Code + Lazygit + Lazydocker floating windows
  {
    "akinsho/toggleterm.nvim",
    name = "toggleterm.nvim",
    version = "*",
    cmd = { "ClaudeCode", "LazyGit", "LazyDocker", "ToggleTerm" },
    config = function()
      require("toggleterm").setup({
        hide_numbers = true,
        direction = "float",
        float_opts = {
          border = "curved",
          winblend = 3,
        },
        -- Use OS-appropriate shell
        shell = vim.o.shell,
      })

      local Terminal = require("toggleterm.terminal").Terminal

      local function make_tool_toggle(bin, title)
        local term = Terminal:new({
          cmd = bin,
          direction = "float",
          hidden = true,
          float_opts = {
            border = "curved",
            width = math.floor(vim.o.columns * 0.92),
            height = math.floor(vim.o.lines * 0.88),
          },
          on_open = function()
            vim.cmd("startinsert!")
          end,
        })

        return function()
          if vim.fn.executable(bin) ~= 1 then
            vim.notify(title .. " is not installed or not in PATH", vim.log.levels.WARN)
            return
          end
          term:toggle()
        end
      end

      local toggle_claude = make_tool_toggle("claude", "Claude Code")
      local toggle_lazygit = make_tool_toggle("lazygit", "Lazygit")
      local toggle_lazydocker = make_tool_toggle("lazydocker", "Lazydocker")

      vim.api.nvim_create_user_command("ClaudeCode", toggle_claude, { desc = "Open Claude Code terminal" })
      vim.api.nvim_create_user_command("LazyGit", toggle_lazygit, { desc = "Open Lazygit terminal" })
      vim.api.nvim_create_user_command("LazyDocker", toggle_lazydocker, { desc = "Open Lazydocker terminal" })

      -- Generic floating terminal toggle (<C-\>)
      vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })
    end,
  },

  -- Tmux / Neovim seamless pane navigation (cross-OS)
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    -- mode = "n" → normal-mode only; avoids insert-mode conflicts with Copilot
    keys = {
      { "<C-h>",  "<cmd>TmuxNavigateLeft<cr>",     mode = "n", desc = "Tmux/Window left" },
      { "<C-j>",  "<cmd>TmuxNavigateDown<cr>",     mode = "n", desc = "Tmux/Window down" },
      { "<C-k>",  "<cmd>TmuxNavigateUp<cr>",       mode = "n", desc = "Tmux/Window up" },
      { "<C-l>",  "<cmd>TmuxNavigateRight<cr>",    mode = "n", desc = "Tmux/Window right" },
      { "<C-\\>", "<cmd>TmuxNavigatePrevious<cr>", mode = "n", desc = "Tmux previous pane" },
    },
    init = function()
      -- Prevent the plugin from auto-generating its own (insert-mode) mappings.
      -- We set our own normal-mode-only bindings in `keys` above.
      vim.g.tmux_navigator_no_mappings = 1
      vim.g.tmux_navigator_disable_when_zoomed = 1
    end,
  },

}
