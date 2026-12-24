#if Markdown
    #if canImport(SwiftUI) && (os(macOS) || os(iOS))
        import HTML
        @testable import HTML_Markdown
        import HTML_SwiftUI_WebKit
        import SwiftUI

        #Preview("Heading") {
            HTML.Document {
                Markdown.HTML.Render {
                    "# Hello World"
                }
            }
        }

        #Preview("Paragraph") {
            HTML.Document {
                Markdown.HTML.Render {
                    "This is a paragraph with some text."
                }
            }
        }

        #Preview("Code Block") {
            HTML.Document {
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
            HTML.Document {
                Markdown.HTML.Render {
                    "> This is a quote"
                }
            }
        }

        #Preview("Link") {
            HTML.Document {
                Markdown.HTML.Render {
                    "[Link to Example](https://example.com)"
                }
            }
        }

        #Preview("Ordered List") {
            HTML.Document {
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
            HTML.Document {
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
            HTML.Document {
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
            HTML.Document {
                Markdown.HTML.Render {
                    "*italic* and **bold** and ***both***"
                }
            }
        }

        #Preview("Inline Code") {
            HTML.Document {
                Markdown.HTML.Render {
                    "Use `print()` to output text"
                }
            }
        }

        #Preview("Image") {
            HTML.Document {
                Markdown.HTML.Render {
                    "![Alt text](https://via.placeholder.com/150)"
                }
            }
        }

        #Preview("Thematic Break") {
            HTML.Document {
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
            HTML.Document {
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
            HTML.Document {
                Markdown.HTML.Render.Diagnostic(level: .error) {
                    Markdown.HTML.Render {
                        "This is an **error** message"
                    }
                }
            }
        }

        #Preview("Diagnostic Warning") {
            HTML.Document {
                Markdown.HTML.Render.Diagnostic(level: .warning) {
                    Markdown.HTML.Render {
                        "This is a **warning** message"
                    }
                }
            }
        }

        #Preview("Timestamp") {
            HTML.Document {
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
