#if DOM
    #if arch(wasm32)
        import Executor
        public import HTML
        @_spi(ExperimentalCustomExecutors) import _Concurrency

        extension HTML.DOM.Loop {

            // SAFETY: the page's one thread is the only caller; the base class is unchecked Sendable for the same reason,
            // and a subclass of an unchecked Sendable class must state the conformance again.
            final class Executor: Executor::Executor.Hosted, @unchecked Sendable {}
        }

        extension HTML.DOM.Loop.Executor: MainExecutor {

            func run() {
                drain()
            }

            func stop() {}
        }

        extension HTML.DOM.Loop.Executor {

            static let shared = HTML.DOM.Loop.Executor(
                wake: {
                    if unsafe !HTML.DOM.Loop.entered { HTML.DOM.Host.browser.schedule() }
                }
            )
        }
    #endif
#endif
