return {

  -- 🌸 THEME
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",
        transparent_background = true,
        term_colors = true,
        integrations = {
          cmp = true,
          gitsigns = true,
          nvimtree = true,
          telescope = { enabled = true },
          treesitter = true,
          native_lsp = {
            enabled = true,
            underlines = {
              errors = { "undercurl" },
              hints = { "undercurl" },
              warnings = { "undercurl" },
              information = { "undercurl" },
            },
          },
        },
      })
      vim.cmd.colorscheme("catppuccin")

      -- Keep backgrounds transparent across common UI groups.
      local transparent_groups = {
        "Normal",
        "NormalNC",
        "NormalFloat",
        "FloatBorder",
        "SignColumn",
        "EndOfBuffer",
        "NvimTreeNormal",
        "NvimTreeNormalNC",
        "NvimTreeEndOfBuffer",
      }

      for _, group in ipairs(transparent_groups) do
        vim.api.nvim_set_hl(0, group, { bg = "none" })
      end
    end,
  },

  -- 🔔 Notifications
  {
    "rcarriga/nvim-notify",
    config = function()
      local notify = require("notify")
      notify.setup({
        stages = "fade_in_slide_out",
        timeout = 2200,
        background_colour = "#000000",
        max_width = math.floor(vim.o.columns * 0.35),
        max_height = math.floor(vim.o.lines * 0.35),
      })

      vim.notify = notify
    end,
  },

  -- 🖼 ICONS
  {
    "nvim-tree/nvim-web-devicons",
    config = true,
  },

  -- 📊 STATUSLINE
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          theme = "catppuccin",
          section_separators = { left = "", right = "" },
          component_separators = { left = "│", right = "│" },
          globalstatus = true,
        },
      })
    end,
  },

  -- Tabs / buffers bar
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          separator_style = "slant",
          diagnostics = "nvim_lsp",
          always_show_bufferline = true,
          show_close_icon = false,
          show_buffer_close_icons = false,
        },
      })
    end,
  },

  -- Git gutter signs
  {
    "lewis6991/gitsigns.nvim",
    config = true,
  },

  -- Indentation guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "▏" },
      scope = { enabled = true },
    },
  },

  -- 📂 FILE TREE
  {
    "nvim-tree/nvim-tree.lua",
    name = "nvim-tree.lua",
    lazy = false,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        disable_netrw = true,
        hijack_netrw = true,
        hijack_cursor = true,
        sort_by = "case_sensitive",
        view = {
          width = 34,
          side = "left",
          preserve_window_proportions = true,
        },
        actions = {
          open_file = {
            quit_on_open = false,
            resize_window = true,
            window_picker = { enable = false },
          },
        },
        update_focused_file = {
          enable = true,
          update_root = false,
        },
        renderer = {
          root_folder_label = ":~",
          icons = {
            show = {
              git = true,
              folder = true,
              file = true,
            },
          },
        },
      })

      local api = require("nvim-tree.api")
      local augroup = vim.api.nvim_create_augroup("NvimTreePersistentSidebar", { clear = true })

      vim.api.nvim_create_autocmd("VimEnter", {
        group = augroup,
        callback = function(data)
          if vim.fn.isdirectory(data.file) == 1 then
            vim.cmd.cd(data.file)
            vim.cmd("enew")
            api.tree.open()
            api.tree.collapse_all()
            vim.cmd("wincmd p")
            return
          end

          if vim.fn.argc() == 0 then
            api.tree.open()
            vim.cmd("wincmd p")
          end
        end,
      })

      -- Replace accidental directory buffers with nvim-tree.
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
        group = augroup,
        callback = function()
          local name = vim.api.nvim_buf_get_name(0)
          if name == "" or vim.bo.filetype == "NvimTree" then
            return
          end

          if vim.fn.isdirectory(name) ~= 1 then
            return
          end

          vim.cmd.cd(name)
          vim.cmd("enew")
          api.tree.open()
          api.tree.collapse_all()
          vim.cmd("wincmd p")
        end,
      })
    end,
  },

  -- 🔎 Telescope
  {
    "nvim-telescope/telescope.nvim",
    name = "telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    config = function()
      require("telescope").setup({
        defaults = {
          layout_config = { prompt_position = "top" },
          sorting_strategy = "ascending",
          border = true,
        },
      })
    end,
  },

}