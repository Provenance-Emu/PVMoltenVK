// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MoltenVK",
    platforms: [.iOS(.v15), .tvOS(.v15), .macOS(.v11), .macCatalyst(.v15)],
    products: [
        .library(name: "MoltenVK", targets: ["MoltenVK"]),
        .library(name: "MoltenVK-Catalyst", targets: ["MoltenVK-Catalyst"]),
        .library(name: "MoltenVK-1.2.8", targets: ["MoltenVK-1.2.8"]),
        .library(name: "MoltenVK-Static", targets: ["MoltenVK-Static"]),
        .library(name: "MoltenVK-Dynamic", targets: ["MoltenVK"]),
    ],
    targets: [
        .binaryTarget(
            name: "MoltenVK",
            url: "https://github.com/Provenance-Emu/PVMoltenVK/releases/download/1.4.2/MoltenVK.xcframework.zip",
            checksum: "6c0e325b7b1160b2a0a49357471f65969454ac20e87141ace19703671d12c1a7"),
        .binaryTarget(
            name: "MoltenVK-Catalyst",
            url: "https://github.com/Provenance-Emu/PVMoltenVK/releases/download/1.4.2/MoltenVK-Catalyst.xcframework.zip",
            checksum: "e5d29f96fcc9fd58a90654686c6e2ddd80a89350c1475caa83812dca42ff8512"),
        .binaryTarget(
            name: "MoltenVK-1.2.8",
            url: "https://github.com/Provenance-Emu/PVMoltenVK/releases/download/1.4.2/MoltenVK-1.2.8.xcframework.zip",
            checksum: "be324f356e4cd2bf9e31a36cabb6dd9e358e2717a1e63edadae65704e5f9424c"),
        .binaryTarget(
            name: "MoltenVK-Static",
            url: "https://github.com/Provenance-Emu/PVMoltenVK/releases/download/1.4.2/MoltenVK-Static.xcframework.zip",
            checksum: "05ebfbdc27245df3bbf272d5461a22a4fcf5989b04e1a1fe63eb1fcc937439ca"),
    ]
)
