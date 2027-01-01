#if Ledger
    import HTML
    import HTML_Page
    import HTML_Page_Ledger
    import Testing

    @Suite struct `HTML.Page.Ledger.Security Tests` {
        private func report(_ expires: String) -> HTML.Page.Ledger.Report {
            let text = "Contact: mailto:security@example.com\n\(expires)Policy: https://example.com/security/\n"
            let site = Fixture.site(files: ["/.well-known/security.txt": text])
            return HTML.Page.Ledger.Report(site, against: [Fixture.ledger], at: Fixture.now)
        }

        private func problems(_ expires: String) -> [String] {
            report(expires).problems.map(\.description)
        }

        @Test(arguments: [
            "Expires: 2027-10-01T00:00:00Z\n", "Expires: 2026-12-04T00:00:00Z\n", "Expires: 2027-10-01T00:00:00Z\r\n",
        ])
        func `a date from 30 days to a year ahead passes`(expires: String) {
            #expect(problems(expires).isEmpty)
            #expect(report(expires).warnings.isEmpty)
        }

        @Test(arguments: ["2026-12-03T00:00:00Z", "2026-11-04T00:00:01Z"])
        func `a date less than 30 days away warns and does not fail`(date: String) {
            let report = report("Expires: \(date)\n")
            let warning = "security.txt: expires \(date), less than 30 days away: set Expires to a date less than a year ahead"
            #expect(report.problems.isEmpty)
            #expect(report.warnings.map(\.description) == [warning])
            #expect(report.description.split(separator: "\n").last == "WARN \(warning)")
        }

        @Test(arguments: ["2026-11-04T00:00:00Z", "2026-01-01T00:00:00Z"])
        func `an expired date fails`(date: String) {
            #expect(
                problems("Expires: \(date)\n") == ["security.txt: expired \(date): set Expires to a date less than a year ahead"]
            )
            #expect(report("Expires: \(date)\n").warnings.isEmpty)
        }

        @Test func `a date more than a year ahead fails`() {
            #expect(
                problems("Expires: 2028-01-01T00:00:00Z\n") == [
                    "security.txt: expires 2028-01-01T00:00:00Z, more than a year ahead: RFC 9116 asks for less than a year"
                ]
            )
        }

        @Test func `no Expires, an unreadable one and two of them fail`() {
            #expect(problems("") == ["security.txt: no Expires line"])
            #expect(problems("Expires: soon\n") == ["security.txt: Expires on line 2 is not a date and time with a zone"])
            #expect(
                problems("Expires: 2027-10-01T00:00:00Z\nExpires: 2027-09-01T00:00:00Z\n")
                    == ["security.txt: a second Expires on line 3"]
            )
        }

        @Test func `a site without the file fails`() {
            var site = Fixture.site()
            site.files["/.well-known/security.txt"] = nil
            #expect(Fixture.problems(site) == [.security(.missing)])
        }
    }
#endif
