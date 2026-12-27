extension HTML.Context.Attributes {

    package static func classes(_ first: String, _ rest: String?) -> String {
        let rest = rest ?? ""
        guard !rest.isEmpty || repeats(first.utf8[...]) else { return first }
        var classes = ""
        classes.reserveCapacity(first.utf8.count + 1 + rest.utf8.count)
        append(first.utf8[...], to: &classes)
        append(rest.utf8[...], to: &classes)
        return classes
    }

    private static func repeats(_ names: Substring.UTF8View) -> Bool {
        var remaining = names
        while let name = next(&remaining) {
            if holds(name, in: remaining) { return true }
        }
        return false
    }

    private static func append(_ names: Substring.UTF8View, to classes: inout String) {
        var remaining = names
        while let name = next(&remaining) {
            if holds(name, in: classes.utf8[...]) { continue }
            if !classes.isEmpty { classes.append(" ") }
            classes.append(contentsOf: Substring(name))
        }
    }

    private static func holds(_ name: Substring.UTF8View, in names: Substring.UTF8View) -> Bool {
        var remaining = names
        while let other = next(&remaining) {
            if other.elementsEqual(name) { return true }
        }
        return false
    }

    private static func next(_ names: inout Substring.UTF8View) -> Substring.UTF8View? {
        let started = names.drop(while: isSpace)
        guard !started.isEmpty else { return nil }
        let end = started.firstIndex(where: isSpace) ?? started.endIndex
        names = started[end...]
        return started[..<end]
    }

    private static func isSpace(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x0D
    }
}
