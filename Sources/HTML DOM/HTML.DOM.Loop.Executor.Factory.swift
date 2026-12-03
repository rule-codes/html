#if DOM
    #if arch(wasm32)
        @_spi(ExperimentalCustomExecutors) import _Concurrency

        extension WHATWG.HTML.DOM.Loop.Executor {

            struct Factory {}
        }

        extension WHATWG.HTML.DOM.Loop.Executor.Factory: ExecutorFactory {

            // swiftlint:disable:next no_any_protocol_existential  // reason: ExecutorFactory requires this existential type
            static var mainExecutor: any MainExecutor {
                WHATWG.HTML.DOM.Loop.Executor.shared
            }

            // swiftlint:disable:next no_any_protocol_existential  // reason: ExecutorFactory requires this existential type
            static var defaultExecutor: any TaskExecutor {
                WHATWG.HTML.DOM.Loop.Executor.shared
            }
        }
    #endif
#endif
