local M = {}
local dashboard = require('alpha.themes.dashboard')

function M.new_file()
    vim.ui.input({ prompt = '新文件路径: ', completion = 'file' }, function(path)
        if not path or path:match('^%s*$') then
            return
        end
        vim.cmd.edit(vim.fn.fnameescape(path))
        vim.cmd.startinsert()
    end)
end

dashboard.section.header.val = {
    '███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗',
    '████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║',
    '██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║',
    '██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║',
    '██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║',
    '╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝',
}
dashboard.section.header.opts.hl = 'AlphaHeader'
dashboard.section.buttons.val = {
    dashboard.button('f', '  搜索文件', '<cmd>FzfLua files<CR>'),
    dashboard.button('g', '󰱼  搜索内容', '<cmd>FzfLua live_grep<CR>'),
    dashboard.button('n', '  新建文件', '<cmd>lua require("plugins.starter").new_file()<CR>'),
    dashboard.button('e', '  文件树', '<cmd>NvimTreeOpen<CR>'),
    dashboard.button('q', '󰅚  退出', '<cmd>confirm qall<CR>'),
}
dashboard.section.footer.val = 'C / C++  ·  Python  ·  Java'
dashboard.section.footer.opts.hl = 'AlphaFooter'
for _, button in ipairs(dashboard.section.buttons.val) do
    button.opts.hl = 'AlphaButtons'
    button.opts.hl_shortcut = 'AlphaShortcut'
end
-- 使用 dashboard 主题自带的布局和留白。
require('alpha').setup(dashboard.config)

return M
