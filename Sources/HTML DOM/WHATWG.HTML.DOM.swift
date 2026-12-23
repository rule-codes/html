#if DOM
    public import WHATWG_HTML_Render

    extension WHATWG.HTML {
        public enum DOM {}
    }

    extension WHATWG.HTML.DOM {

        @discardableResult
        public static func mount<Content: WHATWG.HTML.View>(
            in selector: String,
            host: WHATWG.HTML.DOM.Host,
            @WHATWG.HTML.Builder _ content: @escaping () -> Content
        ) -> WHATWG.HTML.DOM.Mount {
            let mount = install(in: selector, host: host, content)
            mount.update()
            return mount
        }

        static func install<Content: WHATWG.HTML.View>(
            in selector: String,
            host: WHATWG.HTML.DOM.Host,
            _ content: @escaping () -> Content
        ) -> WHATWG.HTML.DOM.Mount {
            let mount = WHATWG.HTML.DOM.Mount(selector: selector, host: host) { context in
                context.render(content())
            }
            unsafe WHATWG.HTML.DOM.Runtime.shared.install(mount)
            return mount
        }
    }

    #if arch(wasm32)
        extension WHATWG.HTML.DOM {

            @discardableResult
            public static func mount<Content: WHATWG.HTML.View>(
                in selector: String,
                @WHATWG.HTML.Builder _ content: @escaping () -> Content
            ) -> WHATWG.HTML.DOM.Mount {
                let mount = install(in: selector, host: .browser, content)
                WHATWG.HTML.DOM.Loop.enter { mount.update() }
                return mount
            }
        }
    #endif
#endif
