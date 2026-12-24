#if Site
    import HTML
    public import HTML_CSS
    public import W3C_CSP3
    public import WHATWG_HTML

    extension HTML.Site {
        public struct Baseline: Sendable, Hashable {
            public let scripts: [WHATWG.HTML.Script.Text]

            public init(_ site: HTML.Site) {
                var scripts: [WHATWG.HTML.Script.Text] = [WHATWG.HTML.Script.Element.marking]
                if let stored = HTML.Theme.Script.stored(site.theme) {
                    scripts.append(stored)
                }
                if let switching = HTML.Theme.Script.switching(site.theme) {
                    scripts.append(switching)
                }
                scripts += [
                    HTML.Site.Frame.Script.restoring,
                    HTML.Site.Frame.Script.source,
                    HTML.Site.Finder.Script.source,
                    HTML.Site.Copy.Script.source,
                    HTML.Site.Fragment.Script.source,
                ]
                self.scripts = scripts
            }
        }
    }

    extension HTML.Site.Baseline {
        public var sources: [W3C.CSP3.Source] {
            scripts.map(Self.source)
        }

        public func script(appending own: [W3C.CSP3.Source] = []) -> W3C.CSP3.Directive {
            .init(.scriptSrc, sources: sources + own)
        }

        public static func source(_ script: WHATWG.HTML.Script.Text) -> W3C.CSP3.Source {
            .hash(.sha256, of: script.description)
        }
    }
#endif
