-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.lazyvim_python_lsp = 'ty'

if vim.g.neovide then
  vim.o.guifont = "Maple_Mono_NF_CN:h14"

  if vim.env.WSL_DISTRO_NAME ~= nil then
    vim.env.PATH = vim.fn.expand("~/.local/bin") .. ":" .. vim.env.PATH
  end
end
