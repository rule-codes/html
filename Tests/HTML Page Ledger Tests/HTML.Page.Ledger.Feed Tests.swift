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

        @Test func `each fault of a feed says what is wrong with which file`() {
            let faults: [HTML.Page.Ledger.Feed.Fault] = [
                .unreadable("/appcast.xml", "no root"),
                .unbuilt("/appcast.xml", newest: "/A-2.zip"),
                .missing("/A-latest.zip"),
                .stale("/A-latest.zip", newest: "/A-2.zip"),
            ]
            #expect(
                faults.map(\.description) == [
                    "/appcast.xml: not well-formed XML: no root",
                    "/appcast.xml: its newest item names /A-2.zip, which is not built",
                    "/A-latest.zip: missing, though the feed beside it offers a release",
                    "/A-latest.zip: differs from /A-2.zip, the feed's newest",
                ]
            )
        }

        @Test func `a feed that is not XML fails`() {
            let problems = problems(current: "new", latest: "new", feed: "<rss>")
            #expect(problems.count == 1)
        }

        @Test(arguments: ["", "?a", "/Lantern.zip", "/Lan1-1.zip", "/-1.zip", "/Lantern-1.dmg", "/Lantern-.zip", "/Lantern-1b.zip"])
        func `an enclosure that is no archive of a release is passed over`(address: String) {
            let feed = "<rss><channel><item><enclosure url=\"\(address)\"/></item></channel></rss>"
            #expect(problems(current: nil, latest: nil, feed: feed).isEmpty)
        }

        @Test func `the feeds of a site are read in the order of their paths`() {
            let files: [HTML.Page.Ledger.Path: String] = ["/c/appcast.xml": Self.feed, "/a/appcast.xml": Self.feed, "/b/appcast.xml": Self.feed]
            #expect(
                Fixture.problems(Fixture.site(files: files)) == [
                    .feed(.unbuilt("/a/appcast.xml", newest: "/a/Lantern-1.0.2.zip")),
                    .feed(.unbuilt("/b/appcast.xml", newest: "/b/Lantern-1.0.2.zip")),
                    .feed(.unbuilt("/c/appcast.xml", newest: "/c/Lantern-1.0.2.zip")),
                ]
            )
        }

        @Test func `a feed without an archive passes`() {
            #expect(problems(current: nil, latest: nil, feed: "<rss><channel/></rss>").isEmpty)
        }
    }
#endif
