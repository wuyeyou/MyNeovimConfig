-- 少量补充快捷键；leader 是空格。Ctrl-w 系列仍用原生分屏操作。
local map = vim.keymap.set

-- 折行后按显示行移动；带计数时保留源码行语义，操作符后的 j/k 仍用原生行为。
for key, motion in pairs({ j = 'gj', k = 'gk', ['<Down>'] = 'gj', ['<Up>'] = 'gk' }) do
    map({ 'n', 'x' }, key, function()
        return vim.wo.wrap and vim.v.count == 0 and motion or key
    end, { expr = true, silent = true, desc = '上下移动（折行按显示行）' })
end

-- Blink 的默认 fallback 会调用这些映射；补全菜单打开时仍优先选择候选。
for key, motion in pairs({ ['<Down>'] = 'gj', ['<Up>'] = 'gk' }) do
    map('i', key, function()
        return vim.wo.wrap and ('<C-o>' .. motion) or key
    end, { expr = true, silent = true, desc = '插入模式按显示行上下移动' })
end

map('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = '清除搜索高亮' })
map('n', '<Tab>', '<Plug>(cokeline-focus-next)', {
    desc = '切换到下一个文件标签',
})
map('n', '<S-Tab>', '<Plug>(cokeline-focus-prev)', {
    desc = '切换到上一个文件标签',
})
map('n', '<leader>w', '<cmd>write<CR>', { desc = '保存文件' })
map('n', '<F5>', function()
    vim.cmd.write()
    if not vim.bo.modified then
        vim.cmd.RunCode()
    end
end, { desc = '保存并运行代码' })
map({ 'n', 't' }, '<F6>', function()
    if vim.bo.buftype == 'terminal' and vim.bo.filetype == 'crunner' then
        vim.cmd.RunClose()
    end
end, { desc = '关闭运行终端' })
map('n', '<leader>ff', '<cmd>FzfLua files<CR>', { desc = '查找文件（当前目录）' })
map('n', '<leader>fg', '<cmd>FzfLua live_grep<CR>', { desc = '搜索内容（当前目录）' })
map('n', '<leader>fb', '<cmd>FzfLua buffers<CR>', { desc = '切换打开的文件' })
map('n', '<leader>fh', '<cmd>FzfLua helptags<CR>', { desc = '搜索帮助' })
map('n', '<leader>fo', '<cmd>FzfLua oldfiles<CR>', { desc = '最近打开的文件' })
map('n', '<leader>fl', '<cmd>FzfLua blines<CR>', { desc = '搜索当前文件内容' })
map('n', '<leader>u', '<cmd>FzfLua undotree<CR>', { desc = '撤销历史树' })
map('n', '<leader>e', '<cmd>NvimTreeToggle<CR>', { desc = '切换文件树' })
map('n', '<leader>E', '<cmd>NvimTreeFindFile<CR>', { desc = '在文件树中定位当前文件' })
map('n', '<leader>d', vim.diagnostic.open_float, { desc = '查看当前诊断' })
map('n', '<leader>q', vim.diagnostic.setloclist, { desc = '列出当前文件的诊断' })
map({ 'n', 'x' }, '<leader>y', '"+y', { desc = '复制到系统剪贴板' })
map({ 'n', 'x' }, '<leader>p', '"+p', { desc = '从系统剪贴板粘贴' })
map('n', '<leader>cf', function()
    local clients = vim.lsp.get_clients({ bufnr = 0, method = 'textDocument/formatting' })
    if #clients == 0 then
        vim.notify('当前文件没有支持格式化的语言服务器', vim.log.levels.WARN)
        return
    end
    vim.lsp.buf.format({
        async = false,
        timeout_ms = 3000,
        filter = function(client)
            return vim.bo.filetype ~= 'python' or client.name == 'ruff'
        end,
    })
end, { desc = '格式化当前文件' })
map('n', '<leader>h', function()
    if vim.bo.filetype ~= 'alpha' then
        require('alpha').start()
    end
end, { desc = '打开启动面板' })
