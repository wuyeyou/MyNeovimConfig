-- 先安装下面的适配，随后由 plugin/suda.lua 用默认选项初始化一次。
local suda = require('suda')

-- 上游给受保护缓冲区绑定 Ctrl-s；保留本配置现有的函数签名快捷键。
local attach = suda.attach_write_hook
suda.attach_write_hook = function(buf, path)
    local previous = {}
    vim.api.nvim_buf_call(buf, function()
        for _, mode in ipairs({ 'i', 'x', 'n', 's' }) do
            previous[mode] = vim.fn.maparg('<C-s>', mode, false, true)
        end
    end)
    attach(buf, path)
    vim.api.nvim_buf_call(buf, function()
        for _, mode in ipairs({ 'i', 'x', 'n', 's' }) do
            pcall(vim.keymap.del, mode, '<C-s>', { buffer = buf })
            if previous[mode].buffer == 1 then
                vim.fn.mapset(mode, false, previous[mode])
            end
        end
    end)
    -- <cmd>write 不经过上游 CmdlineLeave 的 w! 重写；受保护文件单独接通保存键。
    vim.keymap.set('n', '<leader>w', '<cmd>write!<CR>', { buffer = buf, desc = '保存文件（自动提权）' })
end

-- read() 会触发 BufReadPost，而上游 auto_read 会在该事件再次调用 read()。
local reading = {}
local read = suda.read
suda.read = function(path, buf)
    buf = buf or vim.api.nvim_get_current_buf()
    if reading[buf] then
        return false
    end
    reading[buf] = true
    local ok, result = pcall(read, path, buf)
    reading[buf] = nil
    if not ok then
        error(result)
    end
    return result
end

-- 不可读文件可能无法触发 BufReadPost；补读文件，目录留给文件树。
vim.api.nvim_create_autocmd('BufEnter', {
    group = vim.api.nvim_create_augroup('config.suda.read', { clear = true }),
    callback = function(ev)
        if vim.bo[ev.buf].buftype ~= '' or vim.bo[ev.buf].modified or vim.b[ev.buf].sudo_elevated then
            return
        end
        local path = vim.api.nvim_buf_get_name(ev.buf)
        local stat = path ~= '' and vim.uv.fs_stat(path)
        if stat and stat.type ~= 'directory' and vim.fn.filereadable(path) == 0 then
            suda.read(path, ev.buf)
        end
    end,
})
