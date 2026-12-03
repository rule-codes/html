#if DOM
    #if arch(wasm32)
        import Executor_Hosted
        import Executor_Primitive
        @_spi(ExperimentalCustomExecutors) import _Concurrency

        extension WHATWG.HTML.DOM.Loop {

            // WHY: the page's one thread is the only caller; the base class is unchecked Sendable for the same reason.
            final class Executor: Executor_Primitive::Executor.Hosted, @unchecked Sendable {}
        }

        extension WHATWG.HTML.DOM.Loop.Executor: MainExecutor {

            func run() {
                drain()
            }

            func stop() {}
        }

        extension WHATWG.HTML.DOM.Loop.Executor {

            static let shared = WHATWG.HTML.DOM.Loop.Executor(
                wake: {
                    if unsafe !WHATWG.HTML.DOM.Loop.entered { WHATWG.HTML.DOM.Host.browser.schedule() }
                }
            )
        }
    #endif
#endif
