#if Markdown
    #if canImport(SwiftUI) && (os(macOS) || os(iOS))
        import HTML
        import HTML_CSS
        @testable import HTML_Markdown
        import HTML_SwiftUI_WebKit
        import SwiftUI

        #Preview("Custom Slug - Prefixed") {
            HTML.Document {
                Markdown.HTML.Render(
                    configuration: {
                        var c = Markdown.HTML.Render.Configuration.default
                        c.slugGenerator = .prefixed("doc")
                        return c
                    }()
                ) {
                    """
                    # Introduction

                    Some text here.

                    ## Getting Started

                    More text here.
                    """
                }
            }
        }

    #endif
#endif
