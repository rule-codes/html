#if DOM
    #if arch(wasm32)
        import Executor
        import HTML
        import Synchronization
        @_spi(ExperimentalCustomExecutors) import _Concurrency

        extension HTML.DOM.Loop {

            // SAFETY: the class adds no state to its base class, which synchronizes by itself and is unchecked Sendable;
            // the compiler asks a subclass of such a class to state the conformance again.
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
                    if !HTML.DOM.Loop.entered.load(ordering: .relaxed) { HTML.DOM.Host.browser.schedule() }
                }
            )
        }
    #endif
#endif
