-- 顶部文件标签栏：实心主胶囊 + 柔和浅底次胶囊，自动跟随 Catppuccin 亮暗主题。
vim.opt.mousemoveevent = true

local palettes = require('catppuccin.palettes')
local color_utils = require('catppuccin.utils.colors')

local LEFT_CAP = ''
local RIGHT_CAP = ''
local CLOSE_ICON = '󰅖'
local MODIFIED_ICON = '●'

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

local theme = {}

local function refresh_theme()
    local is_light = vim.o.background == 'light'
    local c = palettes.get_palette(is_light and 'latte' or 'mocha')
    local blend = color_utils.blend

    local bar_bg = c.base
    local active_bg = c.blue
    local active_fg = is_light and blend('#ffffff', c.base, 0.65) or c.crust

    -- 柔和低对比度的非当前胶囊底色，自然悬浮于 base 顶栏之上。
    local inactive_bg = is_light
        and blend(c.blue, blend(c.surface0, c.base, 0.58), 0.05)
        or c.surface0

    local hover_bg = is_light
        and blend(c.blue, inactive_bg, 0.15)
        or blend(c.blue, c.surface0, 0.18)

    local modified_bg = is_light
        and blend(c.peach, inactive_bg, 0.12)
        or blend(c.peach, inactive_bg, 0.12)

    local modified_hover_bg = is_light
        and blend(c.peach, hover_bg, 0.14)
        or blend(c.peach, hover_bg, 0.14)

    theme = {
        bar_bg = bar_bg,
        active_bg = active_bg,
        active_fg = active_fg,
        active_muted = blend(active_fg, active_bg, 0.72),
        active_modified = is_light and blend('#ffffff', c.yellow, 0.45) or c.crust,
        inactive_bg = inactive_bg,
        hover_bg = hover_bg,
        modified_bg = modified_bg,
        modified_hover_bg = modified_hover_bg,
        inactive_fg = c.subtext1,
        inactive_hover_fg = c.text,
        prefix_fg = c.overlay1,
        close_fg = c.overlay0,
        close_hover_fg = c.red,
        modified_fg = c.peach,
        sidebar_icon = c.blue,
        sidebar_fg = c.subtext0,
        rhs_fg = c.overlay1,
        rhs_hover_fg = c.blue,
        tab_active_bg = c.surface1,
        tab_active_fg = c.text,
    }
end

refresh_theme()

vim.api.nvim_create_autocmd({ 'ColorScheme', 'OptionSet' }, {
    group = vim.api.nvim_create_augroup('config.tabline.theme', { clear = true }),
    callback = function(ev)
        if ev.event == 'OptionSet' and ev.match ~= 'background' then
            return
        end
        refresh_theme()
        pcall(function()
            require('nvim-web-devicons').refresh()
        end)
        vim.schedule(function()
            vim.cmd.redrawtabline()
        end)
    end,
})

local function pill_bg(buffer)
    if buffer.is_focused then
        return theme.active_bg
    end
    if buffer.buf_hovered then
        return buffer.is_modified and theme.modified_hover_bg or theme.hover_bg
    end
    return buffer.is_modified and theme.modified_bg or theme.inactive_bg
end

local function is_valid_buffer(buffer)
    -- 保留普通文件与 suda 等 acwrite 缓冲区，排除终端、面板和工具缓冲区。
    if buffer.type ~= '' and buffer.type ~= 'acwrite' then
        return false
    end
    if excluded_filetypes[buffer.filetype] then
        return false
    end
    return true
end

-- 关闭缓冲区：保持分屏与文件树布局不变，未保存文件交由 Neovim 原生 confirm 流程处理。
local function close_buffer(buffer)
    local bufnr = buffer and buffer.number
    if not bufnr or not vim.api.nvim_buf_is_valid(bufnr) then
        return
    end

    local visible = require('cokeline.buffers').get_visible()
    local target
    for i, b in ipairs(visible) do
        if b.number == bufnr then
            local neighbor = visible[i + 1] or visible[i - 1]
            if neighbor and vim.api.nvim_buf_is_valid(neighbor.number) then
                target = neighbor.number
            end
            break
        end
    end

    local wins = vim.fn.win_findbuf(bufnr)
    local created_empty
    if #wins > 0 then
        if not target then
            created_empty = vim.api.nvim_create_buf(true, false)
            target = created_empty
        end
        for _, win in ipairs(wins) do
            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_win_set_buf(win, target)
            end
        end
    end

    pcall(vim.cmd, ('confirm %dbdelete'):format(bufnr))

    -- 用户取消或保存失败时恢复原窗口显示，不残留临时空缓冲区。
    if vim.api.nvim_buf_is_valid(bufnr) and vim.bo[bufnr].buflisted then
        for _, win in ipairs(wins) do
            if vim.api.nvim_win_is_valid(win) then
                vim.api.nvim_win_set_buf(win, bufnr)
            end
        end
        if created_empty and vim.api.nvim_buf_is_valid(created_empty) then
            pcall(vim.api.nvim_buf_delete, created_empty, { force = true })
        end
    end

    vim.cmd.redrawtabline()
end

local function on_tab_click(_, _, button, _, buffer)
    if button == 'l' then
        buffer:focus()
    elseif button == 'm' then
        close_buffer(buffer)
    end
end

require('cokeline').setup({
    show_if_buffers_are_at_least = 1,

    buffers = {
        filter_valid = is_valid_buffer,
        focus_on_delete = 'next',
        new_buffers_position = 'last',
        delete_on_right_click = false,
    },

    rendering = {
        max_buffer_width = 34,
    },

    default_hl = {
        fg = function(buffer)
            if buffer.is_focused then
                return theme.active_fg
            end
            if buffer.buf_hovered or buffer.is_modified then
                return theme.inactive_hover_fg
            end
            return theme.inactive_fg
        end,
        bg = pill_bg,
    },

    fill_hl = 'TabLineFill',

    sidebar = {
        filetype = { 'NvimTree' },
        components = {
            {
                text = '   ',
                fg = function()
                    return theme.sidebar_icon
                end,
                bg = function()
                    return theme.bar_bg
                end,
            },
            {
                text = function()
                    local cwd = vim.fn.fnamemodify(vim.fn.getcwd(), ':t')
                    return (cwd ~= '' and cwd or '文件树') .. ' '
                end,
                fg = function()
                    return theme.sidebar_fg
                end,
                bg = function()
                    return theme.bar_bg
                end,
                bold = true,
            },
        },
    },

    components = {
        -- 标签间留白；点击空白不切换标签。
        {
            text = ' ',
            fg = function()
                return theme.bar_bg
            end,
            bg = function()
                return theme.bar_bg
            end,
            on_click = function() end,
            truncation = { priority = 1 },
        },
        -- 左圆弧胶囊帽
        {
            text = LEFT_CAP,
            fg = pill_bg,
            bg = function()
                return theme.bar_bg
            end,
            on_click = on_tab_click,
            truncation = { priority = 1 },
        },
        -- 文件图标：当前蓝色胶囊使用高对比前景色，非当前保留语义色。
        {
            text = function(buffer)
                return buffer.devicon.icon
            end,
            fg = function(buffer)
                if buffer.is_focused then
                    return theme.active_fg
                end
                local color = buffer.devicon.color
                return (color and color ~= '') and color or theme.inactive_fg
            end,
            bg = pill_bg,
            on_click = on_tab_click,
            truncation = { priority = 2 },
        },
        -- 重名文件的最短路径前缀
        {
            text = function(buffer)
                return buffer.unique_prefix
            end,
            fg = function(buffer)
                return buffer.is_focused and theme.active_muted or theme.prefix_fg
            end,
            bg = pill_bg,
            italic = true,
            on_click = on_tab_click,
            truncation = { priority = 6, direction = 'left' },
        },
        -- 文件名（超长时优先截断此处，完整保留圆弧与图标）
        {
            text = function(buffer)
                return buffer.filename
            end,
            bold = function(buffer)
                return buffer.is_focused
            end,
            bg = pill_bg,
            on_click = on_tab_click,
            truncation = { priority = 5, direction = 'right' },
        },
        -- 文件名与状态/关闭按钮间距
        {
            text = ' ',
            bg = pill_bg,
            on_click = on_tab_click,
            truncation = { priority = 2 },
        },
        -- 未保存圆点 / 关闭按钮；悬停按钮时切换为可点击关闭图标。
        {
            text = function(buffer)
                if buffer.is_modified and not buffer.is_hovered then
                    return MODIFIED_ICON
                end
                return CLOSE_ICON
            end,
            fg = function(buffer)
                if buffer.is_focused then
                    if buffer.is_hovered then
                        return theme.active_fg
                    end
                    return buffer.is_modified and theme.active_modified or theme.active_muted
                end
                if buffer.is_hovered then
                    return theme.close_hover_fg
                end
                if buffer.is_modified then
                    return theme.modified_fg
                end
                return buffer.buf_hovered and theme.inactive_hover_fg or theme.close_fg
            end,
            bold = function(buffer)
                return buffer.is_hovered
            end,
            bg = pill_bg,
            on_click = function(_, _, button, _, buffer)
                if button == 'l' or button == 'm' then
                    close_buffer(buffer)
                end
            end,
            truncation = { priority = 2 },
        },
        -- 右圆弧胶囊帽
        {
            text = RIGHT_CAP,
            fg = pill_bg,
            bg = function()
                return theme.bar_bg
            end,
            on_click = on_tab_click,
            truncation = { priority = 1 },
        },
    },

    rhs = {
        {
            text = ' + ',
            fg = function(cx)
                return cx.is_hovered and theme.rhs_hover_fg or theme.rhs_fg
            end,
            bg = function()
                return theme.bar_bg
            end,
            bold = true,
            on_click = function(_, _, button)
                if button == 'l' then
                    require('plugins.starter').new_file()
                end
            end,
        },
        {
            text = ' 󰇘 ',
            fg = function(cx)
                return cx.is_hovered and theme.rhs_hover_fg or theme.rhs_fg
            end,
            bg = function()
                return theme.bar_bg
            end,
            on_click = function(_, _, button)
                if button == 'l' then
                    vim.cmd('FzfLua buffers')
                end
            end,
        },
        {
            text = ' ',
            fg = function()
                return theme.bar_bg
            end,
            bg = function()
                return theme.bar_bg
            end,
            on_click = function() end,
        },
    },
})

-- 仅在顶行非侧边栏编辑窗口增加 1 行原生 winbar 留白，拉开胶囊与正文首行间距且不影响下分屏。
local function sync_winbar()
    local show = vim.o.showtabline == 2
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_config(win).relative == '' then
            local ft = vim.bo[vim.api.nvim_win_get_buf(win)].filetype
            local is_top_editor = show
                and vim.api.nvim_win_get_position(win)[1] == 1
                and ft ~= 'NvimTree'
                and ft ~= 'alpha'
            local desired = is_top_editor and ' ' or ''
            if vim.wo[win].winbar ~= desired then
                vim.wo[win].winbar = desired
            end
        end
    end
end

vim.api.nvim_create_autocmd(
    { 'BufWinEnter', 'WinEnter', 'WinNew', 'WinResized', 'TabEnter', 'FileType', 'VimResized' },
    {
        group = vim.api.nvim_create_augroup('config.tabline.winbar', { clear = true }),
        callback = sync_winbar,
    }
)
vim.api.nvim_create_autocmd({ 'WinClosed', 'BufDelete' }, {
    group = vim.api.nvim_create_augroup('config.tabline.winbar_deferred', { clear = true }),
    callback = function()
        vim.schedule(sync_winbar)
    end,
})
vim.api.nvim_create_autocmd('OptionSet', {
    group = vim.api.nvim_create_augroup('config.tabline.winbar_opt', { clear = true }),
    pattern = 'showtabline',
    callback = function()
        vim.schedule(sync_winbar)
    end,
})
