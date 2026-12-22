# 安装「紙上四時」

[返回主题首页](README.md) · [交给 AI 安装](README.md#a-交给-ai-安装) · [网页版指南](https://ontheroof.me/rime-themes/paper-seasons/install)

macOS 13 及以上，推荐官方鼠须管 1.1.2。只需选一个[主题包](README.md#获取主题)。如果想随时切换，选择双主题包。

## 1　备份配置

从鼠须管菜单打开「用户文件夹」。下文所有位置均相对于此目录。先将 `squirrel.custom.yaml`、当前方案的 `<方案 ID>.custom.yaml` 和原有的 `lua/paper_seasons.lua` 备份到目录外。原来没有的文件记为新增。

不知道方案 ID 时，查看 `user.yaml` 中的 `previously_selected_schema`，再与当前方案的 `.schema.yaml` 中 `schema/schema_id` 核对。常见的有 `rime_ice`（雾凇拼音）和 `luna_pinyin`（朙月拼音）。不确定时先不要改配置。不要编辑 `build/` 内的生成文件。

## 2　装字体，放脚本

在字体册中安装 `fonts/` 下的装饰字体。花信使用 `RimeMotifHanami-Regular.ttf`，雪见使用 `RimeMotifAsahi-Regular.ttf`。双主题包两款都装，避免保留同名旧版本。

将 `lua/paper_seasons.lua` 放到用户文件夹的 `lua/` 下，没有该目录就新建。两款共用一份脚本。正文可选用[思源宋体 SC](https://github.com/adobe-fonts/source-han-serif/releases)，未安装时使用系统回退字体。

## 3　设置配色

解压下载的 ZIP，打开包内的 `theme/squirrel.custom.yaml`。

- **第一次配置**　用户文件夹内尚无同名文件时，把这份文件复制到用户文件夹根目录。
- **已有配置**　只合并 `patch:` 下的条目。加入本包的 `preset_color_schemes/…` 主题块，并更新原来的 `style/color_scheme` 和 `style/color_scheme_dark`。如果已有嵌套的 `style:` 或 `preset_color_schemes:`，直接在相应层级更新，不要给同一路径写两份值。保留其他配色和选项。

合并主题配置时，原样保留主题块中的十六进制颜色值及其前导零，禁止转换为十进制。尽量保留用户已有配置的格式和注释。

**只选下面一组**，更新已有 `patch:` 下的两行。花信单包和双主题包默认用花信。雪见单包请直接用雪见。

**花信**

```yaml
  "style/color_scheme": paper_sakura
  "style/color_scheme_dark": paper_sakura
```

**雪见**

```yaml
  "style/color_scheme": paper_fuji
  "style/color_scheme_dark": paper_fuji
```

系统深色外观下也保持白底。普通主题和装饰主题分别用于两种外观时，两边都会关闭图案。

## 4　启用选词图案

以雾凇为例，目标是用户文件夹根目录里的 `rime_ice.custom.yaml`。其他方案替换文件名中的方案 ID。

- **没有这个文件**　复制 [theme/schema.custom.yaml.example](theme/schema.custom.yaml.example) 到用户文件夹根目录，按方案 ID 重命名并去掉 `.example`。
- **已有文件**　将下方条目合并进现有 `patch:`，文件中只保留一个 `patch:`。如果已有 `engine/filters/+`，只在该列表中追加一次 `lua_filter@*paper_seasons`。不要覆盖原有过滤器列表。

```yaml
  "engine/filters/+": ["lua_filter@*paper_seasons"]
```

示例文件中的 `menu/alternative_select_labels` 是可选的下标编号，会影响同一输入方案的所有主题。想保留原编号，可省略这一项。

全局配色会影响未自行指定配色的方案。使用多个输入方案时，每个需要图案的方案都要分别启用一次过滤器。

## 5　重新部署并检查

从鼠须管菜单选择「重新部署」。输入 `hua` 或 `shan`，移动选中位置，确认图案跟着词尾移动，按空格后只留下正文。任意切换配色或更新配置后都要重新部署。

## 切换主题与升级

双主题包只需按第 3 步同时修改两项配色，再重新部署。若从单包增加另一款，请先安装新字体并合并对应主题块，无需重复添加过滤器。

**从旧版升级**　移除旧装饰过滤器 `lua_filter@*hanami` 或 `lua_filter@*asahi`，保留其他过滤器。若旧过滤器使用按位置插入的写法，可直接在原位置换成共用过滤器，不再追加。先备份并移除方案内旧主题的两项配色选择，让它继承全局设置。方案级选择会优先于全局选择。

## 常见问题

| 现象 | 优先检查 |
| --- | --- |
| 颜色没变 | 当前方案是否另设了配色，是否改对了用户目录 |
| 只有配色，没有图案 | 方案过滤器、Lua 路径、主题块的 `paper_seasons: v1`，以及两项配色是否匹配 |
| 图案显示为方框 | 对应装饰字体是否启用、是否有重名旧版本 |
| 读音或辅助码消失 | 图案借用注释区，未选中词的注释会隐藏。依赖注释时建议切回原主题 |
| 部署报错 | 检查 YAML 空格缩进、重复键及方案 ID，仍有问题就恢复备份 |

仍有问题可在 [GitHub Issues](https://github.com/on-the-roof/squirrel-paper-seasons/issues) 反馈。请勿上传个人词库或完整配置。

## 切回或卸载

只切回普通主题时，恢复全局深浅两项原配色并重新部署。若使用了下标编号，另行恢复原编号配置。

完整卸载时，恢复备份或仅撤销本次新增的配色、编号和过滤器，保留安装后的其他个人修改。原先没有的文件只在确认不含其他配置时删除。重新部署并确认正常后，再移除没有其他方案使用的脚本和装饰字体。无需删除用户词库或清空配置目录。
