// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MoltenVK",
    platforms: [.iOS(.v13)],
    products: [.library(name: "MoltenVK", targets: ["MoltenVK"])],
    targets: [
        .binaryTarget(name: "MoltenVK",
            url: "https://github.com/Provenance-Emu/PVMoltenVK/releases/download/1.2.8/MoltenVK.xcframework.zip",
            checksum: "e6d85ca4049b3da2f2bad9fd707524680d61792681ec3accc323fc21e54fc0a9")
    ]
)
