#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        public struct Notice: Sendable, Hashable {
            public var text: String?
            public var kind: Kind

            public init(_ text: String?, kind: Kind) {
                self.text = text
                self.kind = kind
            }
        }
    }

    extension HTML.Site.Notice {
        public enum Kind: Sendable, Hashable {
            case done
            case problem
        }
    }

    extension HTML.Site.Notice: HTML.View {
        public var body: some HTML.View {
            switch kind {
            case .done:
                HTML.div { text ?? "" }.class(HTML.Site.Class.notice, HTML.Site.Class.done).attribute("role", "status")

            case .problem:
                HTML.div { text ?? "" }.class(HTML.Site.Class.notice, HTML.Site.Class.problem).attribute("role", "alert")
            }
        }
    }
#endif
