-- 使用原生 LSP 的语义引用，不把其它作用域中的同名变量一起点亮。
local group = vim.api.nvim_create_augroup('config.references', { clear = true })
local pending = {}
local method = 'textDocument/documentHighlight'

local function clear(buf)
    if pending[buf] then
        pending[buf]()
        pending[buf] = nil
    end
    if vim.api.nvim_buf_is_valid(buf) then
        vim.lsp.util.buf_clear_references(buf)
    end
end

vim.api.nvim_create_autocmd('CursorHold', {
    group = group,
    callback = function(ev)
        if vim.fn.mode() ~= 'n' or #vim.lsp.get_clients({ bufnr = ev.buf, method = method }) == 0 then
            return
        end
        clear(ev.buf)
        local win = vim.api.nvim_get_current_win()
        local cursor = vim.api.nvim_win_get_cursor(win)
        local tick = vim.api.nvim_buf_get_changedtick(ev.buf)
        local _, cancel = vim.lsp.buf_request(ev.buf, method, function(client)
            return vim.lsp.util.make_position_params(win, client.offset_encoding)
        end, function(err, result, ctx)
            -- 忽略移动光标、切换窗口或修改文本前发出的迟到结果。
            if err or not result or not vim.api.nvim_buf_is_valid(ev.buf)
                or vim.api.nvim_get_current_win() ~= win
                or vim.api.nvim_get_current_buf() ~= ev.buf
                or vim.api.nvim_buf_get_changedtick(ev.buf) ~= tick
                or not vim.deep_equal(vim.api.nvim_win_get_cursor(win), cursor)
                or vim.fn.mode() ~= 'n' then
                return
            end
            vim.lsp.handlers[method](err, result, ctx)
        end)
        pending[ev.buf] = cancel
    end,
})

vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI', 'InsertEnter', 'BufLeave', 'TextChanged', 'BufWipeout', 'LspDetach' }, {
    group = group,
    callback = function(ev)
        clear(ev.buf)
    end,
})
