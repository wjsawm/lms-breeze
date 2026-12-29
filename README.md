# 清风 · Breeze

Lyrion Music Server（LMS）的中文网页皮肤。首页列出全部歌曲，点图片或歌词切换大写真，歌曲仍由选中的 LMS 播放器输出。已在 Ubuntu / SnakeoilOS 的 LMS 9.0.3 上验证。

**[下载清风皮肤 ZIP](https://github.com/wjsawm/lms-breeze/raw/refs/heads/main/Qingfeng.zip)**　·　[项目源码](https://github.com/wjsawm/lms-breeze)

## 装到运行 LMS 的机器上

1. 解压上面的 ZIP，把里面的 **Qingfeng 整个文件夹**复制到 LMS 的 `HTML` 目录，和 `Default`、`Classic`、`EN` 并排。Ubuntu 常见位置是 `/usr/share/squeezeboxserver/HTML/`。确认最终路径为 `HTML/Qingfeng/index.html`，不要多套一层目录。
2. 在同一局域网的手机、平板或电脑浏览器打开 `http://数播地址:9000/Qingfeng/`。替换成自己的主机地址和实际端口，保留末尾斜杠。可以直接收藏这个地址。
3. 想设成默认皮肤，可在 LMS 的 **设置 → 界面 → 网界面** 中选 `Qingfeng` 并保存。直接使用上面的地址即可试用，无需改默认值。想恢复原界面，打开 `/Default/` 或已安装的 `/material/`，再从设置改回原选项。

这是 LMS 网页皮肤，依赖同源的 `/jsonrpc.js` 和 LMS 自带的 Default 皮肤。不要双击本地 HTML、上传到 GitHub Pages 或从插件管理器导入。安装时不用改播放器，也不需要额外服务。不同系统的 LMS 目录可能不同，容器需将皮肤目录持久挂载。

### 从源码安装（Linux 可选）

已有上面的皮肤包就跳过本节。下载并解压 [项目源码 ZIP](https://github.com/wjsawm/lms-breeze/archive/refs/heads/main.zip)，在含有 `install.sh` 的项目根目录执行

```sh
sudo sh install.sh
```

目录不同可执行 `sudo sh install.sh /实际路径/HTML`。脚本只在该目录下安装或更新自己管理的 Qingfeng 皮肤，不会重启 LMS。源码中的 `qingfeng.html` 就是包内的 `index.html`，配合 `skinconfig.yml` 使用。

升级后若看到旧版，先确认收藏的是 `/Qingfeng/`，旧版独立页面的 `/html/qingfeng.html` 可能被长时间缓存。若服务器仍缓存旧模板，等缓存刷新或在方便中断播放时重启 LMS。卸载前请先切回默认皮肤，再移除所安装的 `HTML/Qingfeng` 文件夹。LMS 升级后如皮肤丢失可重新安装。

## 听歌

- 搜索歌名、歌手或专辑。点击歌曲会从该位置播放筛选后的列表。播放全部、随机播放或点歌都会替换当前队列，已保存的歌单不变。
- 点图片、歌名或歌词，在常规布局和大写真间切换。大写真下方保留少量歌词。布局保存在本机。播放键、进度条和信息按钮不会触发布局切换。
- 图片右上角的 ⓘ 可查看图词来源与许可、暂停轮播、切到下一张、重试搜索或清空图词缓存。联网时还可手动打开 Google 或百度搜图。
- 每 9 秒尝试换图，渐变约 1.55 秒。每位艺人最多收集 60 张候选，按链接、文件名及可用的文件哈希去重，一轮中尽量不重复。可用张数取决于图库与网络，同一张图的不同裁剪仍可能出现。无匹配时显示本地封面或唱片图。
- 自动清理标签里的站点后缀，标题缺失或与歌手重名时尝试从本地文件名还原。只影响界面与检索，不改音乐文件。优先使用内嵌同步歌词，再查询 [LRCLIB](https://lrclib.net/docs)、[AMLL TTML DB](https://github.com/amll-dev/amll-ttml-db) 和 [lyrics.ovh](https://github.com/NTag/lyrics.ovh)。没有同步版本时保留可用的纯文本。译名、同名曲、现场版等仍可能误配。

## 缓存与隐私

浏览器用 IndexedDB 保存已加载的写真和歌词（30 天）以及候选列表（7 天），总预算约 96 MiB。不同设备、浏览器和访问地址各自存储，浏览器也可能提前清理。清图词缓存只清理清风的本机缓存，当前画面、浏览器 HTTP 缓存和 LMS 自己的图片缓存独立。若图片只允许直接显示或存储不可用，会退回普通加载。重试图词可跳过已有检索结果。

默认启用联网图词。检索会向相关歌词服务发送清理后的歌名和歌手名，向 [TheAudioDB](https://www.theaudiodb.com/free_music_api)、维基百科和 [Wikimedia Commons](https://commons.wikimedia.org/) 查询艺人图片，必要时从 GitHub 读取 AMLL 索引和歌词文件。部分图像由 LMS 的图片代理加载。点顶部“联网图词”可关闭外部图词请求，本地封面及内嵌歌词仍可用。请只在可信局域网使用，勿将 LMS 直接暴露到公网。

仓库及安装包不含音乐、歌词库、艺人照片、用户账号或私人配置。第三方内容权利归各自权利人所有。公开部署或大量使用前，请确认相关平台的配额和许可条件。
