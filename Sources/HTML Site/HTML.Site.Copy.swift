#if Site
    public import Cardinal
    public import HTML_CSS
    import Product_Macro

    extension HTML.Site {
        @Memberwise
        public struct Copy: Sendable, Hashable {
            public var id: String
            public var text: String
            public var label: String
            public var done: String
            public var milliseconds: Cardinal = 2000
        }
    }
#endif
