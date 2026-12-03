// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "html",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "HTML", targets: ["HTML"]),
        .library(name: "HTML CSS", targets: ["HTML CSS"]),
        .library(name: "HTML SVG", targets: ["HTML SVG"]),
        .library(name: "HTML Robots", targets: ["HTML Robots"]),
        .library(name: "HTML Open Graph", targets: ["HTML Open Graph"]),
        .library(name: "HTML Page", targets: ["HTML Page"]),
        .library(name: "HTML DOM", targets: ["HTML DOM"]),
        .library(name: "HTML DOM Test Support", targets: ["HTML DOM Test Support"]),
    ],
    traits: [
        .trait(
            name: "CSS",
            description: "HTML CSS: typed CSS on an HTML view, and colours that follow dark mode"
        ),
        .trait(
            name: "SVG",
            description: "HTML SVG: an SVG drawing inside an HTML page, inline or as an image"
        ),
        .trait(
            name: "GoogleRobotsMetaTag",
            description: "HTML Robots: Google's robots meta element from a Google.Robots.Meta.Tag"
        ),
        .trait(
            name: "OgpMeOpenGraph",
            description: "HTML Open Graph: the Open Graph meta elements of an Ogp.Object"
        ),
        .trait(
            name: "Translating",
            description: "Include TranslatedString integration for internationalization support"
        ),
        .trait(
            name: "Markdown",
            description: "The Markdown view, which renders Markdown as HTML"
        ),
        .trait(
            name: "DOM",
            description: "HTML DOM, which mounts an HTML view into a browser page"
        ),
        .trait(
            name: "Memory",
            description: "HTML DOM Test Support: an in-memory DOM that tests mount views into",
            enabledTraits: ["DOM"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/markdown-html-render",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/css", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/ecma-262", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-url", branch: "main"),
        .package(url: "https://github.com/rule-codes/color-standard", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/translating",
            branch: "main",
            traits: [.trait(name: "TranslatingPlatform", condition: .when(traits: ["Translating"]))]
        ),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder", "Parser", "Serializer"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Carrier", "Map"]),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main", traits: ["Bit", "Difference", "Ordinal"]),
        .package(url: "https://github.com/rule-codes/span", branch: "main", traits: ["Byte", "Iterator"]),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Cursor", "Lock", "Map", "Shared"]),
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: ["Tagged", "Vector"]),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/collection", branch: "main", traits: ["Repetition", "Search"]),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/cyclic", branch: "main", traits: ["Index", "Tagged"]),
        .package(url: "https://github.com/rule-codes/difference", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Conversions", "Number", "Radix", "Tagged"]),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main", traits: ["Repetition", "Search"]),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main", traits: ["MemoryAllocatorArena", "MemoryInline", "MemorySmall"]),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: ["Always", "Append", "Choice", "Either", "Iterator", "IteratorLeaves", "Map", "Optic", "Pair", "Predicate", "Product", "Repetition", "Skip"]
        ),
        .package(url: "https://github.com/rule-codes/point", branch: "main", traits: ["Affine", "Tagged"]),
        .package(url: "https://github.com/rule-codes/predicate", branch: "main", traits: ["Always"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main", traits: ["Always", "Byte", "Either", "Map", "Optic", "Pair", "Repetition"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/text", branch: "main", traits: ["Byte", "Casing"]),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/translation", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/observer", branch: "main", traits: ["Tracking"]),
        .package(url: "https://github.com/rule-codes/whatwg-dom", branch: "main"),
        .package(url: "https://github.com/rule-codes/sequence", branch: "main"),
        .package(url: "https://github.com/rule-codes/optic", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/executor", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/css-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/google-robots-meta-tag",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ogp-me-open-graph",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/theme", branch: "main"),
    ],
    targets: [
        .target(
            name: "HTML",
            dependencies: [
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "Markdown HTML Rendering", package: "markdown-html-render"),
                .product(name: "ECMA 262", package: "ecma-262"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "WHATWG HTML Elements", package: "whatwg-html"),
                .product(name: "RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "Translating", package: "translating"),
                .product(name: "Translating Dependencies", package: "translating"),
            ],
            swiftSettings: [
                .define("TRANSLATING", .when(traits: ["Translating"]))
            ]
        ),
        .target(
            name: "HTML CSS",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "CSS", package: "css"),
                .product(name: "CSS Theming", package: "css"),
                .product(name: "CSS Standard", package: "css-standard"),
                .product(name: "Color Standard", package: "color-standard"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "Theme", package: "theme"),
            ]
        ),
        .target(
            name: "HTML SVG",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "CSS", package: "css"),
                .product(name: "SVG", package: "svg"),
                .product(name: "SVG Rendering", package: "svg-render"),
                .product(name: "SVG Standard", package: "svg-standard"),
                .product(name: "RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "WHATWG Form URL Encoded", package: "whatwg-url"),
                .product(name: "WHATWG HTML Elements", package: "whatwg-html"),
                .product(name: "WHATWG HTML MediaAttributes", package: "whatwg-html"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "HTML Robots",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "Google Robots Meta Tag", package: "google-robots-meta-tag"),
            ]
        ),
        .target(
            name: "HTML Open Graph",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "Ogp Me Open Graph", package: "ogp-me-open-graph"),
            ]
        ),
        .target(
            name: "HTML Page",
            dependencies: [
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html"),
                .product(name: "WHATWG URL", package: "whatwg-url"),
            ]
        ),
        .target(
            name: "HTML DOM",
            dependencies: [
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "Observer", package: "observer"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "Sequence", package: "sequence"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Executor Hosted", package: "executor"),
                .product(name: "Executor Primitive", package: "executor"),
                .product(name: "Renderer Document", package: "renderer"),
            ],
            swiftSettings: [
                .enableExperimentalFeature("Extern")
            ]
        ),
        .target(
            name: "HTML DOM Test Support",
            dependencies: [
                .target(name: "HTML DOM"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Binary", package: "binary"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "HTML DOM Tests",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML DOM"),
                .target(name: "HTML DOM Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Optic", package: "optic"),
            ]
        ),
        .testTarget(
            name: "HTML Page Tests",
            dependencies: [
                .target(name: "HTML Page"),
                .product(name: "HTML Standard", package: "html-standard"),
                .product(name: "WHATWG URL", package: "whatwg-url"),
            ]
        ),
        .testTarget(
            name: "HTML Tests",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML SVG"),
                .target(name: "HTML Robots"),
                .target(name: "HTML Open Graph"),
                .product(name: "HTML Rendering Core Test Support", package: "html-render"),
                .product(name: "Theme", package: "theme"),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html"),
                .product(name: "RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "RFC 4648", package: "ietf-rfc-4648"),
            ],
            path: "Tests/HTML Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
