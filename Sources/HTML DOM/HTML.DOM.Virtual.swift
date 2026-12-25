#if DOM
    public import HTML
    import Product_Macro
    public import Renderer
    public import Renderer_Document

    extension HTML.DOM {

        @Memberwise
        public struct Virtual {

            public var name: String

            public var data: String = ""

            public var attributes: [(name: String, value: String)] = []

            public var listeners: [Renderer.Document.Listener] = []

            public var children: [Virtual] = []

            public var key: HTML.DOM.Key?
        }
    }

    extension HTML.DOM.Virtual {
        public static let text = "#text"
    }
#endif
