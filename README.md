# Neovim on NixOS

这份配置于 2026-11-13 从 U 盘回收站的非空备份恢复。
原来指定的 Documents/backForLinux/nvim 与 U 盘同名目录中的文件均为空。
恢复的原始副本保存在：
`/home/wuxuming/ChatGPT/NixOS维护/work/neovim-migration/recovered/nvim`

## 日常使用

- 终端运行 `nvim`，图形界面运行 `neovide`；两者共用本目录。
- Lua 配置直接编辑，重新打开编辑器生效。
- 插件继续由 Neovim 0.12 自带的 `vim.pack` 管理，版本记录在 `nvim-pack-lock.json`。
- Neovim、Neovide、语言服务器、搜索工具、C 编译器和字体由 `/etc/nixos/starter/desktop.nix` 管理。
- 应用系统配置：`sudo nixos-rebuild switch --flake /etc/nixos#bootstrap`。
- 这次迁移没有引入 Home Manager、lazy.nvim 或 Mason。

## 常用快捷键

Leader 是空格。以下键在普通模式下使用：

| 按键 | 功能 |
| --- | --- |
| 空格 w | 保存 |
| 空格 ff | 搜索文件 |
| 空格 fg | 搜索内容 |
| 空格 fb | 切换缓冲区 |
| 空格 e | 文件树 |
| 空格 h | 启动面板 |
| gd | 跳转定义 |
| K | 文档悬浮窗 |
| grn | 重命名 |
| 空格 cf | 使用语言服务器格式化 |

补全用 Ctrl-y 确认，Ctrl-n / Ctrl-p 选择。剪贴板使用 Wayland 的 wl-clipboard。

## 插件更新

先备份或提交整个配置目录和 `nvim-pack-lock.json`，再运行：

```vim
:lua vim.pack.update()
```

确认更新后，退出编辑器，在终端运行以下命令，安装对应版本的本地库与解析器：

```sh
nvim --headless '+luafile ~/.config/nvim/scripts/bootstrap.lua' '+qa!'
```

普通启动不自动更新插件；首次安装插件或更新这些本地组件时需要网络。
NixOS 系统回滚不会同时回滚本目录、插件或编译后的解析器。
重新部署时，请保留配置和锁文件，并执行上面的 bootstrap 命令。

## 开发环境

已配置 C/C++（clangd）、Python（Pyright + Ruff）、Java（JDT LS）。
语言服务器已经安装和验证；每个项目自身的库、构建工具和依赖仍由项目提供。
C/C++ 项目建议生成 `compile_commands.json`。需要特定版本的编译器、Python 环境、JDK
或其它依赖时，在相应的 `nix develop` / direnv 环境中启动编辑器。

Neovide 使用 `Maple Mono NF CN:h13`，保留原输入法与预编辑配置。
终端 Neovim 的字体由终端设置决定。
