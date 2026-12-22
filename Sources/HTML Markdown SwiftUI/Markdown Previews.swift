#if Markdown
    #if canImport(SwiftUI) && (os(macOS) || os(iOS))
        import SwiftUI
        import WHATWG_HTML_Render
        import WHATWG_HTML_Render_SwiftUI_WebKit
        @testable import HTML_Markdown

        #Preview("Heading") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "# Hello World"
                }
            }
        }

        #Preview("Paragraph") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "This is a paragraph with some text."
                }
            }
        }

        #Preview("Code Block") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    ```swift
                    let x = 1
                    print(x)
                    ```
                    """
                }
            }
        }

        #Preview("Blockquote") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "> This is a quote"
                }
            }
        }

        #Preview("Link") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "[Link to Example](https://example.com)"
                }
            }
        }

        #Preview("Ordered List") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    1. First item
                    2. Second item
                    3. Third item
                    """
                }
            }
        }

        #Preview("Unordered List") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    - Apple
                    - Banana
                    - Cherry
                    """
                }
            }
        }

        #Preview("Table") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    | Header 1 | Header 2 |
                    |----------|----------|
                    | Cell 1   | Cell 2   |
                    | Cell 3   | Cell 4   |
                    """
                }
            }
        }

        #Preview("Emphasis") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "*italic* and **bold** and ***both***"
                }
            }
        }

        #Preview("Inline Code") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "Use `print()` to output text"
                }
            }
        }

        #Preview("Image") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    "![Alt text](https://via.placeholder.com/150)"
                }
            }
        }

        #Preview("Thematic Break") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    Before the break

                    ---

                    After the break
                    """
                }
            }
        }

        #Preview("Complex Document") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    # Welcome

                    This is a **complex** document with multiple elements.

                    ## Features

                    - Lists
                    - Code blocks
                    - Tables

                    ```swift
                    func greet() {
                        print("Hello!")
                    }
                    ```

                    > Important note here

                    | Feature | Status |
                    |---------|--------|
                    | Lists   | ✓      |
                    | Code    | ✓      |
                    """
                }
            }
        }

        #Preview("Diagnostic Error") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render.Diagnostic(level: .error) {
                    Markdown.HTML.Render {
                        "This is an **error** message"
                    }
                }
            }
        }

        #Preview("Diagnostic Warning") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render.Diagnostic(level: .warning) {
                    Markdown.HTML.Render {
                        "This is a **warning** message"
                    }
                }
            }
        }

        #Preview("Timestamp") {
            WHATWG.HTML.Document {
                Markdown.HTML.Render {
                    """
                    # Episode 1
                    @T(0:00) John
                    Welcome to the show!

                    @T(1:30) Jane
                    Thanks for having me.
                    """
                }
            }
        }
    #endif
#endif
