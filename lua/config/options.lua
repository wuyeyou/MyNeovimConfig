-- 基础编辑。项目内的 .editorconfig 可覆盖缩进等选项。
-- blink.pairs 已负责匹配括号高亮，避免内置 matchparen 重复扫描/覆盖颜色。
vim.g.loaded_matchparen = 1
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.fillchars:append({ eob = ' ' })
vim.opt.signcolumn = 'yes'
vim.opt.cursorline = true
vim.opt.termguicolors = true
-- 只按窗口宽度折行显示，不在源码中插入换行。
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.breakindent = true
-- 普通 y/d/p 共用系统剪贴板；保留 provider 自动选择，本机使用现有 wl-clipboard。
vim.opt.clipboard = 'unnamedplus'
vim.opt.scrolloff = 5
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.confirm = true
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.opt.winborder = 'rounded'
vim.opt.laststatus = 2
vim.opt.cmdheight = 0
vim.opt.showmode = false
-- 停留 300ms 后触发引用高亮，不在每次按键时请求服务器。
vim.opt.updatetime = 300
