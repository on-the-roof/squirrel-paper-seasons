![纸上四时 · 花信。樱枝下，选中的候选词旁落着一朵樱花。](assets/sakura-cover.png)

**纸上四时 · Paper Seasons** 是一组为 macOS [鼠须管](https://github.com/rime/squirrel) 设计的横排主题。移动选词时，樱花或雪山会跟着选中的词走。按下空格，写进正文的只有文字。

[下载主题](https://github.com/on-the-roof/squirrel-paper-seasons/releases) · [安装与恢复](INSTALL.md) · [字体与授权](FONT-NOTICES.md)

![纸上四时 · 雪见。富士山映在湖面，选中的候选词下有一座小雪山。](assets/fuji-cover.png)

<details>
<summary>展开看候选栏细节 · 单字与词组</summary>

**花信**　樱花

<img src="assets/sakura-single.png" width="405" alt="花信单字间距">

<img src="assets/sakura.png" width="495" alt="花信选中第三个词「樱花」">

**雪见**　富士山

<img src="assets/fuji-single.png" width="430" alt="雪见单字间距">

<img src="assets/fuji.png" width="520" alt="雪见词组与雪山图案">

以上为排版示意。实际候选词由输入方案和词库决定，字体也会影响字宽和间距。

</details>

## 下载与安装

在 [Releases](https://github.com/on-the-roof/squirrel-paper-seasons/releases) 的 Assets 中选一个 ZIP。想在两款之间切换，下载双主题合集即可。

| 主题 | 1.0.0 下载文件 | 配色 ID |
| --- | --- | --- |
| 花信 · Sakura | `paper-seasons-sakura-1.0.0.zip` | `paper_sakura` |
| 雪见 · Mt. Fuji | `paper-seasons-fuji-1.0.0.zip` | `paper_fuji` |
| 双主题合集 | `paper-seasons-duo-1.0.0.zip` | 默认花信 |

从鼠须管菜单打开「用户文件夹」，先把准备修改的文件备份到目录外。**已有配置请合并，保留原来的输入方案、快捷键和过滤器。**

1. 双击安装包内 `fonts/` 下的装饰字体。将 `lua/paper_seasons.lua` 放进用户文件夹的 `lua/` 目录。
2. 将 `theme/squirrel.custom.yaml` 中的配色合并到用户文件夹的 `squirrel.custom.yaml`。没有同名文件时可以直接复制。
3. 参照 [方案示例](theme/schema.custom.yaml.example)，在当前输入方案的 `<方案 ID>.custom.yaml` 中追加一次 `lua_filter@*paper_seasons`。
4. 在鼠须管菜单中选择「重新部署」，输入 `yinghua` 或 `fushi`，移动选词查看图案。

首次配置或已有自定义方案时，请看[完整安装说明](INSTALL.md)，里面也有卸载步骤和可交给本机 AI 助手的安装提示词。

## 切换主题

合集共用一份 Lua 脚本。切到雪见时，修改 `squirrel.custom.yaml` 中已有的两行，然后重新部署。

```yaml
  "style/color_scheme": paper_fuji
  "style/color_scheme_dark": paper_fuji
```

切回花信时，将两处都改为 `paper_sakura`。两款在系统深色外观下也保持白底。若一项用普通配色、另一项用纸上四时，两边都会关闭图案。

## 兼容性

在 Apple Silicon Mac 上使用[官方鼠须管 1.1.2](https://github.com/rime/squirrel/releases/tag/1.1.2) 验证，无需修改鼠须管程序或另装 Lua 插件。主题依赖包内的装饰字体和 Lua 脚本。

| 测试环境 | 验证结果 |
| --- | --- |
| 真机 · 万象拼音（定制方案） | 安装双主题合集，花信与雪见均可切换，已确认候选栏显示效果。 |
| 隔离环境 · 原版朙月拼音、雾凇拼音、万象拼音（定制方案） | 三个包均通过部署、候选图案及上屏检查。朙月拼音使用干净配置。 |

其他鼠须管版本、Intel Mac 和原版万象拼音尚未验证。本项目面向 macOS 鼠须管。

**依赖读音或辅助码选词的用户请留意**，图案会占用候选注释区，未选中词的注释会隐藏。示例中的下标编号可选，启用后会影响同一输入方案下的其他主题。

## 字体与许可

正文推荐使用思源宋体，未安装时会回退到系统字体。下载包只附带自制的图案字体。

原创代码、配置、图案与自制装饰字体采用 [MIT 许可](LICENSE)。外部字体保留各自的授权，详见[字体声明](FONT-NOTICES.md)。
