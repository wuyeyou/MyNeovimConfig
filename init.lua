vim.loader.enable()

-- Neovim 0.12+ · C/C++ / Python / Java
-- 入口只负责加载；插件版本记录在 nvim-pack-lock.json。
assert(vim.fn.has('nvim-0.12') == 1, '本配置需要 Neovim 0.12 或更新版本')

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

require('config.options')
require('config.neovide')
require('plugins')
require('config.keymaps')
