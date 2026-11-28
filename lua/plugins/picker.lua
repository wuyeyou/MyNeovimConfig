local original_select = vim.ui.select
local function select(...)
    require('fzf-lua')
    return vim.ui.select(...)
end
vim.ui.select = select

-- 保留插件原生的 :FzfLua 和补全，第一次 require 时应用配置。
package.preload['fzf-lua'] = function(name)
    package.preload[name] = nil
    package.loaded[name] = nil -- 清除当前 require 标记，交回正常模块搜索。
    local fzf = require(name)

    -- 让 fzf-lua 注销选择器时恢复真正的原始选择器。
    if vim.ui.select == select then
        vim.ui.select = original_select
    end
    fzf.setup({
        'border-fused',
        fzf_colors = true,
        winopts = {
            width = 0.90,
            height = 0.90,
            row = 0.5,
            col = 0.5,
            backdrop = 100,
            preview = {
                layout = 'horizontal',
                horizontal = 'right:50%',
                wrap = true,
            },
        },
        files = {
            file_icons = true,
            git_icons = false,
            formatter = 'path.filename_first',
            line_query = true,
            hidden = false,
        },
        grep = {
            file_icons = true,
            git_icons = false,
            formatter = 'path.filename_first',
        },
        ui_select = {},
    })
    return fzf
end
