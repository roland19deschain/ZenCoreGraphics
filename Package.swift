// swift-tools-version: 6.4

import PackageDescription

let package = Package(
	name: "ZenCoreGraphics",
	platforms: [
		.iOS(.v26),
		.tvOS(.v26),
		.macOS(.v26),
		.watchOS(.v26)
	],
	products: [
		.library(
			name: "ZenCoreGraphics",
			type: .static,
			targets: ["ZenCoreGraphics"]
		)
	],
	dependencies: [
		.package(url: "https://github.com/roland19deschain/ZenSwift.git", from: "3.0.0")
	],
	targets: [
		.target(
			name: "ZenCoreGraphics",
			dependencies: [
				.product(name: "ZenSwift", package: "zenswift")
			],
			path: "Sources/"
		),
		.testTarget(
			name: "ZenCoreGraphicsTests",
			dependencies: ["ZenCoreGraphics"],
			path: "Tests/"
		)
	],
	swiftLanguageModes: [.v6]
)
