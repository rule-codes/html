#if Ledger
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Feed Tests` {
        private static let feed = """
            <rss><channel>
            <item><enclosure url="https://example.com/lantern/Lantern-1.0.2.zip?ref=update"/></item>
            <item><enclosure url="https://example.com/lantern/Lantern-1.0.1.zip?ref=update"/></item>
            </channel></rss>
            """

        private func problems(current: String?, latest: String?, feed: String = feed) -> [HTML.Page.Ledger.Problem] {
            var files: [HTML.Page.Ledger.Path: String] = ["/lantern/appcast.xml": feed, "/lantern/Lantern-1.0.1.zip": "old"]
            files["/lantern/Lantern-1.0.2.zip"] = current
            files["/lantern/Lantern-latest.zip"] = latest
            return Fixture.problems(Fixture.site(files: files))
        }

        @Test func `latest holds the archive of the newest item`() {
            #expect(problems(current: "new", latest: "new").isEmpty)
        }

        @Test func `latest that holds an older release fails`() {
            #expect(
                problems(current: "new", latest: "old")
                    == [.feed(.stale("/lantern/Lantern-latest.zip", newest: "/lantern/Lantern-1.0.2.zip"))]
            )
        }

        @Test func `no latest fails`() {
            #expect(problems(current: "new", latest: nil) == [.feed(.missing("/lantern/Lantern-latest.zip"))])
        }

        @Test func `a feed that names an archive that is not there fails`() {
            #expect(
                problems(current: nil, latest: "new")
                    == [.feed(.unbuilt("/lantern/appcast.xml", newest: "/lantern/Lantern-1.0.2.zip"))]
            )
        }

        @Test func `a feed that is not XML fails`() {
            let problems = problems(current: "new", latest: "new", feed: "<rss>")
            #expect(problems.count == 1)
        }

        @Test func `a feed without an archive passes`() {
            #expect(problems(current: nil, latest: nil, feed: "<rss><channel/></rss>").isEmpty)
        }
    }
#endif
