-- fzf 负责匹配，Neovim 缓冲区负责代码预览；无需 bat 或额外排序扩展。
require('fzf-lua').setup({
    'border-fused',
    -- 100 表示不创建背景遮罩，与全局浮窗保持一致的干净外观。
    winopts = { backdrop = 100 },
    -- 尺寸和间距使用预设默认值；border-fused 自带融合圆角细边框。
    files = { file_icons = true, git_icons = false },
    grep = { file_icons = true, git_icons = false },
})
require('fzf-lua').register_ui_select()
