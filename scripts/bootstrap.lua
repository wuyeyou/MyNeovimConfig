-- 手动执行：nvim --headless '+luafile ~/.config/nvim/scripts/bootstrap.lua' '+qa!'
-- 首次迁移或更新带原生库的插件后执行；普通启动不做这些安装工作。
local pairs = require('blink.pairs')
if not pairs.library_available() then
    pairs.download()
    assert(vim.wait(90000, pairs.library_available, 100), 'blink.pairs 原生库下载失败或超时')
end
assert(require('blink.pairs.rust'), 'blink.pairs 原生库无法加载')
assert(vim.wait(30000, function()
    return require('blink.cmp.fuzzy').implementation_type == 'rust'
end, 100), 'blink.cmp Rust 匹配器未就绪；请查看 :messages')
local treesitter = require('nvim-treesitter')
local languages = {
    'c', 'cpp', 'python', 'java', 'go', 'gomod', 'gowork', 'gosum', 'lua', 'vim', 'vimdoc', 'markdown', 'markdown_inline', 'query',
}
assert(treesitter.install(languages, { summary = true }):wait(180000), 'Tree-sitter 解析器安装失败')
assert(treesitter.update(languages, { summary = true }):wait(180000), 'Tree-sitter 解析器更新失败')
print('Neovim 本地组件已就绪；重新打开编辑器即可。')
