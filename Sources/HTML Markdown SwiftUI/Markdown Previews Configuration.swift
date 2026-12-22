#if Markdown
    #if canImport(SwiftUI) && (os(macOS) || os(iOS))
        import SwiftUI
        import WHATWG_HTML_Render
        import WHATWG_HTML_Render_SwiftUI_WebKit
        import CSS_HTML_Render
        @testable import HTML_Markdown

        #Preview("Custom Slug - Prefixed") {
            WHATWG.HTML.Document {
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
