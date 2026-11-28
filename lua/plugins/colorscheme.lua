-- 跟随 background 选亮暗变体，不在这里覆盖前端检测到的 background。
require('catppuccin').setup({
    flavour = 'auto',
    background = { light = 'latte', dark = 'mocha' },
    transparent_background = false,
    term_colors = true,
    auto_integrations = true,
    integrations = {
        alpha = true,
        dropbar = {
            enabled = true,
            color_mode = false,
        },
        fzf = true,
        nvimtree = true,
        blink_cmp = { style = 'bordered' },
        blink_pairs = true,
        indent_blankline = { enabled = true, colored_indent_levels = false },
        nvim_surround = true,
        treesitter_context = true,
    },
    custom_highlights = function(colors)
        return {
            -- 浮窗、菜单和边框与编辑区同底色，避免边框字符格显出异色外圈。
            NormalFloat = { fg = colors.text, bg = colors.base },
            Pmenu = { fg = colors.overlay2, bg = colors.base },
            FloatBorder = { fg = colors.surface2, bg = colors.base },
            FloatTitle = { fg = colors.blue, bg = colors.base, bold = true },
            BlinkCmpMenuBorder = { link = 'FloatBorder' },
            BlinkCmpMenuSelection = { bg = colors.green, fg = colors.base, bold = true },
            FzfLuaFzfPointer = { fg = colors.blue },
            AlphaFooter = { fg = colors.overlay0 },
            -- 标签栏与面包屑栏与编辑区同底色，保持轻盈克制的视觉层级。
            TabLineFill = { bg = colors.base },
            WinBar = { fg = colors.subtext0, bg = colors.base },
            WinBarNC = { fg = colors.overlay0, bg = colors.base },
            DropBarKindDir = { fg = colors.overlay2 },
            DropBarKindFolder = { fg = colors.overlay2 },
            DropBarKindFile = { fg = colors.subtext1 },
            DropBarIconKindFolder = { fg = colors.overlay1 },
            DropBarIconUISeparator = { fg = colors.surface2 },
            DropBarIconUIIndicator = { fg = colors.overlay1 },
            DropBarHover = { fg = colors.text, bg = colors.surface0 },
            DropBarCurrentContext = { fg = colors.text, bg = colors.surface0, bold = true },
            DropBarMenuHoverEntry = { bg = colors.surface0 },
            DropBarMenuHoverIcon = { fg = colors.blue },
            DropBarMenuHoverSymbol = { fg = colors.text, bold = true },
            DropBarMenuCurrentContext = { fg = colors.blue, bold = true },
            LspReferenceText = { bg = colors.surface1 },
            LspReferenceRead = { bg = colors.surface1 },
            LspReferenceWrite = { bg = colors.surface1, underline = true },
        }
    end,
})

-- 用官方插件的独立名称，避免与 Neovim 内置同名配色混淆。
vim.cmd.colorscheme('catppuccin-nvim')
