return {
  -- use godot editor lsp on the port 6005
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        gdscript = {
          mason = false,
        },
      },
    },
  },

  -- シンタックスハイライト
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "gdscript", "godot_resource", "gdshader" },
    },
  },
}
