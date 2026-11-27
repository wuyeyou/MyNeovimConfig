require('nvim-tree').setup({
    -- netrw 已在 options 中禁用，无需再清空其不存在的 FileExplorer 事件组。
    hijack_netrw = false,
    renderer = {
        group_empty = true,
        indent_markers = { enable = true },
    },
    update_focused_file = { enable = true },
    diagnostics = { enable = true },
})
