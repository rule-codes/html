#if Markdown
    import CommonMark
    import GitHub_GFM
    import HTML
    import HTML_Markdown
    import Testing

    @Suite
    struct `Markdown.HTML.Trust Tests` {
        static func rendered(_ markdown: String, trust: Markdown.HTML.Trust = .untrusted) throws -> [String] {
            var configuration = Markdown.HTML.Render.Configuration.default
            configuration.trust = trust
            let document = GitHub.GFM.document(markdown, parser: Markdown.HTML.Render.parser)
            return [
                try String(Markdown.HTML.Render(configuration: configuration) { markdown }),
                try String(CommonMark.Document.View(document, trust: trust)),
            ]
        }

        @Test(
            arguments: [
                "<script>alert(1)</script>",
                "a <img src=x onerror=alert(1)> b",
                "<div onclick=\"x()\">\nb\n</div>",
            ]
        )
        func `raw HTML from others is written as text`(_ markdown: String) throws {
            for written in try Self.rendered(markdown) {
                #expect(written.contains("&lt;"))
                #expect(!written.contains("<script"))
                #expect(!written.contains("<img"))
                #expect(!written.contains("<div onclick"))
            }
        }

        @Test
        func `raw HTML in a table or a strikethrough is not written as markup`() throws {
            for written in try Self.rendered("| a |\n| - |\n| <img src=x> |\n\n~~<img src=y>~~") {
                #expect(!written.contains("<img"))
            }
        }

        @Test(
            arguments: [
                "[a](javascript:alert(1))",
                "[a](JaVaScRiPt:alert(1))",
                "[a](java&#x09;script:alert(1))",
                "[a](&#x01;javascript:alert(1))",
                "[a](javascript&colon;alert(1))",
                "<javascript:alert(1)>",
                "[a][b]\n\n[b]: javascript:alert(1)",
                "[a](vbscript:x)",
                "[a](data:text/html,x)",
                "![a](javascript:alert(1))",
                "| a |\n| - |\n| [a](javascript:x) |",
            ]
        )
        func `an address from others that runs or carries a program is dropped`(_ markdown: String) throws {
            for written in try Self.rendered(markdown) {
                let lowercased = written.lowercased()
                for attribute in ["href=\"", "src=\""] {
                    for value in lowercased.split(separator: attribute).dropFirst() {
                        #expect(!value.prefix { $0 != "\"" }.contains("script"))
                        #expect(!value.hasPrefix("data:"))
                    }
                }
            }
        }

        @Test(arguments: ["https://a.test/b", "http://a.test", "mailto:a@b.test", "tel:+31201234567", "/b", "b/c:d", "#f", "//a.test/b"])
        func `an ordinary address from others is kept`(_ address: String) throws {
            for written in try Self.rendered("[a](\(address))") {
                #expect(written.contains("href=\"\(address)\""))
            }
        }

        @Test(arguments: ["@Button(javascript:alert(1)) {\nGo\n}", "@Video(source: \"javascript:x\", poster: \"javascript:y\") {\n}"])
        func `a directive in text from others takes no program address`(_ markdown: String) throws {
            let written = try Self.rendered(markdown)[0]
            #expect(!written.contains("javascript:"))
        }

        @Test
        func `a quote in a title does not end its attribute`() throws {
            for written in try Self.rendered("[a](/b 'c\" onmouseover=\"x')") {
                #expect(!written.contains("\" onmouseover=\""))
            }
        }

        @Test
        func `trusted text keeps its HTML and its addresses`() throws {
            for written in try Self.rendered("<b>a</b> [c](javascript:d())", trust: .trusted) {
                #expect(written.contains("<b>"))
                #expect(written.contains("javascript:d()"))
            }
        }
    }
#endif
