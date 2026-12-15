return {
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      {
        "-",
        function()
          require("oil").open()
        end,
        desc = "Open parent directory",
      },
    },
    opts = {
      keymaps = {
        ["g?"] = { "actions.show_help", mode = "n", desc = " Show help" },
        ["<CR>"] = { "actions.select", desc = "󰏌 Open file/directory" },
        ["<C-v>"] = { "actions.select", opts = { vertical = true }, desc = "󰤼 Open in vertical split" },
        ["<C-s>"] = { "actions.select", opts = { horizontal = true }, desc = "󰤻 Open in horizontal split" },
        ["<C-t>"] = { "actions.select", opts = { tab = true }, desc = "󰓩 Open in new tab" },
        ["<C-p>"] = { "actions.preview", desc = "󰋇 Preview file" },
        ["<C-c>"] = { "actions.close", mode = "n", desc = "󰅖 Close oil" },
        ["<C-l>"] = { "actions.refresh", desc = "󰑐 Refresh" },
        ["-"] = { "actions.parent", mode = "n", desc = "󰁞 Go to parent directory" },
        ["_"] = { "actions.open_cwd", mode = "n", desc = "󰉖 Open current working directory" },
        ["`"] = { "actions.cd", mode = "n", desc = "󰉖 Change directory" },
        ["g~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n", desc = "󰉖 Change directory (tab scope)" },
        ["gs"] = { "actions.change_sort", mode = "n", desc = "󰒺 Change sort order" },
        ["gx"] = { "actions.open_external", desc = "󰏌 Open with external program" },
        ["g."] = { "actions.toggle_hidden", mode = "n", desc = "󰘓 Toggle hidden files" },
        ["g\\"] = { "actions.toggle_trash", mode = "n", desc = "󰩺 Toggle trash" },
      },
    },
  },
}
