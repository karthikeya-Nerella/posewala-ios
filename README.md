# 🧍 PoseWala — Free Pose Guide Camera for iOS

**500 clay poses. Live camera overlay. Match score. Auto-capture. Everything free.**

PoseWala is an original, completely free pose-guide camera for iPhone:
pick a pose, a translucent clay-human figure overlays your real camera
viewfinder, line your body up with it, and shoot. It was built after a
Telugu tech reel demoed PosePal (only ~5–10 poses free, the rest behind a
$8.99/mo or $29.99/yr subscription) and asked vibe coders to build a free
alternative. This is that alternative — with **500 poses instead of 338,
and no paywall at all**.

> Not affiliated with PosePal. No PosePal name, artwork, pose photos, or
> code is used. Every clay figure here is original generated artwork.

![All 500 clay poses](docs/clay-500-preview.jpg)

## ✨ Features — all free, no ads, no account, no watermark

| Feature | Details |
|---|---|
| 🕺 **500 pose guides** | Men 220 · Women 220 · Couple 60, each with its **own unique clay-human figure** |
| 🏷️ Categories | Casual, Selfies, Dating Profile, Fitness, Couple, Travel, Group — with counts, search, favorites |
| 👻 **Live clay overlay** | Translucent figure over your real background; drag, pinch-zoom, rotate, opacity slider, reset |
| 🎯 **Live match score %** | On-device Apple Vision body-pose detection scores how close you are to the pose |
| 📸 **Auto-capture** | Hold 85%+ match and the photo takes itself — perfect for solo shoots |
| 🖼️ **Reference overlay** | Ghost any saved photo over the viewfinder and recreate it |
| 📷 Camera | Front/rear switch, 0.5×/1×/5× zoom pill, 0/3/5/10s timer, normal camera mode |
| ⚡ **Studio** | Digital Flash relight, 6 film looks (Warm 35mm, Noir, Vivid, Faded, Cool Digicam…), brightness/contrast, full-res save/share |
| 🔒 Privacy-first | No network calls, no analytics, no uploads. Pose detection is Apple's Vision framework, fully on-device |

Camera modes: **overlay · normal · poses** — exactly like the reference
apps, plus the match score they don't have.

## 🎨 Design

Reverse-engineered design language, original execution:

- Deep maroon-black background, dark taupe pose cards
- Category pills with pose counts (white selected pill)
- 2-column large cards, lowercase pose names (`couch selfie`, `walking sunnies`…)
- Cream clay-mannequin figures with real clothing, caps, coffee cups
- Big pink **Open Camera** button, purple circular **Poses** button
- Right-side glass controls (move / resize / flip), pink opacity slider

## 🛠️ Tech stack — 100% native

- **Swift + SwiftUI** (no React Native, no Flutter, no webview)
- **AVFoundation** — camera session, photo capture, zoom, countdown
- **Vision** (`VNDetectHumanBodyPoseRequest`) — body-pose joints → match score
- **CoreImage** — Digital Flash + film looks
- **PhotosUI** — reference-photo picker
- iOS 17+, **zero third-party dependencies, zero backend cost**
- Xcode project generated with **XcodeGen** from `project.yml`
- Unit tests for pose counts (500 = 220/220/60), joint bounds, match scoring

### How the 500 clay figures were made

Each figure is an original clay-style render generated on a green screen,
chroma-keyed, despilled, trimmed, and saved as a transparent PNG in the
asset catalog (`men-014…men-220`, `women-007…women-220`,
`couple-007…couple-060`, plus 25 named hero poses). `ClayPose.swift` maps
every library pose deterministically to its figure, so the card you tap is
the figure you see on camera. Full manifest: [`CLAY_FIGURES.md`](CLAY_FIGURES.md).

The PNGs ship as **`posewala-clay-assets.zip`** in the repo root to keep
the repo light; CI unzips them before building.

## 🚀 Build it

```bash
git clone https://github.com/karthikeya-Nerella/posewala-ios.git
cd posewala-ios
unzip posewala-clay-assets.zip        # 500 clay PNGs into the asset catalog
brew install xcodegen
xcodegen generate
open PoseWala.xcodeproj               # select your team, run on a real iPhone
```

> Camera + pose detection need a **real iPhone** — the Simulator has no
> camera and Vision body-pose needs real frames.

## 📱 Install on your iPhone

1. **TestFlight / App Store** — needs Apple Developer Program ($99/year).
   Full listing pack + submission checklist in [`APP_STORE.md`](APP_STORE.md).
2. **Sideload (free)** — GitHub Actions builds an unsigned IPA artifact
   (`PoseWala-unsigned-ipa`) on every push. Install it with
   [AltStore](https://altstore.io) / SideStore using a free Apple ID
   (7-day refresh).
3. **Xcode (free)** — build & run from a Mac with your Apple ID (7-day validity).

## 🤖 CI

`.github/workflows/ios.yml` on every push (macOS runner):

1. Unzip clay assets
2. Generate Xcode project (XcodeGen)
3. Unsigned build for iOS device
4. Unit tests on iPhone simulator
5. Package + upload **unsigned IPA** artifact for sideloading

## 🗂️ Project structure

```
PoseWala/
  PoseWalaApp.swift     App entry
  ContentView.swift     Camera screen, overlay, pose library sheet
  CameraManager.swift   AVFoundation session, Vision pose scoring, capture
  PoseLibrary.swift     500 poses (220 men / 220 women / 60 couple)
  ClayPose.swift        Pose → clay figure mapping
  SkeletonView.swift    Clay figure + library card rendering
  StudioView.swift      Digital Flash + film looks editor
  Theme.swift           Maroon/taupe/cream/magenta design system
  Assets.xcassets/      App icon + 500 clay imagesets
PoseWalaTests/          Pose count, bounds, matcher tests
website/                Privacy + support pages for App Store
APP_STORE.md            Listing copy, keywords, submission checklist
CLAY_FIGURES.md         Manifest of all 500 clay figures
```

## 🗺️ Roadmap

- [ ] TestFlight beta
- [ ] App Store release (free, no IAP)
- [ ] Background remover + skin retouch in Studio
- [ ] More couple/group poses, traditional outfits
- [ ] Telugu + Hindi localization

## 🤝 Contributing

Issues and PRs welcome — new pose ideas especially. Please don't submit
artwork copied from other pose apps; original figures only.

## 📄 License

MIT — see `LICENSE` (add your name/year). PoseWala is an independent
project and is not affiliated with PosePal or Apple Inc.
