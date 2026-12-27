#if DOM
    #if arch(wasm32)
        import Executor
        public import HTML
        import Synchronization
        @_spi(ExperimentalCustomExecutors) import _Concurrency
    #endif

    extension HTML.DOM {

        public enum Loop {}
    }

    extension HTML.DOM.Loop {

        @MainActor public static var dispatch: @MainActor (Int32) -> Void = { HTML.DOM.Runtime.shared.dispatch($0) }

        @MainActor public static var tick: @MainActor () -> Void = { HTML.DOM.Runtime.shared.tick() }
    }

    #if arch(wasm32)
        extension HTML.DOM.Loop {

            static let entered = Atomic<Bool>(false)

            private static let installed = Atomic<Bool>(false)

            static func enter(_ body: @escaping @MainActor @Sendable () -> Void) {
                if !installed.exchange(true, ordering: .relaxed) {
                    _createExecutors(factory: HTML.DOM.Loop.Executor.Factory.self)
                }
                let outer = entered.exchange(true, ordering: .relaxed)
                defer { entered.store(outer, ordering: .relaxed) }
                let job = Task { @MainActor in body() }
                HTML.DOM.Loop.Executor.shared.drain()
                withExtendedLifetime(job) {}
            }
        }
    #endif
#endif
