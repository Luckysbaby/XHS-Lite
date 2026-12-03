import SwiftUI

struct ContentView: View {
    @State private var canGoBack = false
    @State private var canGoForward = false
    @State private var isLoading = false
    @State private var showSettings = false
    @StateObject private var store = WebViewStore()

    var body: some View {
        NavigationView {
            ZStack(alignment: .bottom) {
                XHSWebView(
                    url: URL(string: "https://www.xiaohongshu.com/explore")!,
                    store: store,
                    canGoBack: $canGoBack,
                    canGoForward: $canGoForward,
                    isLoading: $isLoading
                )
                .ignoresSafeArea(edges: .bottom)

                // Tiny floating bar — the web page already has its own UI,
                // this is only for back / home / settings.
                HStack(spacing: 20) {
                    Button(action: { store.goBack() }) {
                        Image(systemName: "chevron.left")
                    }.disabled(!canGoBack)
                    Button(action: { store.goForward() }) {
                        Image(systemName: "chevron.right")
                    }.disabled(!canGoForward)
                    Button(action: { store.reload() }) {
                        Image(systemName: "arrow.clockwise")
                    }
                    Button(action: { store.goHome() }) {
                        Image(systemName: "house")
                    }
                    Button(action: { showSettings = true }) {
                        Image(systemName: "gearshape")
                    }
                }
                .font(.system(size: 17))
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(.ultraThinMaterial, in: Capsule())
                .padding(.bottom, 12)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showSettings) {
                SettingsView()
            }
        }
        .navigationViewStyle(.stack)
    }
}
