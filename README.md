# win11_restore_snipping_tool

Win11 把原来那个“截图工具”换成了截图和草图，用惯了老版 SnippingTool 的话再装回去要自己找文件、放目录、建快捷方式，有点烦。这里是从 Win10 1803 里提出来的截图工具和一份恢复脚本，管理员运行一下就能装回 Win11。

## 文件

- `SnippingTool x64/`：64 位版，里面是 `System32\SnippingTool.exe`、中文的 `zh-CN\SnippingTool.exe.mui` 和恢复脚本
- `SnippingTool x86/`：32 位版，结构和上面一样
- `readme.txt`：原来就带着的说明，没改

## 怎么用

1. 右键“以管理员身份运行” `SnippingTool x64\Windows_11_一键恢复截图工具.cmd`（32 位系统用 x86 那个）
2. 按提示输入 `1` 回车
3. 脚本会把 exe 和 mui 复制到 `%WinDir%\System32` 和 `%WinDir%\System32\zh-CN`，然后在开始菜单里建一个“截图工具”的快捷方式

## 说明

- 恢复脚本和 readme 是落尘之木写的，readme 里留了他的网址；exe 和 mui 是 Win10 1803 的原文件
- 复制的时候会覆盖系统里的同名文件。装完可以试试 Win+Shift+S，或者开始菜单里有没有出现“截图工具”
