import SwiftUI

/// Maps each of the 500 library poses to a unique original clay-human
/// render (transparent PNGs in Assets.xcassets): Men 220, Women 220,
/// Couple 60. Deterministic FNV-1a hash of pose.id over the audience's
/// full asset list, so a pose always shows the same clay figure on its
/// library card and camera overlay.
enum ClayPose {
    static let menAssets: [String] =
        ["coffee-walk", "men-crossed-arms", "men-hands-pocket", "men-thinking",
         "men-wave", "men-lean", "men-sitting", "men-couch-selfie",
         "men-smiley-cap", "men-walking-sunnies", "men-coffee-lean",
         "men-lean-phone", "men-arms-up"]
        + (14...220).map { String(format: "men-%03d", $0) }          // 13 + 207 = 220

    static let womenAssets: [String] =
        ["women-hand-hair", "women-hip-pop", "women-twirl", "women-cafe-sit",
         "women-mirror-selfie", "women-walking-bag"]
        + (7...220).map { String(format: "women-%03d", $0) }          // 6 + 214 = 220

    static let coupleAssets: [String] =
        ["couple-hold-hands", "couple-hug", "couple-forehead",
         "couple-shoulder-cuddle", "couple-dance-spin", "couple-selfie"]
        + (7...60).map { String(format: "couple-%03d", $0) }          // 6 + 54 = 60

    static func imageName(for pose: PoseGuide) -> String {
        let assets: [String]
        switch pose.audience {
        case .men: assets = menAssets
        case .women: assets = womenAssets
        case .couple: assets = coupleAssets
        }
        // FNV-1a 64-bit, stable across launches (unlike Hasher).
        var hash: UInt64 = 0xcbf29ce484222325
        for byte in pose.id.utf8 {
            hash ^= UInt64(byte)
            hash = hash &* 0x100000001b3
        }
        return assets[Int(hash % UInt64(assets.count))]
    }

    static func image(for pose: PoseGuide) -> UIImage? {
        UIImage(named: imageName(for: pose))
    }
}
