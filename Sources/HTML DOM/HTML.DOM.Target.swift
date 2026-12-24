#if DOM
    public import HTML
    public import WHATWG_DOM

    extension HTML.DOM {

        public struct Target: Sendable {

            public var value: String

            public var checkedness: WHATWG.DOM.Checkedness

            public init(value: String = "", checkedness: WHATWG.DOM.Checkedness = .unchecked) {
                self.value = value
                self.checkedness = checkedness
            }
        }
    }

    extension HTML.DOM.Target: Swift.Equatable {}
    extension HTML.DOM.Target: Swift.Hashable {}
#endif
