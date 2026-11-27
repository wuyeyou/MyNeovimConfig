local pairs = require('blink.pairs')

-- 原生库由 scripts/bootstrap.lua 安装；普通启动不联网或编译。
if not pairs.library_available() then
    vim.notify('blink.pairs 需要安装对应版本原生库：请在配置仓库中运行 README 的 bootstrap 命令', vim.log.levels.WARN)
    return
end

pairs.setup({
    mappings = {
        cmdline = false,
        disabled_filetypes = { 'alpha', 'NvimTree', 'fzf', 'help', 'checkhealth' },
        -- 环绕交给 nvim-surround；保留 Blink 补全文档的 Ctrl-b 快捷键。
        wrap = { ['<C-b>'] = false, ['<C-S-b>'] = false },
    },
    -- 默认启用括号层级颜色、未匹配提示和光标处配对高亮。
})
