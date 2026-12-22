![紙上四時 · 花信，选中的词旁落着一朵樱花](assets/sakura-cover.png)

**花信 · Sakura**　把春天留在字旁。

![紙上四時 · 雪见，富士山映在湖面](assets/fuji-cover.png)

**雪见 · Mt. Fuji**　把富士山藏进字里。

**紙上四時 · Paper Seasons** 是为 macOS [鼠须管（Squirrel）](https://github.com/rime/squirrel) 设计的水彩皮肤。移动选词，樱花或雪山跟着走。按下空格，留下的只有文字。

[在线试写](https://ontheroof.me/rime-themes/paper-seasons/#try) · [获取主题](#获取主题) · [安装与恢复](INSTALL.md)

<details>
<summary>展开看候选栏细节 · 单字与词组</summary>

**花信**　樱花 · 胭脂红 `#A14053` · 思源宋体 SC 18 pt

<img src="assets/sakura-single.png" width="405" alt="花信单字间距">

<img src="assets/sakura.png" width="495" alt="花信选中第三个词「樱花」">

**雪见**　富士山 · 靛青蓝 `#284867` · 思源宋体 SC 18 pt

<img src="assets/fuji-single.png" width="430" alt="雪见单字间距">

<img src="assets/fuji.png" width="520" alt="雪见词组与雪山图案">

以上为排版示意。实际候选词由输入方案和词库决定，字体也会影响字宽和间距。

</details>

## 获取主题

macOS 13 及以上，推荐[官方鼠须管 1.1.2](https://github.com/rime/squirrel/releases/tag/1.1.2)。两款都用白底横排，深色外观下也保持白底。

| 主题包 | 包含内容 | 下载 v1.0.0 |
| --- | --- | --- |
| 花信 | 樱花 · 胭脂红 | [下载 ZIP · 96 KiB](https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-sakura-1.0.0.zip) |
| 雪见 | 富士山 · 靛青蓝 | [下载 ZIP · 87 KiB](https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-fuji-1.0.0.zip) |
| 双主题包 | 花信与雪见，默认花信 | [下载 ZIP · 175 KiB](https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-duo-1.0.0.zip) |

[版本信息](https://github.com/on-the-roof/squirrel-paper-seasons/releases/tag/v1.0.0) · [SHA-256 校验清单](SHA256SUMS.txt)

## 安装方式

### A 交给 AI 安装

展开所选主题包，复制代码块中的指令，粘贴给能操作这台 Mac 的 AI 助手。助手可自行下载并校验主题包，备份后再合并配置。

<details>
<summary>花信 · 复制安装指令</summary>

```text
请在这台 Mac 上为鼠须管安装「纸上四时」花信 v1.0.0，只安装对应的装饰字体。

使用我提供的原始 ZIP，或从项目的 GitHub Release 下载
https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-sakura-1.0.0.zip
先核对 SHA-256，必须与下列值一致，校验失败就停止。
a035dc27ba92836138548edc7a4f65c74b4f0bb7557db572158dd9629c9d31bb

1. 确认 macOS 13 及以上、鼠须管支持 Lua、用户文件夹和当前方案 ID。解压到临时目录，阅读 INSTALL.md，检查 Lua 和配置。只执行本次安装，不上传个人文件，不读取词库内容。
2. 列出改动范围，先把将修改的文件备份到用户文件夹外，记录新增项。保留现有方案、个人词库、快捷键、编号和其他过滤器，不改 build/ 或鼠须管程序。
3. 安装包内装饰字体，放置 lua/paper_seasons.lua。只合并包内所需的主题块到 squirrel.custom.yaml，将 style/color_scheme 和 style/color_scheme_dark 都设为 paper_sakura。合并主题配置时，原样保留主题块中的十六进制颜色值及其前导零，禁止转换为十进制。尽量保留用户已有配置的格式和注释。只在当前方案启用一次 lua_filter@*paper_seasons，不重复创建 patch 或覆盖原有过滤器。
4. 重新部署，核对配色、选词图案和上屏结果，说明改了什么、备份位置及恢复方法。遇到权限不足、冲突或无法确定目标时先停止并说明。无法观察候选栏时明确列出待确认项。
```

</details>

<details>
<summary>雪见 · 复制安装指令</summary>

```text
请在这台 Mac 上为鼠须管安装「纸上四时」雪见 v1.0.0，只安装对应的装饰字体。

使用我提供的原始 ZIP，或从项目的 GitHub Release 下载
https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-fuji-1.0.0.zip
先核对 SHA-256，必须与下列值一致，校验失败就停止。
d50b5cd9dd92506a7a31beb8f0abbeb844524a80a34c033ccb9296af58f73e94

1. 确认 macOS 13 及以上、鼠须管支持 Lua、用户文件夹和当前方案 ID。解压到临时目录，阅读 INSTALL.md，检查 Lua 和配置。只执行本次安装，不上传个人文件，不读取词库内容。
2. 列出改动范围，先把将修改的文件备份到用户文件夹外，记录新增项。保留现有方案、个人词库、快捷键、编号和其他过滤器，不改 build/ 或鼠须管程序。
3. 安装包内装饰字体，放置 lua/paper_seasons.lua。只合并包内所需的主题块到 squirrel.custom.yaml，将 style/color_scheme 和 style/color_scheme_dark 都设为 paper_fuji。合并主题配置时，原样保留主题块中的十六进制颜色值及其前导零，禁止转换为十进制。尽量保留用户已有配置的格式和注释。只在当前方案启用一次 lua_filter@*paper_seasons，不重复创建 patch 或覆盖原有过滤器。
4. 重新部署，核对配色、选词图案和上屏结果，说明改了什么、备份位置及恢复方法。遇到权限不足、冲突或无法确定目标时先停止并说明。无法观察候选栏时明确列出待确认项。
```

</details>

<details>
<summary>双主题包 · 复制安装指令</summary>

```text
请在这台 Mac 上为鼠须管安装「纸上四时」双主题包 v1.0.0，同时安装两款装饰字体，默认启用花信。

使用我提供的原始 ZIP，或从项目的 GitHub Release 下载
https://github.com/on-the-roof/squirrel-paper-seasons/releases/download/v1.0.0/paper-seasons-duo-1.0.0.zip
先核对 SHA-256，必须与下列值一致，校验失败就停止。
8375d48275f036624ef1a509a174d04d5b82c2e264b539475f29c38dd98162c8

1. 确认 macOS 13 及以上、鼠须管支持 Lua、用户文件夹和当前方案 ID。解压到临时目录，阅读 INSTALL.md，检查 Lua 和配置。只执行本次安装，不上传个人文件，不读取词库内容。
2. 列出改动范围，先把将修改的文件备份到用户文件夹外，记录新增项。保留现有方案、个人词库、快捷键、编号和其他过滤器，不改 build/ 或鼠须管程序。
3. 安装包内装饰字体，放置 lua/paper_seasons.lua。只合并包内所需的主题块到 squirrel.custom.yaml，将 style/color_scheme 和 style/color_scheme_dark 都设为 paper_sakura。合并主题配置时，原样保留主题块中的十六进制颜色值及其前导零，禁止转换为十进制。尽量保留用户已有配置的格式和注释。只在当前方案启用一次 lua_filter@*paper_seasons，不重复创建 patch 或覆盖原有过滤器。
4. 重新部署，核对配色、选词图案和上屏结果，说明改了什么、备份位置及恢复方法。遇到权限不足、冲突或无法确定目标时先停止并说明。无法观察候选栏时明确列出待确认项。
```

</details>

### B 自己安装

选择一个 ZIP 解压，先备份，再安装装饰字体、放置共用脚本、合并配色并启用过滤器。已有配置请勿整份覆盖。

[五步安装指南](INSTALL.md) · [切换主题与升级](INSTALL.md#切换主题与升级) · [常见问题](INSTALL.md#常见问题) · [切回或卸载](INSTALL.md#切回或卸载)

**依赖读音或辅助码选词时请留意**，图案会占用注释区，未选中词的注释会隐藏。

<details>
<summary>兼容性说明与测试范围</summary>

无需修改鼠须管程序或另装 Lua 插件。主题包不含个人输入方案、词库或快捷短语。

- **真机验收**　在 Apple Silicon Mac 上使用官方鼠须管 1.1.2，搭配万象拼音（个人配置）安装双主题包，确认两款均能切换，候选栏显示正常。
- **隔离测试**　三个包均在雾凇拼音、朙月拼音（干净配置）和万象拼音（个人配置）中通过部署、图案和上屏检查。
- **尚未验证**　原版万象拼音、Intel Mac 及其他鼠须管版本。

</details>

## 许可与反馈

原创代码、配置、图案和自制装饰字体采用 [MIT 许可](LICENSE)。思源宋体可选，外部字体不随包分发。详见[字体声明](FONT-NOTICES.md)。

[反馈问题](https://github.com/on-the-roof/squirrel-paper-seasons/issues)时请注明 macOS 和鼠须管版本、输入方案、主题及复现步骤。请勿上传个人词库或完整配置，截图请只保留使用示例文字的候选栏。
