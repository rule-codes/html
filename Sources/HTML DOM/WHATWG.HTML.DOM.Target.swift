#if DOM
    public import WHATWG_DOM

    extension WHATWG.HTML.DOM {

        public struct Target: Sendable {

            public var value: String

            public var checkedness: WHATWG.DOM.Checkedness

            public init(value: String = "", checkedness: WHATWG.DOM.Checkedness = .unchecked) {
                self.value = value
                self.checkedness = checkedness
            }
        }
    }

    extension WHATWG.HTML.DOM.Target: Swift.Equatable {}
    extension WHATWG.HTML.DOM.Target: Swift.Hashable {}
#endif
