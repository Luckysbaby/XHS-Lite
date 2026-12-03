import SwiftUI

struct SettingsView: View {
    @AppStorage(CacheManager.limitKey) private var limitMB: Int = CacheManager.defaultLimitMB
    @AppStorage(CacheManager.clearOnExitKey) private var clearOnExit = false
    @State private var diskMB: Double = 0
    @State private var clearedMessage = ""

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("缓存")) {
                    Picker("缓存上限", selection: $limitMB) {
                        Text("100 MB").tag(100)
                        Text("300 MB").tag(300)
                        Text("500 MB").tag(500)
                        Text("1 GB").tag(1000)
                    }
                    .onChange(of: limitMB) { _ in
                        CacheManager.applySavedLimit()
                        refresh()
                    }
                    HStack {
                        Text("当前缓存")
                        Spacer()
                        Text(String(format: "%.1f MB", diskMB))
                            .foregroundColor(.secondary)
                    }
                    Button("立即清理缓存") {
                        CacheManager.clearCache {
                            refresh()
                            clearedMessage = "已清理，不会退出登录"
                        }
                    }
                    if !clearedMessage.isEmpty {
                        Text(clearedMessage).foregroundColor(.secondary).font(.footnote)
                    }
                    Toggle("退出时自动清理缓存", isOn: $clearOnExit)
                }

                Section(header: Text("说明")) {
                    Text("这是一个网页壳子：里面就是小红书网页版，登录、刷笔记、看视频都走网页。App 本身只有几 MB，不装官方 400 多 MB 的 App。")
                    Text("网页自己决定提前加载多少内容，这里只能限制缓存总大小、随时清理，不能像原生 App 那样调“提前下几条视频”。")
                    Text("清理缓存不会退出登录。想退出，在网页里退出登录即可。")
                }

                Section(header: Text("关于")) {
                    HStack {
                        Text("版本")
                        Spacer()
                        Text("1.0").foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("设置")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { refresh() }
        }
    }

    private func refresh() {
        diskMB = CacheManager.currentDiskUsageMB()
    }
}
