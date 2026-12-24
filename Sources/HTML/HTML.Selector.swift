import Renderer
public import WHATWG_HTML

extension HTML {

    public struct Selector: RawRepresentable, Hashable, Sendable, ExpressibleByStringLiteral,
        ExpressibleByStringInterpolation
    {

        public var rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }

        public init(stringLiteral value: String) {
            self.init(rawValue: value)
        }
    }
}

extension HTML.Selector {

    public func descendant(of other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: other.rawValue + " " + self.rawValue)
    }

    public func child(of other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: other.rawValue + " > " + self.rawValue)
    }

    public func adjacent(to other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: other.rawValue + " + " + self.rawValue)
    }

    public func sibling(of other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: other.rawValue + " ~ " + self.rawValue)
    }

    public func column(of other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: other.rawValue + " || " + self.rawValue)
    }
}

extension HTML.Selector {

    public func or(_ other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: self.rawValue + ", " + other.rawValue)
    }

    public func or(_ others: HTML.Selector...) -> HTML.Selector {
        let allSelectors = [self] + others
        return .init(rawValue: allSelectors.map({ String($0) }).joined(separator: ", "))
    }

    public func and(_ other: HTML.Selector) -> HTML.Selector {
        .init(rawValue: self.rawValue + other.rawValue)
    }
}

extension HTML.Selector {

    public func and(class className: String) -> HTML.Selector {
        self.and(.class(className))
    }

    public func and(id idName: String) -> HTML.Selector {
        self.and(.id(idName))
    }

    public func and(attribute name: String, equals value: String) -> HTML.Selector {
        self.and(.attribute(name, equals: value))
    }

    public func and(pseudo: HTML.Pseudo) -> HTML.Selector {
        .init(rawValue: self.rawValue + String(pseudo))
    }
}

extension HTML.Selector {

    public static let universal: Self = "*"

    public func namespace(_ ns: String) -> HTML.Selector {
        .init(rawValue: "\(ns)|\(self.rawValue)")
    }

    public static func namespace(_ ns: String, element: HTML.Selector) -> HTML.Selector {
        element.namespace(ns)
    }
}

extension HTML.Selector {

    public static func hasAttribute(_ name: String) -> Self {
        "[\(name)]"
    }

    public static func attribute(_ name: String, equals value: String) -> Self {
        "[\(name)=\"\(value)\"]"
    }

    public static func attribute(_ name: String, containsWord value: String) -> Self {
        "[\(name)~=\"\(value)\"]"
    }

    public static func attribute(_ name: String, startsWith value: String) -> Self {
        "[\(name)^=\"\(value)\"]"
    }

    public static func attribute(_ name: String, endsWith value: String) -> Self {
        "[\(name)$=\"\(value)\"]"
    }

    public static func attribute(_ name: String, contains value: String) -> Self {
        "[\(name)*=\"\(value)\"]"
    }

    public static func attribute(_ name: String, startsWithOrHyphen value: String) -> Self {
        "[\(name)|=\"\(value)\"]"
    }
}

extension HTML.Selector {

    public static func `class`(_ name: String) -> Self {
        ".\(name)"
    }

    public static func id(_ name: String) -> Self {
        "#\(name)"
    }
}

extension HTML.Selector {

    public static func input(type: String) -> Self {
        var text = ""
        text.reserveCapacity(type.utf8.count + 14)
        text.append("input[type=\"")
        text.append(type)
        text.append("\"]")
        return Self(rawValue: text)
    }

    public static func input(_ type: WHATWG.HTML.Input.`Type`.Attribute) -> Self {
        input(type: type.description)
    }
}
