#if DOM
    import HTML
    import Synchronization

    extension HTML.DOM.Signal {

        enum State: UInt8, AtomicRepresentable {
            case lowered
            case raised
            case cut
        }
    }
#endif
