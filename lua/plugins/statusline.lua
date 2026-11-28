require('lualine').setup({
    options = {
        theme = 'catppuccin-nvim',
        globalstatus = false,
        component_separators = '',
        section_separators = { left = '', right = '' },
        disabled_filetypes = { statusline = { 'alpha', 'NvimTree' } },
        ignore_focus = { 'NvimTree', 'dropbar_menu', 'dropbar_menu_fzf' },
    },
    sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'filetype' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
    },
})

-- 让禁用 lualine 后的文件树底部空白状态栏融入 NvimTreeNormal 背景。
vim.api.nvim_create_autocmd({ 'FileType', 'BufWinEnter' }, {
    group = vim.api.nvim_create_augroup('config.statusline.nvimtree', { clear = true }),
    callback = function(ev)
        if vim.bo[ev.buf].filetype ~= 'NvimTree' then
            return
        end
        for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
            vim.wo[win].statusline = '%#NvimTreeNormal#%='
        end
    end,
})
