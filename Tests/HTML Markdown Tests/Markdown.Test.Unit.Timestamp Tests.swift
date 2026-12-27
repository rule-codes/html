#if Markdown
    import HTML_Markdown
    import Testing

    extension `Markdown Tests`.Test.Unit {
        @Suite
        struct `Timestamp` {
            @Test
            func `init with minutes and seconds`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "5:30", speaker: nil)
                #expect(ts != nil)
                #expect(ts?.hour == 0)
                #expect(ts?.minute == 5)
                #expect(ts?.second == 30)
            }

            @Test
            func `init with hours minutes and seconds`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:23:45", speaker: nil)
                #expect(ts != nil)
                #expect(ts?.hour == 1)
                #expect(ts?.minute == 23)
                #expect(ts?.second == 45)
            }

            @Test
            func `init with seconds only`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "45", speaker: nil)
                #expect(ts != nil)
                #expect(ts?.hour == 0)
                #expect(ts?.minute == 0)
                #expect(ts?.second == 45)
            }

            @Test
            func `init with speaker stores speaker`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:00", speaker: "John")
                #expect(ts?.speaker == "John")
            }

            @Test
            func `init without speaker stores nil`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:00", speaker: nil)
                #expect(ts?.speaker == nil)
            }

            @Test
            func `init with invalid format returns nil`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "abc", speaker: nil)
                #expect(ts == nil)
            }

            @Test
            func `duration calculates total seconds`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:23:45", speaker: nil)!
                #expect(ts.duration == 1 * 3600 + 23 * 60 + 45)
            }

            @Test
            func `duration for short format`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "0:45", speaker: nil)!
                #expect(ts.duration == 45)
            }

            @Test
            func `duration for minutes only`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "5:00", speaker: nil)!
                #expect(ts.duration == 300)
            }

            @Test
            func `id returns t-prefixed duration`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "5:30", speaker: nil)!
                #expect(ts.id == "t330")
            }

            @Test
            func `anchor returns hash-prefixed id`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "5:30", speaker: nil)!
                #expect(ts.anchor == "#t330")
            }

            @Test
            func `formatted returns short format without leading zeros for hours`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "5:30", speaker: nil)!
                #expect(ts.formatted() == "5:30")
            }

            @Test
            func `formatted returns padded seconds`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:05", speaker: nil)!
                #expect(ts.formatted() == "1:05")
            }

            @Test
            func `formatted includes hours when present`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "1:23:45", speaker: nil)!
                #expect(ts.formatted() == "1:23:45")
            }

            @Test
            func `formatted pads minutes when hours present`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "2:03:07", speaker: nil)!
                #expect(ts.formatted() == "2:03:07")
            }

            @Test
            func `zero timestamp`() {
                let ts = Markdown.HTML.Render.Timestamp(format: "0:00", speaker: nil)!
                #expect(ts.duration == 0)
                #expect(ts.formatted() == "0:00")
            }

            @Test(arguments: ["9223372036854775807:0:0", "153722867280912931:0", "0:1:9223372036854775807", "2562047788015215:30:8"])
            func `a time of more seconds than an Int holds is no timestamp`(format: String) {
                #expect(Markdown.HTML.Render.Timestamp(format: format, speaker: nil) == nil)
                let sections = Markdown.HTML.Render.sections(in: "## Late\n\n@T(\(format))")
                #expect(sections.map(\.title) == ["Late"])
                #expect(sections.first?.timestamp == nil)
            }

            @Test
            func `the last second that an Int holds is a timestamp`() {
                #expect(Markdown.HTML.Render.Timestamp(format: "2562047788015215:30:7", speaker: nil)?.duration == .max)
            }
        }
    }

    extension `Markdown Tests`.Test.Unit {
        @Suite
        struct `Timestamp hook` {
            @Test
            func `a timestamp link carries data-timestamp by default`() throws {
                let html = try String(Markdown.HTML.Render { "@T(00:01:05)\nHello" })
                #expect(html.contains(#"data-timestamp="65""#))
            }

            @Test
            func `a configured hook names the attribute of a timestamp link`() throws {
                let configuration = Markdown.HTML.Render.Configuration(timestamp: .init("data-player-time"))
                let html = try String(Markdown.HTML.Render(configuration: configuration) { "@T(00:01:05)\nHello" })
                #expect(html.contains(#"data-player-time="65""#))
                #expect(!html.contains("data-timestamp"))
            }
        }
    }
#endif
