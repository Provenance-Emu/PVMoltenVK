# MoltenVK for Provenance

Version 1.4.2 packages the dynamic and static XCFrameworks from Provenance e7d6f1eafe. The iOS binaries match Khronos v1.4.2. The tvOS dynamic binary retains the app's architecture selection. Use the MoltenVK product in SwiftPM. For iCube rollback, pin 1.2.8.

The separate legacy MoltenVK-1.2.8 product is the original compatibility bundle, including its 1.2.10 tvOS slice. The macOS Catalyst helper, native headers and raw dylib retain their original paths. Native tooling can run python3 fetch.py MoltenVK-Static or python3 fetch.py MoltenVK. The original binary inputs do not include dSYMs.

See artifacts.json for download URLs and SHA-256 checksums, and LICENSE for the upstream license.
