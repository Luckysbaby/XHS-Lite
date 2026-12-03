import Foundation
import WebKit

/// Cache control for the web wrapper.
///
/// Honest limit: a WKWebView does not expose a DouDuo-style
/// "prefetch N videos" switch, because the web page decides what to
/// prefetch. What we *can* control is the on-disk URLCache cap,
/// plus one-tap clearing. That is what keeps this app small on disk.
enum CacheManager {
    static let limitKey = "xhs_cache_limit_mb"
    static let clearOnExitKey = "xhs_clear_on_exit"
    static let defaultLimitMB = 300

    static var savedLimitMB: Int {
        let v = UserDefaults.standard.integer(forKey: limitKey)
        return v == 0 ? defaultLimitMB : v
    }

    static func applySavedLimit() {
        let mb = savedLimitMB
        let disk = mb * 1024 * 1024
        // 20 MB in memory, capped disk. Must be set before loading.
        URLCache.shared = URLCache(
            memoryCapacity: 20 * 1024 * 1024,
            diskCapacity: disk,
            diskPath: "xhs-lite-cache"
        )
    }

    static func currentDiskUsageMB() -> Double {
        Double(URLCache.shared.currentDiskUsage) / 1024.0 / 1024.0
    }

    /// Clear URLCache + all website data (cookies are kept separate:
    /// this removes cached files, not the login cookie store by default
    /// unless the caller also asks for cookies — we do NOT clear cookies here,
    /// so clearing cache does not log the user out).
    static func clearCache(completion: @escaping () -> Void = {}) {
        URLCache.shared.removeAllCachedResponses()
        let types: Set<String> = [
            WKWebsiteDataTypeDiskCache,
            WKWebsiteDataTypeMemoryCache,
            WKWebsiteDataTypeOfflineWebApplicationCache,
        ]
        WKWebsiteDataStore.default().removeData(
            ofTypes: types,
            modifiedSince: Date(timeIntervalSince1970: 0),
            completionHandler: completion
        )
    }
}
