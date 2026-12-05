vim.diagnostic.config({
    severity_sort = true,
    virtual_text = { spacing = 2, source = 'if_many' },
    float = { source = true },
})

-- nvim-lspconfig 只提供服务器的配置数据，启动由 Neovim 原生 API 完成。
vim.lsp.config('*', { capabilities = require('blink.cmp').get_lsp_capabilities() })
vim.lsp.config('pyright', {
    settings = {
        python = { analysis = { typeCheckingMode = 'basic' } },
    },
})

-- JDT LS 的索引目录必须按项目隔离；完整路径哈希可区分同名项目。
vim.lsp.config('jdtls', {
    cmd = function(dispatchers, config)
        local root = config.root_dir or vim.fn.getcwd()
        local workspace = vim.fn.stdpath('cache') .. '/jdtls/' .. vim.fn.sha256(root)
        return vim.lsp.rpc.start({ 'jdtls', '-data', workspace }, dispatchers, {
            cwd = config.cmd_cwd,
            env = config.cmd_env,
            detached = config.detached,
        })
    end,
})

local servers = {
    clangd = 'clangd',
    pyright = 'pyright-langserver',
    ruff = 'ruff', -- Python 的格式化和 lint；类型检查和补全交给 Pyright
    jdtls = 'jdtls',
    gopls = 'gopls',
}
for server, executable in pairs(servers) do
    if vim.fn.executable(executable) == 1 then
        vim.lsp.enable(server)
    end
end

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('config.lsp', { clear = true }),
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if client and client.name == 'ruff' then
            client.server_capabilities.hoverProvider = false
        end
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { buffer = ev.buf, desc = '跳转到定义' })
        -- K、grn、grr、gra、gri、grt、gO 使用 Neovim 默认的 LSP 快捷键。
    end,
})
