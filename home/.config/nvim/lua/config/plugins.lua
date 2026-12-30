require("lazy").setup({
  spec = {
    {
      "RRethy/base16-nvim",
      lazy = false,
      priority = 1000,
      config = function()
        vim.cmd("colorscheme base16-oceanicnext")
      end,
    },
    {
      "nvim-tree/nvim-tree.lua",
      lazy = false,
      config = function()
        require("nvim-tree").setup({
          disable_netrw = true,
          hijack_netrw = true,
          filters = {
            git_ignored = false,
          },
          view = {
            side = "left",
            width = 35,
            number = false,
            relativenumber = false,
          },
          renderer = { group_empty = true },
          actions = { open_file = { resize_window = true } },
        })

        vim.api.nvim_create_autocmd("VimEnter", {
          once = true,
          callback = function()
            if vim.fn.argc() == 0 then
              require("nvim-tree.api").tree.toggle({ focus = false })
            end
          end,
        })
      end,
      keys = {
        { "<leader>ft", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file tree" },
        { "<leader>fe", "<cmd>NvimTreeFindFile<CR>", desc = "Reveal current file" },
      },
    },
    {
      "nvim-telescope/telescope.nvim",
      dependencies = { "nvim-lua/plenary.nvim" },
      cmd = "Telescope",
      keys = {
        { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
        { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Search in files" },
        { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Find buffers" },
        { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Find document symbols" },
        { "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<CR>", desc = "Find workspace symbols" },
        { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Find help" },
      },
      config = function()
        local actions = require("telescope.actions")
        require("telescope").setup({
          defaults = {
            mappings = {
              i = {
                ["<C-n>"] = actions.move_selection_next,
                ["<C-p>"] = actions.move_selection_previous,
              },
            },
          },
          pickers = {
            live_grep = {
              additional_args = { "--no-ignore" },
            },
          },
        })
      end,
    },
    {
      "tpope/vim-fugitive",
      cmd = { "Git", "Gdiffsplit", "Gvdiffsplit" },
    },
  },
  install = { missing = true },
  checker = { enabled = false },
  change_detection = { enabled = false },
})
