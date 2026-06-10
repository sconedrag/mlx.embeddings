// swift-tools-version: 6.0

import PackageDescription

let package = Package(
  name: "mlx_embeddings",
  platforms: [.macOS(.v14), .iOS(.v17)],
  products: [
    .library(
      name: "mlx_embeddings",
      targets: ["mlx_embeddings"])
  ],
  dependencies: [
    .package(url: "https://github.com/sconedrag/mlx-swift", branch: "mmap-weight-loading-0.30.6"),
    .package(
        url: "https://github.com/huggingface/swift-transformers", .upToNextMinor(from: "1.1.0")
    ),
    .package(url: "https://github.com/sconedrag/mlx-swift-lm", branch: "mmap-weight-loading-0.30.6"),

  ],
  targets: [
    .target(
      name: "mlx_embeddings",
      dependencies: [
        .product(name: "MLX", package: "mlx-swift"),
        .product(name: "MLXFast", package: "mlx-swift"),
        .product(name: "MLXNN", package: "mlx-swift"),
        .product(name: "MLXOptimizers", package: "mlx-swift"),
        .product(name: "MLXRandom", package: "mlx-swift"),
        .product(name: "MLXLinalg", package: "mlx-swift"),
        .product(name: "MLXLMCommon", package: "mlx-swift-lm"),
        .product(name: "Transformers", package: "swift-transformers"),
      ]),
    .testTarget(
      name: "mlx.embeddingsTests",
      dependencies: ["mlx_embeddings"]
    ),
  ]
)
