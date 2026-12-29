# 清风 · Breeze

为 Lyrion Music Server (LMS) 制作的单页中文遥控器。手机、平板或电脑打开同一地址，音乐由选中的 LMS 播放器输出。无需 Node、Docker、云端账号或独立端口。

## 用法

- 首页直接列出本地曲库，包含没有歌手标签的歌曲。输入歌名、歌手或专辑即可筛选，清空搜索恢复全库。
- 点击任意一行，从这首开始顺序播放当前列表。随机播放会随机选一首并开启队列随机模式。两种操作都会替换正在播放的队列，保留已保存歌单。
- 右侧面板（手机顶部）支持暂停、切歌、拖动进度、随机和列表循环。点“定位当前”快速找到正在播的歌。
- 播放音量沿用原播放器设置。切换到耳机前请检查耳放音量。刷新网页可重新加载已扫描的音乐库。

## 安装

适用于使用 Default 皮肤的 LMS 9.x。已在 Ubuntu / SnakeoilOS、LMS 9.0.3 上验证。将 qingfeng.html 复制到 LMS 的 HTML/Default/html/ 静态资源目录中。不同发行版路径可能不同。

```sh
sudo install -m 0644 qingfeng.html /usr/share/squeezeboxserver/HTML/Default/html/qingfeng.html
```

用局域网浏览器访问 http://YOUR-LMS:9000/html/qingfeng.html ，把 YOUR-LMS 替换成数播地址。原界面不变。升级 LMS 后可能需要重新复制。若服务器缓存旧文件，可使用新文件名并访问对应地址。卸载只需移除自己安装的 qingfeng.html。

## 网络和隐私

只在可信局域网内使用，勿将 LMS 端口直接暴露在公网。网页通过同源 /jsonrpc.js 控制 LMS，直接打开本地 HTML 或 GitHub Pages 不能控制数播。

默认启用联网图词。浏览器将当前歌曲名和歌手名发送给 [LRCLIB](https://lrclib.net/docs)，通过 [Wikipedia PageImages](https://www.mediawiki.org/wiki/API:Pageimages) 查询歌手名和自由许可图片。点击图片来源链接查看作者和许可。没有匹配时回退到本地封面或唱片图。可能出现版本、同名艺人误匹配或网络不可用。点击“联网图词”可关闭后续请求，偏好仅保存在本机浏览器中。

仓库不包含音乐、歌词、艺人照片、个人配置或凭据。第三方内容的权利归各自权利人所有。

[项目主页](https://github.com/wjsawm/lms-breeze) · [LMS 播放队列接口](https://lyrion.org/reference/cli/playlist/)

