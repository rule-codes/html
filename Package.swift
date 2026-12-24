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
        .library(name: "HTML Site", targets: ["HTML Site"]),
        .library(name: "HTML Robots", targets: ["HTML Robots"]),
        .library(name: "HTML Open Graph", targets: ["HTML Open Graph"]),
        .library(name: "HTML Page", targets: ["HTML Page"]),
        .library(name: "HTML Page Fetch", targets: ["HTML Page Fetch"]),
        .library(name: "HTML DOM", targets: ["HTML DOM"]),
        .library(name: "HTML DOM Test Support", targets: ["HTML DOM Test Support"]),
        .library(name: "HTML Markdown", targets: ["HTML Markdown"]),
        .library(name: "HTML Markdown SwiftUI", targets: ["HTML Markdown SwiftUI"]),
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
            name: "Site",
            description: "HTML Site: a site's frame, with its sidebar and its navigation bar",
            enabledTraits: ["CSS", "SVG"]
        ),
        .trait(
            name: "GoogleRobotsMetaTag",
            description: "HTML Robots: Google's robots meta element from a Google.RobotsMetaTag"
        ),
        .trait(
            name: "OpenGraph",
            description: "HTML Open Graph: the Open Graph meta elements of an OpenGraph.Object"
        ),
        .trait(
            name: "WhatwgUrl",
            description: "HTML Page: what a page says about itself, and its addresses resolved with the WHATWG URL parser"
        ),
        .trait(
            name: "Fetch",
            description: "HTML Page Fetch: a page read from its address over an HTTP client, with HTML Page and its WHATWG URL parser"
        ),
        .trait(
            name: "Markdown",
            description: "HTML Markdown: the Markdown view, which renders Markdown as HTML"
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
        .package(
            url: "https://github.com/rule-codes/css",
            branch: "main",
            traits: [.defaults, .trait(name: "Layout", condition: .when(traits: ["Markdown"]))]
        ),
        .package(url: "https://github.com/rule-codes/apple", branch: "main"),
        .package(url: "https://github.com/rule-codes/apple-docc", branch: "main"),
        .package(url: "https://github.com/rule-codes/commonmark", branch: "main"),
        .package(url: "https://github.com/rule-codes/github-gfm", branch: "main"),
        .package(url: "https://github.com/rule-codes/layout", branch: "main"),
        .package(url: "https://github.com/rule-codes/markdown", branch: "main"),
        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/ecma-262", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-csp3", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-url", branch: "main"),
        .package(url: "https://github.com/rule-codes/color", branch: "main", traits: ["W3cCss"]),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
        .package(url: "https://github.com/rule-codes/observer", branch: "main", traits: ["SwiftSyntax"]),
        .package(url: "https://github.com/rule-codes/whatwg-dom", branch: "main"),
        .package(url: "https://github.com/rule-codes/sequence", branch: "main"),
        .package(url: "https://github.com/rule-codes/optic", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/executor", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main", traits: ["Render"]),
        .package(url: "https://github.com/rule-codes/w3c-svg", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/google-robots-meta-tag",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/open-graph",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/ietf-bcp-47", branch: "main"),
        .package(url: "https://github.com/rule-codes/unicode-cldr", branch: "main"),
        .package(url: "https://github.com/rule-codes/theme", branch: "main"),
        .package(url: "https://github.com/rule-codes/domain", branch: "main"),
        .package(url: "https://github.com/rule-codes/highlighting", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-client", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "HTML",
            dependencies: [
                .product(name: "WHATWG HTML Render", package: "whatwg-html"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
            ]
        ),
        .target(
            name: "HTML Markdown",
            dependencies: [
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS HTML Render", package: "css", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS Theming", package: "css", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS", package: "css", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS Layout", package: "css", condition: .when(traits: ["Markdown"])),
                .product(name: "Layout", package: "layout", condition: .when(traits: ["Markdown"])),
                .product(name: "Apple", package: "apple", condition: .when(traits: ["Markdown"])),
                .product(name: "Apple DocC", package: "apple-docc", condition: .when(traits: ["Markdown"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Markdown"])),
                .product(name: "CommonMark", package: "commonmark", condition: .when(traits: ["Markdown"])),
                .product(name: "GitHub GFM", package: "github-gfm", condition: .when(traits: ["Markdown"])),
                .product(name: "Markdown", package: "markdown", condition: .when(traits: ["Markdown"])),
                .product(name: "Ownership", package: "ownership", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Markdown"])),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions", condition: .when(traits: ["Markdown"])),
            ]
        ),
        .target(
            name: "HTML Markdown SwiftUI",
            dependencies: [
                .target(name: "HTML Markdown"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["Markdown"])),
                .product(name: "WHATWG HTML Render SwiftUI WebKit", package: "whatwg-html", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS HTML Render", package: "css", condition: .when(traits: ["Markdown"])),
            ]
        ),
        .target(
            name: "HTML CSS",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "CSS", package: "css", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "CSS HTML Render", package: "css", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "CSS Theming", package: "css", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "Color", package: "color", condition: .when(traits: ["CSS", "Site"])),
            ]
        ),
        .target(
            name: "HTML Site",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML SVG"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["Site"])),
                .product(name: "CSS HTML Render", package: "css", condition: .when(traits: ["Site"])),
                .product(name: "Domain", package: "domain", condition: .when(traits: ["Site"])),
                .product(name: "Unicode CLDR", package: "unicode-cldr", condition: .when(traits: ["Site"])),
                .product(name: "ECMA 262", package: "ecma-262", condition: .when(traits: ["Site"])),
                .product(name: "CSS", package: "css", condition: .when(traits: ["Site"])),
                .product(name: "W3C SVG", package: "w3c-svg", condition: .when(traits: ["Site"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Site"])),
                .product(name: "Theme", package: "theme", condition: .when(traits: ["Site"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Site"])),
                .product(name: "Highlighting", package: "highlighting", condition: .when(traits: ["Site"])),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["Site"])),
                .product(name: "W3C CSP3", package: "w3c-csp3", condition: .when(traits: ["Site"])),
            ]
        ),
        .target(
            name: "HTML SVG",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "CSS", package: "css", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "CSS HTML Render", package: "css", condition: .when(traits: ["CSS", "Site"])),
                .product(name: "SVG", package: "svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "W3C SVG", package: "w3c-svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "WHATWG URL Form Encoding", package: "whatwg-url", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["SVG", "Site"])),
            ]
        ),
        .target(
            name: "HTML Robots",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["GoogleRobotsMetaTag"])),
                .product(name: "Google Robots Meta Tag", package: "google-robots-meta-tag", condition: .when(traits: ["GoogleRobotsMetaTag"])),
            ]
        ),
        .target(
            name: "HTML Open Graph",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["OpenGraph"])),
                .product(name: "Open Graph", package: "open-graph", condition: .when(traits: ["OpenGraph"])),
            ]
        ),
        .target(
            name: "HTML Page",
            dependencies: [
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["WhatwgUrl", "Fetch"])),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html", condition: .when(traits: ["WhatwgUrl", "Fetch"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["WhatwgUrl", "Fetch"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["WhatwgUrl", "Fetch"])),
            ]
        ),
        .target(
            name: "HTML Page Fetch",
            dependencies: [
                .target(name: "HTML Page"),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Fetch"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Fetch"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Fetch"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Fetch"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Fetch"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Fetch"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["Fetch"])),
            ]
        ),
        .target(
            name: "HTML DOM",
            dependencies: [
                .product(name: "WHATWG HTML Render", package: "whatwg-html", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Observer", package: "observer", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "WHATWG DOM", package: "whatwg-dom", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Sequence", package: "sequence", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Binary", package: "binary", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Executor", package: "executor", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["DOM", "Memory"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["DOM", "Memory"])),
            ],
            swiftSettings: [
                .enableExperimentalFeature("Extern")
            ]
        ),
        .target(
            name: "HTML DOM Test Support",
            dependencies: [
                .target(name: "HTML DOM")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "HTML DOM Tests",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML DOM"),
                .target(name: "HTML DOM Test Support"),
                .target(name: "HTML CSS"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Memory"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Memory"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Memory"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Memory"])),
                .product(name: "Optic", package: "optic", condition: .when(traits: ["Memory"])),
            ]
        ),
        .testTarget(
            name: "HTML Page Tests",
            dependencies: [
                .target(name: "HTML Page"),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["WhatwgUrl"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["WhatwgUrl"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["WhatwgUrl"])),
            ]
        ),
        .testTarget(
            name: "HTML Page Fetch Tests",
            dependencies: [
                .target(name: "HTML Page"),
                .target(name: "HTML Page Fetch"),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Fetch"])),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["Fetch"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["Fetch"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Fetch"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["Fetch"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Fetch"])),
            ]
        ),
        .testTarget(
            name: "HTML Tests",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML SVG"),
                .target(name: "HTML Site"),
                .product(name: "Highlighting", package: "highlighting", condition: .when(traits: ["Site"])),
                .target(name: "HTML Robots"),
                .target(name: "HTML Open Graph"),
                .product(name: "WHATWG HTML Render Test Support", package: "whatwg-html", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "SVG", package: "svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "W3C SVG", package: "w3c-svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "Open Graph", package: "open-graph", condition: .when(traits: ["OpenGraph"])),
                .product(name: "Google Robots Meta Tag", package: "google-robots-meta-tag", condition: .when(traits: ["GoogleRobotsMetaTag"])),
                .product(name: "Domain", package: "domain", condition: .when(traits: ["Site"])),
                .product(name: "Theme", package: "theme", condition: .when(traits: ["Site"])),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["Site"])),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html", condition: .when(traits: ["OpenGraph"])),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["Site"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "W3C CSP3", package: "w3c-csp3", condition: .when(traits: ["Site"])),
            ],
            path: "Tests/HTML Tests"
        ),
        .testTarget(
            name: "HTML Markdown Tests",
            dependencies: [
                .target(name: "HTML Markdown"),
                .product(name: "CommonMark", package: "commonmark", condition: .when(traits: ["Markdown"])),
                .product(name: "GitHub GFM", package: "github-gfm", condition: .when(traits: ["Markdown"])),
                .product(name: "WHATWG HTML Render Test Support", package: "whatwg-html", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Markdown"])),
            ]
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
