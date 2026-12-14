# 本地构建

排版只需 Typst，本项目实测版本 0.15.1。macOS/Linux 用 POSIX sh，Windows 的 `build.cmd` 调用系统 PowerShell。脚本不下载二进制。先检查 `OPENBOOK_TYPST`，再查 PATH。找不到时可从 Typst 官方发行页选对应系统和 CPU 的压缩包，核对摘要后解压。未安装时可以先准备稿件，标注尚未渲染。

## 字体和版本

用 `typst --version` 和 `typst fonts` 检查版本和真实字体族名。可用 `TYPST_FONT_PATHS` 添加本地字体目录。默认使用 Songti SC、Heiti SC、Times New Roman。缺字体时按系统已有字体覆盖，下面的示例要求两种 Noto 字体已安装。

```sh
export OPENBOOK_CJK='Noto Serif CJK SC'
export OPENBOOK_HEI='Noto Sans CJK SC'
export OPENBOOK_LATIN='Libertinus Serif'
```

PowerShell 环境变量写作 `$env:OPENBOOK_CJK = 'Noto Serif CJK SC'`。Typst 不在 PATH 时设 `OPENBOOK_TYPST` 为可执行文件的完整路径。切换字体后重新看折行、缺字和图例。字体名通过预检不代表包含所有字形。

## 命令

在 skill 根目录执行。初始化使用新目录，父目录需已存在。Windows 用 `scripts\build.cmd` 替换 `sh scripts/build.sh`。

```sh
sh scripts/build.sh --init notes
sh scripts/build.sh --init demo example
sh scripts/build.sh notes color
sh scripts/build.sh demo mono
OPENBOOK_PNG=0 sh scripts/build.sh demo color
```

最后一条跳过逐页 PNG，保留 PDF 和检查记录。助手按选定版本显式传 `color` 或 `mono`。同时输出两版可传 `color mono`，直接使用脚本时省略主题参数也会生成两版。成功后查看 `output/<theme>/sheet.pdf`、`metrics.json`、`layout.json` 和可选的 `page-N.png`。当次请求全部通过后才换入新版本。独立项目也可以在项目内直接 `typst compile main.typ sheet.pdf` 预览，此命令不执行脚本检查。

仓库内 `assets/example` 使用转发文件，可直接运行 `sh scripts/build.sh assets/example`。复制示例到别处请用 `--init demo example`，避免直接复制转发文件。旧项目迁移时比较本地修改，再同步 `assets/sheet.typ`。公式宽度检查依赖新版模板。脚本用 `--pdf-standard a-2u` 生成 PDF，遇到缺字或不符合此标准的资源会停止并保留旧成品。请根据编译提示补齐字形或调整资源后重新构建。若系统异常中断后仍有 `.openbook-lock`，先检查是否仍在构建，并核对其中 `old-*` 的备份，避免误删。
