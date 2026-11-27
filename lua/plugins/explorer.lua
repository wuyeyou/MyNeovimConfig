require('nvim-tree').setup({
    -- 由文件树禁用 netrw 并接管目录，无需清除 netrw 的事件组。
    disable_netrw = true,
    hijack_netrw = false,
    renderer = {
        group_empty = true,
        indent_markers = { enable = true },
    },
    update_focused_file = { enable = true },
    diagnostics = { enable = true },
})
