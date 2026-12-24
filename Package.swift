// swift-tools-version: 6.3
import PackageDescription

// Qwen3-TTS only, based on mlx-audio-swift v0.2.2. The upstream sources are unchanged.
let package = Package(
    name: "MLXAudio",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "MLXAudioCore", targets: ["MLXAudioCore"]),
        .library(name: "MLXAudioTTS", targets: ["MLXAudioTTS"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ml-explore/mlx-swift.git", from: "0.33.0"),
        .package(url: "https://github.com/huggingface/swift-transformers.git", from: "1.4.0"),
        .package(url: "https://github.com/huggingface/swift-huggingface.git", from: "1.0.1"),
    ],
    targets: [
        .target(
            name: "MLXAudioCore",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXFast", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
                .product(name: "HuggingFace", package: "swift-huggingface"),
            ]
        ),
        .target(
            name: "MLXAudioCodecs",
            dependencies: [
                "MLXAudioCore",
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
            ],
            path: "Sources/MLXAudioCodecs/Mimi",
            exclude: ["Mimi.swift"],
            sources: ["Conv.swift", "Quantization.swift", "Seanet.swift", "Transformer.swift"]
        ),
        .target(
            name: "MLXAudioTTS",
            dependencies: [
                "MLXAudioCore",
                "MLXAudioCodecs",
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXFFT", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
                .product(name: "HuggingFace", package: "swift-huggingface"),
                .product(name: "Tokenizers", package: "swift-transformers"),
            ],
            exclude: [
                "Backbones",
                "TTSGenerationCache.swift",
                "TTSModel.swift",
                "TextProcessor.swift",
                "Models/Audio8",
                "Models/Bark",
                "Models/BreezeTTS",
                "Models/Chatterbox",
                "Models/Confucius4",
                "Models/Dia",
                "Models/EchoTTS",
                "Models/FishSpeech",
                "Models/HiggsAudio3TTS",
                "Models/HiggsAudioV2",
                "Models/IndexTTS",
                "Models/IrodoriTTS",
                "Models/KugelAudio",
                "Models/Llama",
                "Models/LongCatAudioDiT",
                "Models/Marvis",
                "Models/Maya2",
                "Models/MeloTTS",
                "Models/Ming",
                "Models/MingOmni",
                "Models/MingTiny",
                "Models/MossTTS",
                "Models/MossTTSNano",
                "Models/OmniVoice",
                "Models/OuteTTS",
                "Models/PocketTTS",
                "Models/Qwen3",
                "Models/Rumik",
                "Models/Soprano",
                "Models/Spark",
                "Models/StableAudio3",
                "Models/StyleTTS2",
                "Models/TADA",
                "Models/VibeVoice",
                "Models/VibeVoiceTTS",
                "Models/VoxCPM",
                "Models/VoxCPM2",
                "Models/VoxtralTTS",
                "Models/Zonos2",
                "Models/Zonos3",
                "Models/Qwen3TTS/README.md",
            ],
            sources: ["Generation.swift", "Models/Qwen3TTS"]
        ),
    ]
)
