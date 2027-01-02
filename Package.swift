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
        .library(name: "HTML SwiftUI WebKit", targets: ["HTML SwiftUI WebKit"]),
        .library(name: "HTML Test Support", targets: ["HTML Test Support"]),
        .library(name: "HTML CSS", targets: ["HTML CSS"]),
        .library(name: "HTML Layout", targets: ["HTML Layout"]),
        .library(name: "HTML SVG", targets: ["HTML SVG"]),
        .library(name: "HTML Site", targets: ["HTML Site"]),
        .library(name: "HTML Robots", targets: ["HTML Robots"]),
        .library(name: "HTML Open Graph", targets: ["HTML Open Graph"]),
        .library(name: "HTML Page", targets: ["HTML Page"]),
        .library(name: "HTML Page Fetch", targets: ["HTML Page Fetch"]),
        .library(name: "HTML Page Ledger", targets: ["HTML Page Ledger"]),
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
            name: "Layout",
            description: "HTML Layout: rows, columns and grids of HTML views",
            enabledTraits: ["CSS"]
        ),
        .trait(
            name: "SVG",
            description: "HTML SVG: an SVG drawing inside an HTML page, inline or as an image"
        ),
        .trait(
            name: "Site",
            description: "HTML Site: a site's frame, with its sidebar and its navigation bar",
            enabledTraits: ["CSS", "SVG", "OpenGraph"]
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
            description: "HTML Markdown: the Markdown view, which renders Markdown as HTML",
            enabledTraits: ["CSS", "Layout"]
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
        .trait(
            name: "Ledger",
            description: "HTML Page Ledger: rendered pages checked against the ledger of what they must say"
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/css", branch: "main"),
        .package(url: "https://github.com/rule-codes/apple-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/apple-docc", branch: "main"),
        .package(url: "https://github.com/rule-codes/commonmark", branch: "main"),
        .package(url: "https://github.com/rule-codes/github-gfm", branch: "main"),
        .package(url: "https://github.com/rule-codes/layout", branch: "main"),
        .package(url: "https://github.com/rule-codes/markdown", branch: "main"),
        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
        .package(url: "https://github.com/rule-codes/stream", branch: "main"),
        .package(url: "https://github.com/rule-codes/svg", branch: "main"),
        .package(url: "https://github.com/rule-codes/ecma-262", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-csp", branch: "main"),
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
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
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
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-wai-aria", branch: "main"),
        .package(url: "https://github.com/rule-codes/dictionary", branch: "main"),
        .package(url: "https://github.com/rule-codes/hash-table", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main", traits: ["Linear", "Ring", "Sharing"]),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Lock", "Map", "Shared", "Cursor"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2045", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6531", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8259", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/iec-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966-2-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9116", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/toml", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
    ],
    targets: [
        .target(
            name: "HTML",
            dependencies: [
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "Dictionary", package: "dictionary"),
                .product(name: "Dictionary Ordered", package: "dictionary"),
                .product(name: "Buffer Sharing", package: "buffer"),
                .product(name: "Hash Table Indexed", package: "hash-table"),
                .product(name: "Hash Table", package: "hash-table"),
                .product(name: "Buffer Linear", package: "buffer"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Stream", package: "stream"),
                .product(name: "Optic", package: "optic"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "W3C WAI ARIA", package: "w3c-wai-aria"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
            ]
        ),
        .target(
            name: "HTML SwiftUI WebKit",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
            ]
        ),
        .target(
            name: "HTML Test Support",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
            ],
            path: "Tests/HTML Test Support"
        ),
        .target(
            name: "HTML Chunks Comparison",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Renderer Document", package: "renderer"),
            ],
            path: "Tests/HTML Chunks Comparison"
        ),
        .target(
            name: "HTML Markdown",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .product(name: "CSS Theming", package: "css", condition: .when(traits: ["Markdown"])),
                .product(name: "CSS", package: "css", condition: .when(traits: ["Markdown"])),
                .target(name: "HTML Layout"),
                .product(name: "Layout", package: "layout", condition: .when(traits: ["Markdown"])),
                .product(name: "Apple", package: "apple-publications", condition: .when(traits: ["Markdown"])),
                .product(name: "Apple DocC", package: "apple-docc", condition: .when(traits: ["Markdown"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Markdown"])),
                .product(name: "CommonMark", package: "commonmark", condition: .when(traits: ["Markdown"])),
                .product(name: "GitHub GFM", package: "github-gfm", condition: .when(traits: ["Markdown"])),
                .product(name: "Markdown", package: "markdown", condition: .when(traits: ["Markdown"])),
                .product(name: "Ownership", package: "ownership", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer", package: "renderer", condition: .when(traits: ["Markdown"])),
                .product(name: "Renderer Document", package: "renderer", condition: .when(traits: ["Markdown"])),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions", condition: .when(traits: ["Markdown"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["Markdown"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["Markdown"])),
            ]
        ),
        .target(
            name: "HTML Markdown SwiftUI",
            dependencies: [
                .target(name: "HTML Markdown"),
                .target(name: "HTML"),
                .target(name: "HTML SwiftUI WebKit"),
                .target(name: "HTML CSS"),
            ]
        ),
        .target(
            name: "HTML CSS",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "CSS", package: "css"),
                .product(name: "CSS Theming", package: "css"),
                .product(name: "Color", package: "color"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Animations", package: "w3c-css"),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css"),
                .product(name: "W3C CSS Box Model", package: "w3c-css"),
                .product(name: "W3C CSS Cascade", package: "w3c-css"),
                .product(name: "W3C CSS Color", package: "w3c-css"),
                .product(name: "W3C CSS Compositing", package: "w3c-css"),
                .product(name: "W3C CSS Containment", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Filters", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Fonts", package: "w3c-css"),
                .product(name: "W3C CSS Grid", package: "w3c-css"),
                .product(name: "W3C CSS Images", package: "w3c-css"),
                .product(name: "W3C CSS Lists", package: "w3c-css"),
                .product(name: "W3C CSS Logical", package: "w3c-css"),
                .product(name: "W3C CSS Masking", package: "w3c-css"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "W3C CSS Multicolumn", package: "w3c-css"),
                .product(name: "W3C CSS Paged", package: "w3c-css"),
                .product(name: "W3C CSS Positioning", package: "w3c-css"),
                .product(name: "W3C CSS Scroll", package: "w3c-css"),
                .product(name: "W3C CSS Text", package: "w3c-css"),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css"),
                .product(name: "W3C CSS Transforms", package: "w3c-css"),
                .product(name: "W3C CSS Transitions", package: "w3c-css"),
                .product(name: "W3C CSS UI", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Variables", package: "w3c-css"),
                .product(name: "W3C CSS Visual", package: "w3c-css"),
                .product(name: "W3C CSS Writing Modes", package: "w3c-css"),
                .product(name: "W3C CSS Selectors", package: "w3c-css"),
                .product(name: "W3C CSS Syntax", package: "w3c-css"),
            ]
        ),
        .target(
            name: "HTML Layout",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .product(name: "CSS", package: "css"),
                .product(name: "Axis", package: "axis"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "Layout", package: "layout"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
            ]
        ),
        .target(
            name: "HTML Site",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML SVG"),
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
                .product(name: "W3C CSP", package: "w3c-csp", condition: .when(traits: ["Site"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["Site"])),
                .target(name: "HTML Open Graph", condition: .when(traits: ["Site"])),
                .product(name: "Open Graph", package: "open-graph", condition: .when(traits: ["Site"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Site"])),
            ]
        ),
        .target(
            name: "HTML SVG",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "CSS", package: "css"),
                .target(name: "HTML CSS"),
                .product(name: "SVG", package: "svg"),
                .product(name: "W3C SVG", package: "w3c-svg"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "WHATWG URL Form Encoding", package: "whatwg-url"),
                .product(name: "Byte", package: "byte"),
            ]
        ),
        .target(
            name: "HTML Robots",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "Google Robots Meta Tag", package: "google-robots-meta-tag", condition: .when(traits: ["GoogleRobotsMetaTag"])),
            ]
        ),
        .target(
            name: "HTML Open Graph",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "Open Graph", package: "open-graph"),
            ]
        ),
        .target(
            name: "HTML Page",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "WHATWG HTML", package: "whatwg-html", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["WhatwgUrl", "Fetch", "Ledger"])),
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
            name: "HTML Page Ledger",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML Page"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Ledger"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["Ledger"])),
                .product(name: "Color", package: "color", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC", package: "iec-publications", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC 61966", package: "iec-61966", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC 61966-2-1", package: "iec-61966-2-1", condition: .when(traits: ["Ledger"])),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339", condition: .when(traits: ["Ledger"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["Ledger"])),
                .product(name: "IETF RFC 9116", package: "ietf-rfc-9116", condition: .when(traits: ["Ledger"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["Ledger"])),
                .product(name: "TOML", package: "toml", condition: .when(traits: ["Ledger"])),
                .product(name: "TOML Standard Library Integration", package: "toml", condition: .when(traits: ["Ledger"])),
                .product(name: "W3C", package: "w3c-publications", condition: .when(traits: ["Ledger"])),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["Ledger"])),
                .product(name: "WHATWG URL", package: "whatwg-url", condition: .when(traits: ["Ledger"])),
            ]
        ),
        .target(
            name: "HTML DOM",
            dependencies: [
                .target(name: "HTML"),
                .product(name: "Observer", package: "observer"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "Sequence", package: "sequence"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Executor", package: "executor"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "Product Macro", package: "product"),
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
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["WhatwgUrl"])),
            ]
        ),
        .testTarget(
            name: "HTML Page Ledger Tests",
            dependencies: [
                .target(name: "HTML"),
                .target(name: "HTML Page"),
                .target(name: "HTML Page Ledger"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC", package: "iec-publications", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC 61966", package: "iec-61966", condition: .when(traits: ["Ledger"])),
                .product(name: "IEC 61966-2-1", package: "iec-61966-2-1", condition: .when(traits: ["Ledger"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["Ledger"])),
                .product(name: "IETF RFC 9116", package: "ietf-rfc-9116", condition: .when(traits: ["Ledger"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["Ledger"])),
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
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Fetch"])),
            ]
        ),
        .testTarget(
            name: "HTML Tests",
            dependencies: [
                .target(name: "HTML Chunks Comparison"),
                .product(name: "Byte", package: "byte"),
                .product(name: "IETF RFC 2045", package: "ietf-rfc-2045"),
                .product(name: "IETF RFC 6531", package: "ietf-rfc-6531"),
                .product(name: "ISO 8601-1", package: "iso-8601-1"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "IETF RFC 8259", package: "ietf-rfc-8259"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "W3C CSS Media Queries", package: "w3c-css"),
                .product(name: "WHATWG DOM", package: "whatwg-dom"),
                .product(name: "Renderer", package: "renderer"),
                .product(name: "Renderer Document", package: "renderer"),
                .product(name: "Stream", package: "stream"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Optic", package: "optic"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Dictionary Ordered", package: "dictionary"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML SVG"),
                .target(name: "HTML Site"),
                .product(name: "Highlighting", package: "highlighting", condition: .when(traits: ["Site"])),
                .target(name: "HTML Robots"),
                .target(name: "HTML Open Graph"),
                .target(name: "HTML Test Support"),
                .product(name: "SVG", package: "svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "W3C SVG", package: "w3c-svg", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "Open Graph", package: "open-graph", condition: .when(traits: ["OpenGraph"])),
                .product(name: "Google Robots Meta Tag", package: "google-robots-meta-tag", condition: .when(traits: ["GoogleRobotsMetaTag"])),
                .product(name: "Domain", package: "domain", condition: .when(traits: ["Site"])),
                .product(name: "Theme", package: "theme", condition: .when(traits: ["Site"])),
                .product(name: "WHATWG HTML Tokenizer", package: "whatwg-html", condition: .when(traits: ["OpenGraph"])),
                .product(name: "IETF BCP 47", package: "ietf-bcp-47", condition: .when(traits: ["Site"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["SVG", "Site"])),
                .product(name: "W3C CSP", package: "w3c-csp", condition: .when(traits: ["Site"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Site"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/HTML Tests"
        ),
        .testTarget(
            name: "HTML CSS Tests",
            dependencies: [
                .target(name: "HTML Chunks Comparison"),
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML Test Support"),
                .product(name: "CSS", package: "css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "CSS Theming", package: "css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Backgrounds", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Values", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Color", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Display", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Filters", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Flexbox", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Fonts", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Media Queries", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Text", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Text Decoration", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Transforms", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Transitions", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS UI", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Variables", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Alignment", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Positioning", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Animations", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Box Model", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Cascade", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Compositing", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Containment", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Grid", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Images", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Lists", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Logical", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Masking", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Multicolumn", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Paged", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Scroll", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Visual", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Writing Modes", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Selectors", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Syntax", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "W3C CSS Pseudo Classes", package: "w3c-css", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["CSS", "Layout", "Markdown", "Site"])),
            ]
        ),
        .testTarget(
            name: "HTML Layout Tests",
            dependencies: [
                .target(name: "HTML Chunks Comparison"),
                .target(name: "HTML"),
                .target(name: "HTML CSS"),
                .target(name: "HTML Layout"),
                .product(name: "CSS", package: "css", condition: .when(traits: ["Layout", "Markdown"])),
                .product(name: "Layout", package: "layout", condition: .when(traits: ["Layout", "Markdown"])),
                .product(name: "W3C CSS", package: "w3c-css", condition: .when(traits: ["Layout", "Markdown"])),
                .product(name: "W3C CSS Values", package: "w3c-css", condition: .when(traits: ["Layout", "Markdown"])),
            ]
        ),
        .testTarget(
            name: "HTML Markdown Tests",
            dependencies: [
                .target(name: "HTML Chunks Comparison"),
                .target(name: "HTML Markdown"),
                .product(name: "Apple DocC", package: "apple-docc", condition: .when(traits: ["Markdown"])),
                .product(name: "CommonMark", package: "commonmark", condition: .when(traits: ["Markdown"])),
                .product(name: "GitHub GFM", package: "github-gfm", condition: .when(traits: ["Markdown"])),
                .target(name: "HTML Test Support"),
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
