-- 使用 0.12 自带的插件管理器，无需引入另一套管理框架。
-- neov-ime 在 Neovide UIEnter 时启用；终端不安装变量监听器。
vim.g.neovime_manual_setup = true
-- Tree-sitter 更新后必须同步更新解析器；首次安装在安装步骤中完成。
vim.api.nvim_create_autocmd('PackChanged', {
    group = vim.api.nvim_create_augroup('config.pack', { clear = true }),
    callback = function(ev)
        if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind == 'update' then
            vim.schedule(function()
                vim.cmd('TSUpdate')
            end)
        end
    end,
})

vim.pack.add({
    { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' },
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    -- 限定稳定的 1.x；main 是仍在开发的 v2，不混用其配置。
    { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('1') },
    { src = 'https://github.com/saghen/blink.lib' },
    -- 原生库按发布标签下载；不要跟随没有预编译产物的 main。
    { src = 'https://github.com/saghen/blink.pairs', version = vim.version.range('0.7') },
    { src = 'https://github.com/lukas-reineke/indent-blankline.nvim', version = vim.version.range('3') },
    { src = 'https://github.com/kylechui/nvim-surround', version = vim.version.range('4') },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/goolord/alpha-nvim' },
    { src = 'https://github.com/ibhagwan/fzf-lua' },
    { src = 'https://github.com/nvim-lualine/lualine.nvim' },
    { src = 'https://github.com/willothy/nvim-cokeline' },
    { src = 'https://github.com/Bekaboo/dropbar.nvim' },
    { src = 'https://github.com/nvim-tree/nvim-tree.lua', version = vim.version.range('1') },
    -- 0.12 使用重写后的 main，不能使用旧的 configs.setup / ensure_installed。
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main' },
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter-context' },
    { src = 'https://github.com/sevenc-nanashi/neov-ime.nvim' },
    { src = 'https://github.com/LongYinStudio/suda.nvim' },
    { src = 'https://github.com/CRAG666/code_runner.nvim' },
}, { confirm = false })

-- 先让插件进入 runtimepath，再依次加载各自配置。
require('plugins.colorscheme')
require('plugins.icons')
require('plugins.completion')
require('plugins.pairs')
require('plugins.indent')
require('plugins.surround')
require('plugins.picker')
require('plugins.treesitter')
require('plugins.context')
require('plugins.lsp')
require('config.references')
require('plugins.suda')
require('plugins.explorer')
require('plugins.statusline')
require('plugins.tabline')
require('plugins.breadcrumbs')
require('plugins.starter')
require('plugins.runner')
