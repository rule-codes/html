#if DOM
    #if arch(wasm32)
        import Executor
        @_spi(ExperimentalCustomExecutors) import _Concurrency
    #endif

    extension WHATWG.HTML.DOM {

        public enum Loop {}
    }

    extension WHATWG.HTML.DOM.Loop {

        // WHY: a WebAssembly module in a page runs on the page's one thread; the exported functions and the module's own code are its only callers.
        nonisolated(unsafe) public static var dispatch: (Int32) -> Void = { unsafe WHATWG.HTML.DOM.Runtime.shared.dispatch($0) }

        // WHY: a WebAssembly module in a page runs on the page's one thread; the exported functions and the module's own code are its only callers.
        nonisolated(unsafe) public static var tick: () -> Void = { unsafe WHATWG.HTML.DOM.Runtime.shared.tick() }
    }

    #if arch(wasm32)
        extension WHATWG.HTML.DOM.Loop {

            // WHY: a WebAssembly module in a page runs on the page's one thread; the exported functions and the module's own code are its only callers.
            nonisolated(unsafe) static var entered = false

            // WHY: a WebAssembly module in a page runs on the page's one thread; the exported functions and the module's own code are its only callers.
            nonisolated(unsafe) static var installed = false

            static func enter(_ body: () -> Void) {
                if unsafe entered {
                    body()
                    return
                }
                if unsafe !installed {
                    unsafe installed = true
                    _createExecutors(factory: WHATWG.HTML.DOM.Loop.Executor.Factory.self)
                }
                unsafe entered = true
                withoutActuallyEscaping(body) { body in
                    // WHY: the job that runs the body is drained before this function returns, on the page's one thread.
                    nonisolated(unsafe) let body = body
                    let job = Task { @MainActor in body() }
                    WHATWG.HTML.DOM.Loop.Executor.shared.drain()
                    withExtendedLifetime(job) {}
                }
                unsafe entered = false
            }
        }
    #endif
#endif
