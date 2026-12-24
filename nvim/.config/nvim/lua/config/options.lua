-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.mapleader = " " -- Your main leader (Space)
vim.g.maplocalleader = "\\" -- Your local leader (MUST be two)

-- Linux
-- vim.g.vimtex_view_method = "zathura"

-- MacOS
vim.g.vimtex_view_method = "general"
vim.g.vimtex_view_general_viewer = "/opt/homebrew/opt/zathura/bin/zathura"
vim.g.vimtex_view_general_options = "-p /opt/homebrew/opt/zathura-pdf-poppler @pdf"

vim.g.lazyvim_prettier_needs_config = true

vim.opt.conceallevel = 0

vim.opt.clipboard = "unnamedplus"
