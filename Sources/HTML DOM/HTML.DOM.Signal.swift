#if DOM
    import HTML
    import Synchronization

    extension HTML.DOM {

        final class Signal: Sendable {

            private let state: Atomic<State>

            private let schedule: @Sendable () -> Void

            init(schedule: @escaping @Sendable () -> Void) {
                self.state = Atomic(.raised)
                self.schedule = schedule
            }
        }
    }

    extension HTML.DOM.Signal {

        static let scheduled = Atomic<Bool>(false)

        var isRaised: Bool { state.load(ordering: .acquiring) == .raised }

        func lower() {
            _ = state.compareExchange(expected: .raised, desired: .lowered, ordering: .acquiringAndReleasing)
        }

        func raise() {
            guard state.compareExchange(expected: .lowered, desired: .raised, ordering: .acquiringAndReleasing).exchanged
            else { return }
            guard !Self.scheduled.exchange(true, ordering: .acquiringAndReleasing) else { return }
            schedule()
        }

        func cut() {
            state.store(.cut, ordering: .releasing)
        }
    }
#endif
