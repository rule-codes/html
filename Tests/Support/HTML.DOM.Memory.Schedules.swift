#if Memory
    import HTML_DOM
    import Synchronization

    extension HTML.DOM.Memory {

        final class Schedules: Sendable {

            private let total = Atomic<Int>(0)
        }
    }

    extension HTML.DOM.Memory.Schedules {

        var count: Int { total.load(ordering: .acquiring) }

        func add() {
            total.wrappingAdd(1, ordering: .acquiringAndReleasing)
        }
    }
#endif
