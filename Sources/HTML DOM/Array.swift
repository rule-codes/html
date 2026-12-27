#if DOM
    import Ordinal

    extension Array {

        subscript(at position: Ordinal) -> Element? {
            let index = Int(bitPattern: position)
            return index >= 0 && index < count ? self[index] : nil
        }
    }
#endif
