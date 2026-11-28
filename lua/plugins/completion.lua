-- 补全包含语言服务器、文件路径、当前缓冲区和服务器返回的代码片段。
-- Rust 匹配器由稳定版本自动下载；下载失败时保留可用的 Lua 回退。
require('blink.cmp').setup({
    keymap = { preset = 'super-tab' }, -- Tab 确认补全，也可跳转片段占位符
    completion = {
        list = {
            selection = {
                preselect = function()
                    return not require('blink.cmp').snippet_active({
                        direction = 1,
                    })
                end,
                auto_insert = false,
            },
        },
        ghost_text = {
            enabled = true,
        },
        documentation = {
            window = { border = 'rounded' },
        },
        menu = {
            border = 'rounded',
            draw = {
                align_to = 'cursor',
                treesitter = { 'lsp' },
                columns = {
                    { 'label', 'label_description', gap = 1 },
                    { 'kind_icon', 'kind', gap = 1 },
                },
            },
        },
    },
    signature = {
        enabled = true,
        window = {
            border = 'rounded',
            show_documentation = false,
        },
    },
    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
            buffer = {
                min_keyword_length = 3,
            },
        },
    },
    fuzzy = { implementation = 'prefer_rust_with_warning' },
    cmdline = { enabled = false },
})
