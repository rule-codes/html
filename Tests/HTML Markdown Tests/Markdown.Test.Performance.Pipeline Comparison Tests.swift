#if Markdown
    import GitHub_GFM
    import WHATWG_HTML_Render_Test_Support
    import HTML_Markdown
    import Renderer
    import Renderer_Document
    import Testing

    private let bookChapter: String = {
        var parts: [String] = ["# Chapter: The Architecture of Rendering"]
        for i in 1...100 {
            parts.append(
                """
                ## Section \(i): Design Considerations

                This section explores the **design considerations** for section \(i).
                We examine *performance*, `correctness`, and maintainability in depth.
                For more details, see the [documentation](https://example.com/section/\(i)).

                The key insight from this section is that rendering pipelines benefit
                from separating operation production from interpretation. This principle
                has been validated across multiple frameworks and decades of practice.

                ### Subsection \(i).1: Implementation

                The implementation uses the following approach:

                ```swift
                func render(section: Int) {
                    context.push.block(role: .heading(level: 2), style: .empty)
                    context.text("Section \\(section)")
                    context.pop.block()
                }
                ```

                ### Subsection \(i).2: Analysis

                Key metrics for this section:

                | Metric | Value | Status |
                |--------|-------|--------|
                | Throughput | \(i * 10) ops/s | Good |
                | Latency | \(i)ms | Acceptable |
                | Memory | \(i * 2)KB | Low |

                Important observations:

                1. The action-based pipeline scales linearly
                2. Memory usage is proportional to document size
                3. Stack depth is bounded regardless of nesting

                - First consideration for section \(i)
                - Second consideration with **bold emphasis**
                - Third consideration with `inline code`

                > **Note**: This section demonstrates that the rendering pipeline
                > handles realistic document structure without degradation.

                ---
                """
            )
        }
        return parts.joined(separator: "\n\n")
    }()

    extension `Markdown Tests`.Test.Performance {
        @Suite
        struct `Pipeline Comparison` {
            @Test
            func `parse only - 100 sections`() {
                let _ = GitHub.GFM.document(bookChapter, parser: Markdown.HTML.Render.parser)
            }

            @Test
            func `full action pipeline - 100 sections`() {
                let state = Ownership.Mutable(WHATWG.HTML.Context())
                var context = Renderer.Document.Context.html(state: state)
                let view = Markdown.HTML.Render { bookChapter }
                Markdown.HTML.Render._render(view, context: &context)
            }

            @Test
            func `old string pipeline - 100 sections`() throws {
                let markdown = Markdown.HTML.Render { bookChapter }
                _ = try String(markdown)
            }

            @Test
            func `parse only - 500 sections`() {
                let content = generateBook(sections: 500)
                let _ = GitHub.GFM.document(content, parser: Markdown.HTML.Render.parser)
            }

            @Test
            func `full action pipeline - 500 sections`() {
                let content = generateBook(sections: 500)
                let state = Ownership.Mutable(WHATWG.HTML.Context())
                var context = Renderer.Document.Context.html(state: state)
                let view = Markdown.HTML.Render { content }
                Markdown.HTML.Render._render(view, context: &context)
            }

            @Test
            func `old string pipeline - 500 sections`() throws {
                let content = generateBook(sections: 500)
                let markdown = Markdown.HTML.Render { content }
                _ = try String(markdown)
            }
        }
    }

    private func generateBook(sections: Int) -> String {
        var parts: [String] = ["# Book Title"]
        for i in 1...sections {
            parts.append(
                """
                ## Section \(i)

                Content for section \(i) with **bold**, *italic*, and `code`.
                Another sentence with a [link](https://example.com/\(i)).

                - Point A
                - Point B
                - Point C

                ```swift
                func section\(i)() { print("\\(i)") }
                ```

                | Col A | Col B |
                |-------|-------|
                | \(i)a | \(i)b |

                > Note for section \(i).

                ---
                """
            )
        }
        return parts.joined(separator: "\n\n")
    }
#endif
