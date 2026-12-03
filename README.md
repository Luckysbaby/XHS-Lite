# 小红书轻量版 / XHSLite

一个极简的 WKWebView 壳子，里面就是小红书网页版。

不是原生客户端，没有反编译官方 App。App 本身只有几 MB，
不用装官方 400+ MB 的 App，适合小内存手机。

## 能做什么
- 打开 https://www.xiaohongshu.com/explore ，登录、刷笔记、看视频都走网页
- 底部小浮条：后退 / 前进 / 刷新 / 回首页 / 设置
- 设置里调缓存上限：100 / 300 / 500 MB / 1 GB，默认 300 MB
- 一键清理缓存（不退出登录）
- 可选：退出时自动清理缓存

## 不能做什么（先说实话）
- 网页自己决定提前加载多少内容，这里不能像 DouDuo 原生缓存那样调“提前下几条视频”
- 网页版有些功能比 App 少，比如部分发布、直播、私信体验可能不一样
- 需要联网、需要自己在网页里登录小红书账号

## 编译
GitHub Actions 会自动编：Actions -> Build unsigned IPA -> Artifacts 里下载
`XHSLite-unsigned.ipa`，用免费 Apple ID 自签安装。

本地编：装 XcodeGen 后 `xcodegen generate`，再用 Xcode 打开。
