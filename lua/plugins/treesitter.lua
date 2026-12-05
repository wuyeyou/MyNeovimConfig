-- 只管理本次需要的解析器。不在每次启动时联网安装或编译。
require('nvim-treesitter').setup({})
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('config.treesitter', { clear = true }),
    pattern = { 'c', 'cpp', 'python', 'java', 'go', 'gomod', 'gowork', 'gosum', 'lua', 'vim', 'help', 'markdown', 'query' },
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(vim.bo[ev.buf].filetype)
        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(ev.buf, lang)
        end
        -- 缺失的解析器继续使用内置 syntax；不隐藏真实的查询/兼容性错误。
    end,
})
