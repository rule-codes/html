#if DOM
    import Ordinal
    import Sequence

    extension Sequence.Difference.Keyed.Placement {

        var source: Ordinal? {
            switch self {
            case .inserted: nil
            case .kept(let source), .moved(let source): source
            }
        }

        var isKept: Bool {
            if case .kept = self { true } else { false }
        }
    }
#endif
