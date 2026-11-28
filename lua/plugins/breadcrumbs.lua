-- 窗口顶部的面包屑导航：显示精简文件路径与当前代码结构/Markdown 标题层级。
local excluded_filetypes = {
    alpha = true,
    NvimTree = true,
    fzf = true,
    crunner = true,
    qf = true,
    help = true,
    checkhealth = true,
    man = true,
}

local function should_enable(buf, win)
    buf = vim._resolve_bufnr(buf)
    if not vim.api.nvim_buf_is_valid(buf) or not vim.api.nvim_win_is_valid(win) then
        return false
    end
    if vim.fn.win_gettype(win) ~= '' or vim.wo[win].winbar ~= '' then
        return false
    end

    -- 仅在普通文件与 suda 等 acwrite 缓冲区启用，排除终端与工具窗口。
    local bt = vim.bo[buf].buftype
    if bt ~= '' and bt ~= 'acwrite' then
        return false
    end
    if excluded_filetypes[vim.bo[buf].filetype] then
        return false
    end

    local name = vim.api.nvim_buf_get_name(buf)
    if name == '' then
        return false
    end
    local stat = vim.uv.fs_stat(name)
    if stat and stat.size > 1024 * 1024 then
        return false
    end

    return true
end

-- 优先相对工作目录或项目根目录，避免打开外部文件时展开冗长的系统绝对路径。
local function path_root(buf, win)
    local name = vim.fs.normalize(vim.api.nvim_buf_get_name(buf))
    local ok, cwd = pcall(vim.fn.getcwd, win)
    local base = vim.fs.normalize(ok and cwd or vim.fn.getcwd())
    if name:sub(1, #base + 1) == base .. '/' then
        return base
    end

    local git_root = vim.fs.root(buf, '.git')
    if git_root then
        return vim.fs.normalize(git_root)
    end

    local home = vim.uv.os_homedir()
    if home then
        home = vim.fs.normalize(home)
        if name:sub(1, #home + 1) == home .. '/' then
            return home
        end
    end
    return base
end

require('dropbar').setup({
    icons = {
        ui = {
            bar = {
                separator = ' › ',
                extends = '…',
            },
            menu = {
                separator = ' ',
                indicator = '› ',
            },
        },
    },
    bar = {
        enable = should_enable,
        padding = {
            left = 1,
            right = 1,
        },
        sources = function(buf, _)
            local sources = require('dropbar.sources')
            local utils = require('dropbar.utils')
            if vim.bo[buf].filetype == 'markdown' then
                return {
                    sources.path,
                    sources.markdown,
                }
            end
            return {
                sources.path,
                utils.source.fallback({
                    sources.lsp,
                    sources.treesitter,
                }),
            }
        end,
    },
    menu = {
        scrollbar = {
            enable = true,
            background = false,
        },
        win_configs = {
            border = 'rounded',
        },
    },
    sources = {
        path = {
            max_depth = 3,
            unique = true,
            relative_to = path_root,
            -- 关闭路径项替换缓冲区预览，避免展开目录菜单时面包屑栏消失导致正文跳动。
            preview = false,
        },
    },
})
