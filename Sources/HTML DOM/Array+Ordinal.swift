#if DOM
    import Ordinal

    extension Array {

        subscript(at position: Ordinal) -> Element? {
            let index = Int(bitPattern: position)
            return indices.contains(index) ? self[index] : nil
        }
    }
#endif
