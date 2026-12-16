// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "zip_flutter",
    platforms: [.iOS("13.0")],
    products: [
        .library(name: "zip-flutter", type: .dynamic, targets: ["zip_flutter"])
    ],
    targets: [
        .target(
            name: "zip_flutter",
            cxxSettings: [.define("HAVE_PTHREADS", to: "1")],
            linkerSettings: [.linkedLibrary("c++")]
        )
    ],
    cxxLanguageStandard: .cxx20
)
