require('treesitter-context').setup({
    -- 接近 VS Code Sticky Scroll：固定视口顶部所属的嵌套上下文，最多五行。
    mode = 'topline',
    max_lines = 5,
    multiline_threshold = 1,
    trim_scope = 'inner',
    on_attach = function(buf)
        return vim.bo[buf].buftype == ''
    end,
})
