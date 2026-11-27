require('ibl').setup({
    indent = { char = '│' },
    -- 同时保留默认排除项，避免在面板、文件树和终端中叠加代码引导线。
    exclude = {
        filetypes = {
            'alpha', 'NvimTree', 'fzf', 'help', 'checkhealth', 'lspinfo',
            'packer', 'man', 'gitcommit', 'TelescopePrompt', 'TelescopeResults', '',
        },
    },
})
