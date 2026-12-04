#if DOM
    #if arch(wasm32)
        import Executor_Hosted
        import Executor_Primitive
        @_spi(ExperimentalCustomExecutors) import _Concurrency

        extension WHATWG.HTML.DOM.Loop {

            // swift-linter:disable:next unchecked sendable without reason
            // REASON: the page's one thread is the only caller; the base class is unchecked Sendable for the same reason,
            // and a subclass of an unchecked Sendable class must state the conformance again.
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
