-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- use tab indent in GDScript
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "gdscript", "gdshader" },
  callback = function()
    vim.bo.expandtab = false
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 4
    vim.bo.softtabstop = 4
  end,
})

-- start server when current dir uses godot
if vim.fn.filereadable(vim.fn.getcwd() .. "/project.godot") == 1 then
  pcall(vim.fn.serverstart, "/tmp/godot.pipe")
end
