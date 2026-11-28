-- Neovide 专属字体、浮窗外观和输入法；终端中的字体由终端自己管理。
if not vim.g.neovide then
    return
end

vim.o.guifont = 'Maple Mono NF CN:h13'

-- 窗口顶部留白让胶囊标签栏避免紧贴边框；底边与左右保持利落贴合。
vim.g.neovide_padding_top = 10
vim.g.neovide_padding_bottom = 0
vim.g.neovide_padding_left = 0
vim.g.neovide_padding_right = 0

vim.keymap.set('c', '<C-v>', '<C-r>+', { desc = '粘贴系统剪贴板' })
vim.keymap.set('c', '<C-BS>', '<C-w>', { desc = '删除前一个单词' })

-- 由插件保留细边框，前端不再为浮窗叠加投影和背景模糊。
vim.g.neovide_floating_shadow = false
vim.g.neovide_floating_blur_amount_x = 0.0
vim.g.neovide_floating_blur_amount_y = 0.0

-- 预编辑插件仅在 Neovide 中加载，普通终端不注册 IME 处理器。
vim.api.nvim_create_autocmd('UIEnter', {
    group = vim.api.nvim_create_augroup('config.neovide.preedit', { clear = true }),
    once = true,
    callback = function()
        require('neov-ime').setup()
    end,
})

-- 控制当前 Neovide 窗口的 IME，不调用外部进程或修改全局输入法。
local function update_ime()
    local mode = vim.api.nvim_get_mode().mode
    vim.g.neovide_input_ime = mode:match('^[iRst]') ~= nil
        or (mode == 'c' and (vim.fn.getcmdtype() == '/' or vim.fn.getcmdtype() == '?'))
end
vim.g.neovide_input_ime = false
vim.api.nvim_create_autocmd({ 'ModeChanged', 'UIEnter', 'FocusGained' }, {
    group = vim.api.nvim_create_augroup('config.neovide.ime', { clear = true }),
    callback = update_ime,
})

-- Neovide 0.16+ 默认按系统更新 background；不要在这里固定 light 或 dark。
-- neovide_theme 的默认值 auto 控制窗口主题，保留默认即可。
