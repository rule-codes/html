#if DOM
    import HTML
    import HTML_DOM
    import Testing

    @Suite struct `HTML.DOM.Host Tests` {
        @Test func `a host without a clock stands at zero and takes a timer it never fires`() {
            let host = HTML.DOM.Host(flush: { _ in }, schedule: {}, target: { HTML.DOM.Target() })
            host.timer(.seconds(1), 1)
            #expect(host.elapsed() == .zero)
        }
    }
#endif
