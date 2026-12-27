#if DOM
    #if arch(wasm32)
        import Executor
        import HTML
        import Synchronization

        extension HTML.DOM.Loop {

            enum Executor {}
        }

        extension HTML.DOM.Loop.Executor {

            static let shared = Executor::Executor.Hosted(
                wake: {
                    if !HTML.DOM.Loop.entered.load(ordering: .relaxed) { HTML.DOM.Host.browser.schedule() }
                }
            )
        }
    #endif
#endif
