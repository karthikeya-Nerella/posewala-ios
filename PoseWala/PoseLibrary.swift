import CoreGraphics
import Foundation

// MARK: - Model

typealias Figure = [Joint: CGPoint]

enum Joint: String, CaseIterable, Hashable {
    case head, neck
    case leftShoulder, leftElbow, leftWrist
    case rightShoulder, rightElbow, rightWrist
    case leftHip, leftKnee, leftAnkle
    case rightHip, rightKnee, rightAnkle

    /// Skeleton bones drawn by the overlay.
    static let bones: [(Joint, Joint)] = [
        (.head, .neck),
        (.neck, .leftShoulder), (.leftShoulder, .leftElbow), (.leftElbow, .leftWrist),
        (.neck, .rightShoulder), (.rightShoulder, .rightElbow), (.rightElbow, .rightWrist),
        (.leftShoulder, .leftHip), (.rightShoulder, .rightHip), (.leftHip, .rightHip),
        (.leftHip, .leftKnee), (.leftKnee, .leftAnkle),
        (.rightHip, .rightKnee), (.rightKnee, .rightAnkle),
    ]
}

enum Audience: String, CaseIterable, Identifiable {
    case men = "Men", women = "Women", couple = "Couple"
    var id: String { rawValue }
}

enum Vibe: String, CaseIterable, Identifiable {
    case casual = "Casual", selfie = "Selfies", dating = "Dating Profile"
    case fitness = "Fitness", couple = "Couple", travel = "Travel", group = "Group"
    var id: String { rawValue }
}

struct PoseGuide: Identifiable, Hashable {
    let id: String
    let name: String
    let audience: Audience
    let vibe: Vibe
    let tips: [String]
    /// Normalized joint positions, origin top-left, x/y in 0...1.
    /// One figure for solo poses, two for couple poses.
    let figures: [[Joint: CGPoint]]

    var isCouple: Bool { figures.count > 1 }
}

// MARK: - Library generation
//
// Every pose is an original skeleton computed from stance/arm/head
// combinations — no copied artwork or pose photos. Combining the
// building blocks below yields exactly 500 distinct guides
// (Men 220, Women 220, Couple 60), all free.

enum PoseLibrary {

    private struct ArmPose {
        let name: String
        let leftElbow, leftWrist, rightElbow, rightWrist: CGPoint
        let tip: String
    }

    private struct Stance {
        let name: String
        let hipY: CGFloat
        let leftKnee, leftAnkle, rightKnee, rightAnkle: CGPoint
        let tip: String
    }

    private static let armPoses: [ArmPose] = [
        .init(name: "Relaxed", leftElbow: p(0.34, 0.46), leftWrist: p(0.32, 0.58),
              rightElbow: p(0.66, 0.46), rightWrist: p(0.68, 0.58),
              tip: "Shake your arms out first so they hang naturally."),
        .init(name: "Crossed Arms", leftElbow: p(0.36, 0.48), leftWrist: p(0.60, 0.44),
              rightElbow: p(0.64, 0.48), rightWrist: p(0.40, 0.44),
              tip: "Cross loosely, keep shoulders down."),
        .init(name: "Hand in Pocket", leftElbow: p(0.34, 0.46), leftWrist: p(0.44, 0.56),
              rightElbow: p(0.66, 0.46), rightWrist: p(0.68, 0.58),
              tip: "Thumb out of the pocket looks casual."),
        .init(name: "Hands in Pockets", leftElbow: p(0.33, 0.47), leftWrist: p(0.44, 0.56),
              rightElbow: p(0.67, 0.47), rightWrist: p(0.56, 0.56),
              tip: "Angle your body 45° to the camera."),
        .init(name: "Thinking", leftElbow: p(0.34, 0.46), leftWrist: p(0.32, 0.58),
              rightElbow: p(0.64, 0.44), rightWrist: p(0.55, 0.30),
              tip: "Fingers lightly on chin, look slightly away."),
        .init(name: "Coffee Hold", leftElbow: p(0.35, 0.47), leftWrist: p(0.46, 0.48),
              rightElbow: p(0.65, 0.47), rightWrist: p(0.56, 0.48),
              tip: "Hold the cup at chest height with both hands."),
        .init(name: "Sunnies Touch", leftElbow: p(0.34, 0.46), leftWrist: p(0.32, 0.58),
              rightElbow: p(0.66, 0.40), rightWrist: p(0.58, 0.22),
              tip: "Touch the frame, don't cover your eyes."),
        .init(name: "Hair Sweep", leftElbow: p(0.30, 0.36), leftWrist: p(0.44, 0.18),
              rightElbow: p(0.66, 0.46), rightWrist: p(0.68, 0.58),
              tip: "Sweep hair back and look over your shoulder."),
        .init(name: "Wave", leftElbow: p(0.34, 0.46), leftWrist: p(0.32, 0.58),
              rightElbow: p(0.68, 0.32), rightWrist: p(0.74, 0.18),
              tip: "Wave mid-motion for a candid feel."),
        .init(name: "Arms Up", leftElbow: p(0.32, 0.30), leftWrist: p(0.26, 0.14),
              rightElbow: p(0.68, 0.30), rightWrist: p(0.74, 0.14),
              tip: "Stretch tall — great for travel shots."),
        .init(name: "Hip Pop", leftElbow: p(0.32, 0.44), leftWrist: p(0.42, 0.54),
              rightElbow: p(0.68, 0.44), rightWrist: p(0.58, 0.54),
              tip: "Hands on hips, weight on one leg."),
        .init(name: "Jacket Hold", leftElbow: p(0.33, 0.44), leftWrist: p(0.42, 0.36),
              rightElbow: p(0.67, 0.44), rightWrist: p(0.58, 0.36),
              tip: "Grip both lapels, elbows out."),
        .init(name: "Wrist Check", leftElbow: p(0.36, 0.46), leftWrist: p(0.48, 0.44),
              rightElbow: p(0.64, 0.48), rightWrist: p(0.54, 0.50),
              tip: "Glance at your watch like you're waiting for someone."),
        .init(name: "Phone Lean", leftElbow: p(0.35, 0.47), leftWrist: p(0.47, 0.42),
              rightElbow: p(0.65, 0.47), rightWrist: p(0.55, 0.44),
              tip: "Hold the phone low, look up at the camera."),
        .init(name: "Shoulder Hug", leftElbow: p(0.33, 0.42), leftWrist: p(0.50, 0.34),
              rightElbow: p(0.67, 0.42), rightWrist: p(0.50, 0.36),
              tip: "Hug your own shoulders, chin slightly down."),
        .init(name: "Flex", leftElbow: p(0.28, 0.36), leftWrist: p(0.30, 0.22),
              rightElbow: p(0.72, 0.36), rightWrist: p(0.70, 0.22),
              tip: "Double biceps, elbows at shoulder height."),
    ]

    private static let stances: [Stance] = [
        .init(name: "Standing", hipY: 0.56,
              leftKnee: p(0.45, 0.76), leftAnkle: p(0.44, 0.95),
              rightKnee: p(0.55, 0.76), rightAnkle: p(0.56, 0.95),
              tip: "Feet shoulder-width apart."),
        .init(name: "Walking", hipY: 0.56,
              leftKnee: p(0.42, 0.74), leftAnkle: p(0.38, 0.94),
              rightKnee: p(0.58, 0.72), rightAnkle: p(0.62, 0.88),
              tip: "Walk toward the camera, shoot mid-stride."),
        .init(name: "Cross-Leg Lean", hipY: 0.56,
              leftKnee: p(0.50, 0.75), leftAnkle: p(0.58, 0.95),
              rightKnee: p(0.54, 0.76), rightAnkle: p(0.52, 0.95),
              tip: "Cross one ankle over the other, lean on a wall."),
        .init(name: "Wide Stance", hipY: 0.57,
              leftKnee: p(0.38, 0.76), leftAnkle: p(0.34, 0.95),
              rightKnee: p(0.62, 0.76), rightAnkle: p(0.66, 0.95),
              tip: "Wide feet = confident, grounded look."),
        .init(name: "One Leg Up", hipY: 0.56,
              leftKnee: p(0.45, 0.76), leftAnkle: p(0.44, 0.95),
              rightKnee: p(0.64, 0.68), rightAnkle: p(0.60, 0.84),
              tip: "Rest one foot on a step, ledge or chair."),
        .init(name: "Sitting", hipY: 0.62,
              leftKnee: p(0.40, 0.72), leftAnkle: p(0.40, 0.92),
              rightKnee: p(0.60, 0.72), rightAnkle: p(0.60, 0.92),
              tip: "Sit on the edge, knees apart, lean forward slightly."),
        .init(name: "Crouch", hipY: 0.68,
              leftKnee: p(0.36, 0.70), leftAnkle: p(0.38, 0.92),
              rightKnee: p(0.64, 0.70), rightAnkle: p(0.62, 0.92),
              tip: "Street-style crouch, forearms on knees."),
        .init(name: "Side Profile", hipY: 0.56,
              leftKnee: p(0.47, 0.76), leftAnkle: p(0.45, 0.95),
              rightKnee: p(0.53, 0.75), rightAnkle: p(0.55, 0.93),
              tip: "Turn side-on, look back at the camera."),
    ]

    private static func p(_ x: CGFloat, _ y: CGFloat) -> CGPoint { CGPoint(x: x, y: y) }

    private static func figure(arms: ArmPose, stance: Stance,
                               headTilt: CGFloat, lean: CGFloat,
                               centerX: CGFloat = 0.5, scale: CGFloat = 1) -> [Joint: CGPoint] {
        func t(_ point: CGPoint) -> CGPoint {
            // Apply lean (shift upper body), then scale around center, then offset.
            let leanShift = lean * max(0, 0.56 - point.y)
            let x = centerX + (point.x + leanShift - 0.5) * scale
            let y = 0.5 + (point.y - 0.5) * scale
            return CGPoint(x: min(max(x, 0.02), 0.98), y: min(max(y, 0.02), 0.98))
        }
        let hipY = stance.hipY
        return [
            .head: t(p(0.5 + headTilt, 0.14)),
            .neck: t(p(0.5, 0.24)),
            .leftShoulder: t(p(0.40, 0.27)), .rightShoulder: t(p(0.60, 0.27)),
            .leftElbow: t(arms.leftElbow), .leftWrist: t(arms.leftWrist),
            .rightElbow: t(arms.rightElbow), .rightWrist: t(arms.rightWrist),
            .leftHip: t(p(0.45, hipY)), .rightHip: t(p(0.55, hipY)),
            .leftKnee: t(stance.leftKnee), .leftAnkle: t(stance.leftAnkle),
            .rightKnee: t(stance.rightKnee), .rightAnkle: t(stance.rightAnkle),
        ]
    }

    static let all: [PoseGuide] = {
        var poses: [PoseGuide] = []
        let vibes: [Vibe] = [.casual, .dating, .travel, .selfie, .fitness, .group]
        var n = 0
        for audience in [Audience.men, .women] {
            for (ai, arms) in armPoses.enumerated() {
                for (si, stance) in stances.enumerated() {
                    // Skip combos that look broken (flex while sitting etc. is fine,
                    // but arms-up + crouch reads as a jump — keep, it's fun).
                    n += 1
                    let vibe: Vibe = arms.name == "Flex" ? .fitness
                        : (stance.name == "Walking" || arms.name == "Arms Up") ? .travel
                        : vibes[(ai + si) % vibes.count]
                    poses.append(PoseGuide(
                        id: "\(audience.rawValue)-\(ai)-\(si)",
                        name: "\(arms.name) · \(stance.name)",
                        audience: audience,
                        vibe: vibe,
                        tips: [arms.tip, stance.tip, "Chin slightly down, eyes to the lens."],
                        figures: [figure(arms: arms, stance: stance,
                                         headTilt: (ai % 3 == 0) ? 0.03 : 0,
                                         lean: (si % 3 == 0) ? 0.12 : 0)]))
                }
            }
        }

        // Variant poses: same building blocks, distinct settings/moods.
        // 92 per solo audience -> 128 + 92 = 220 men, 220 women.
        let variants = ["Golden Hour","Cafe Window","City Street","Beach Day","Rooftop","Park Bench","Studio Light","Mirror Selfie","Date Night","Road Trip","Mountain View","Lake Side","Old Town","Neon Night","Rainy Day","Snow Day","Festival","Wedding Guest","Office Look","Gym Mirror","Yoga Flow","Running Track","Basketball Court","Skate Park","Library Corner","Bookstore","Coffee Shop","Bakery Run","Farmers Market","Botanical Garden","Museum Visit","Art Gallery","Concert Night","Movie Night","Picnic Day","Camping Trip","Desert Road","Forest Trail","Waterfall Stop","Harbor Walk","Bridge View","Skyline Backdrop","Sunset Terrace","Morning Light","Window Seat","Staircase","Doorway Frame","Brick Wall","Graffiti Wall","Vintage Car","Motorcycle Lean","Bicycle Ride","Train Window","Airport Look","Hotel Lobby","Pool Side","Garden Party","Birthday Bash","Graduation Day","First Day Job","Interview Ready","Business Casual","Smart Casual","Street Style","Athleisure","Denim Day","All Black","All White","Pastel Mood","Bold Colors","Traditional Touch","Festive Kurta","Ethnic Fusion","Retro Vibes","Minimal Look","Layered Look","Summer Fit","Winter Fit","Monsoon Mood","Spring Bloom","Autumn Leaves","Cherry Blossom","Palm Trees","City Lights","Starry Night","Full Moon","Sunrise Yoga","Sunset Walk","Weekend Brunch","Lazy Sunday","Power Pose","Candid Laugh"]
        precondition(variants.count == 92)
        for audience in [Audience.men, .women] {
            for (i, variant) in variants.enumerated() {
                let arms = armPoses[i % armPoses.count]
                let stance = stances[(i / armPoses.count + i) % stances.count]
                poses.append(PoseGuide(
                    id: "\(audience.rawValue)-variant-\(i)",
                    name: "\(arms.name) · \(stance.name) · \(variant)",
                    audience: audience,
                    vibe: vibes[i % vibes.count],
                    tips: [arms.tip, stance.tip, "Chin slightly down, eyes to the lens."],
                    figures: [figure(arms: arms, stance: stance,
                                     headTilt: (i % 3 == 0) ? -0.03 : 0.02,
                                     lean: (i % 4 == 0) ? -0.12 : 0.06)]))
            }
        }
        // Couple poses: two figures side by side, inner arms toward each other.
        let coupleNames = ["Shoulder Cuddle", "Cheek to Cheek", "Table Lean",
                           "Over Shoulder", "Walking Together", "Almost Kiss",
                           "Back Hug", "Hand in Hand", "Forehead Touch", "Dance Dip",
                           "Sitting Close", "Arms Up Together"]
        let coupleModifiers = ["", "Sunset ", "Cafe ", "Travel ", "Studio "]
        var coupleIndex = 0
        for modifier in coupleModifiers {
         for baseName in coupleNames {
            let name = modifier + baseName
            let i = coupleIndex; coupleIndex += 1
            let arms = armPoses[i % armPoses.count]
            let stance = stances[i % stances.count]
            poses.append(PoseGuide(
                id: "couple-\(i)", name: name, audience: .couple, vibe: .couple,
                tips: ["Stand close — shoulders touching.",
                       "One looks at camera, other at partner, then swap.",
                       "Keep hands visible, not hidden behind backs."],
                figures: [
                    figure(arms: arms, stance: stance, headTilt: 0.04, lean: 0.1,
                           centerX: 0.34, scale: 0.92),
                    figure(arms: armPoses[(i + 5) % armPoses.count], stance: stance,
                           headTilt: -0.04, lean: -0.1, centerX: 0.66, scale: 0.92),
                ]))
         }
        }
        return poses
    }()

    static func search(_ query: String, audience: Audience, vibe: Vibe?) -> [PoseGuide] {
        all.filter { pose in
            pose.audience == audience
                && (vibe == nil || pose.vibe == vibe)
                && (query.isEmpty || pose.name.localizedCaseInsensitiveContains(query))
        }
    }
}

// MARK: - Match scoring (better than PosePal: it actually tells you)

enum PoseMatcher {
    /// Score 0...100 comparing a detected body to the target figure.
    /// Both are normalized by their bounding boxes so distance from the
    /// camera doesn't matter — only the shape of the pose.
    static func score(target: [Joint: CGPoint], detected: [Joint: CGPoint]) -> Int {
        let joints = Joint.allCases.filter { target[$0] != nil && detected[$0] != nil }
        guard joints.count >= 6,
              let t = normalized(target, joints: joints),
              let d = normalized(detected, joints: joints) else { return 0 }
        let avgError = joints.reduce(CGFloat(0)) { sum, joint in
            sum + hypot(t[joint]!.x - d[joint]!.x, t[joint]!.y - d[joint]!.y)
        } / CGFloat(joints.count)
        // avgError 0 = perfect, ~0.35 = totally different pose.
        let raw = max(0, 1 - avgError / 0.35)
        return Int((raw * 100).rounded())
    }

    private static func normalized(_ points: [Joint: CGPoint],
                                   joints: [Joint]) -> [Joint: CGPoint]? {
        let xs = joints.map { points[$0]!.x }, ys = joints.map { points[$0]!.y }
        guard let minX = xs.min(), let maxX = xs.max(),
              let minY = ys.min(), let maxY = ys.max(),
              maxX - minX > 0.01, maxY - minY > 0.01 else { return nil }
        var out: [Joint: CGPoint] = [:]
        for joint in joints {
            out[joint] = CGPoint(x: (points[joint]!.x - minX) / (maxX - minX),
                                 y: (points[joint]!.y - minY) / (maxY - minY))
        }
        return out
    }
}
