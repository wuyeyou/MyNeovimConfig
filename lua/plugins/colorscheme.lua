-- 跟随 background 选亮暗变体，不在这里覆盖前端检测到的 background。
require('catppuccin').setup({
    flavour = 'auto',
    background = { light = 'latte', dark = 'mocha' },
    transparent_background = false,
    term_colors = true,
    auto_integrations = true,
    integrations = {
        alpha = true,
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
            -- 标签栏与顶部留白 winbar 均与编辑区同底色，让胶囊自然悬浮于顶部。
            TabLineFill = { bg = colors.base },
            WinBar = { bg = colors.base },
            WinBarNC = { bg = colors.base },
            LspReferenceText = { bg = colors.surface1 },
            LspReferenceRead = { bg = colors.surface1 },
            LspReferenceWrite = { bg = colors.surface1, underline = true },
        }
    end,
})

-- 用官方插件的独立名称，避免与 Neovim 内置同名配色混淆。
vim.cmd.colorscheme('catppuccin-nvim')
