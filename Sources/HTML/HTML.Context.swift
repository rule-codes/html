import ASCII
public import Buffer
public import Buffer_Linear
public import Buffer_Sharing
public import Byte
public import Dictionary
public import Dictionary_Ordered
public import Hash_Table
public import Hash_Table_Indexed
public import Memory
public import Renderer
public import Renderer_Document
public import Storage
import WHATWG_HTML

extension HTML {

    public struct Context: Sendable {

        public var bytes: ContiguousArray<Byte>

        public var attributes: Attributes

        public var styles: Styles

        public let configuration: HTML.Render.Configuration

        public var currentIndentation: [Byte]

        private var styleCounter: Int

        var scope: String

        var stateStack: [State]

        var continues: Bool

        var sheeted: Int?
    }
}

extension HTML.Context {

    public init(_ configuration: HTML.Render.Configuration = .current) {
        self.bytes = ContiguousArray<Byte>()
        self.attributes = Self.Attributes()
        self.styles = Self.unstyled
        self.configuration = configuration
        self.currentIndentation = []
        self.styleCounter = 0
        self.scope = ""
        self.stateStack = []
        self.continues = false
        self.sheeted = nil
        self.bytes.reserveCapacity(configuration.reservedCapacity)
    }
}

extension HTML.Context {

    private static let unstyled = Styles()

    private var isAtStart: Bool { bytes.isEmpty && !continues }

    init(beside context: Self) {
        self.init(context.configuration)
        styles = context.styles
        styleCounter = context.styleCounter
        scope = context.scope
    }

    mutating func adopt(stylesOf context: Self) {
        styles = context.styles
        styleCounter = context.styleCounter
    }
}

extension HTML.Context {
    public mutating func text(_ content: borrowing String) {
        write(escaping: copy content, quotes: false)
    }

    public static func _pushBlock(
        _ context: inout Self,
        role: Renderer.Document.Semantic.Block?,
        style: Renderer.Document.Style
    ) {
        let tag = tagName(forBlock: role)
        let isPreElement = tag == "pre"
        let isPrettyPrinting = !context.configuration.newline.isEmpty

        if isPrettyPrinting {
            if !context.isAtStart {
                context.bytes.append(contentsOf: context.configuration.newline)
            }
            context.bytes.append(contentsOf: context.currentIndentation)
        }

        context.writeOpeningTag(tag)

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        if isPrettyPrinting && !isPreElement {
            context.currentIndentation += context.configuration.indentation
        }

        context.stateStack.append(
            State(
                tag: tag,
                isVoid: false,
                isBlock: true,
                isPreElement: isPreElement,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    public static func _popBlock(_ context: inout Self) {
        guard let state = context.stateStack.popLast() else { return }
        let isPrettyPrinting = !context.configuration.newline.isEmpty

        context.attributes = state.savedAttributes
        context.currentIndentation = state.savedIndentation

        if isPrettyPrinting && !state.isPreElement {
            context.bytes.append(contentsOf: context.configuration.newline)
            context.bytes.append(contentsOf: context.currentIndentation)
        }
        context.writeClosingTag(state.tag)
    }

    public static func _pushInline(
        _ context: inout Self,
        role: Renderer.Document.Semantic.Inline?,
        style: Renderer.Document.Style
    ) {
        let tag = tagName(forInline: role)

        context.writeOpeningTag(tag)

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        context.stateStack.append(
            State(
                tag: tag,
                isVoid: false,
                isBlock: false,
                isPreElement: false,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    public static func _popInline(_ context: inout Self) {
        guard let state = context.stateStack.popLast() else { return }
        context.attributes = state.savedAttributes
        context.currentIndentation = state.savedIndentation
        context.writeClosingTag(state.tag)
    }

    static func _pushList(_ context: inout Self, kind: Renderer.Document.Semantic.List, start: Int?) {
        let tag = kind == .ordered ? "ol" : "ul"
        let isPrettyPrinting = !context.configuration.newline.isEmpty

        if isPrettyPrinting {
            if !context.isAtStart {
                context.bytes.append(contentsOf: context.configuration.newline)
            }
            context.bytes.append(contentsOf: context.currentIndentation)
        }

        context.writeOpeningTag(tag)

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        if isPrettyPrinting {
            context.currentIndentation += context.configuration.indentation
        }

        context.stateStack.append(
            State(
                tag: tag,
                isVoid: false,
                isBlock: true,
                isPreElement: false,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    public static func _popList(_ context: inout Self) {
        _popBlock(&context)
    }

    public static func _pushItem(_ context: inout Self) {
        let isPrettyPrinting = !context.configuration.newline.isEmpty

        if isPrettyPrinting {
            if !context.isAtStart {
                context.bytes.append(contentsOf: context.configuration.newline)
            }
            context.bytes.append(contentsOf: context.currentIndentation)
        }

        context.writeOpeningTag("li")

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        if isPrettyPrinting {
            context.currentIndentation += context.configuration.indentation
        }

        context.stateStack.append(
            State(
                tag: "li",
                isVoid: false,
                isBlock: true,
                isPreElement: false,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    public static func _popItem(_ context: inout Self) {
        _popBlock(&context)
    }

    public mutating func `break`(_ kind: Renderer.Document.Action.Break) {
        let isPrettyPrinting = !configuration.newline.isEmpty
        if isPrettyPrinting {
            if !isAtStart {
                bytes.append(contentsOf: configuration.newline)
            }
            bytes.append(contentsOf: currentIndentation)
        }
        switch kind {
        case .line: write(utf8: "<br>")
        case .thematic: write(utf8: "<hr>")
        case .page: write(utf8: "<div style=\"page-break-after:always\"></div>")
        }
    }

    public mutating func image(source: String, alt: String) {
        let isPrettyPrinting = !configuration.newline.isEmpty
        if isPrettyPrinting {
            if !isAtStart {
                bytes.append(contentsOf: configuration.newline)
            }
            bytes.append(contentsOf: currentIndentation)
        }
        write(utf8: "<img src=\"")
        escapeAttributeValue(source)
        write(utf8: "\" alt=\"")
        escapeAttributeValue(alt)
        write(utf8: "\">")
    }

    public static func _pushLink(_ context: inout Self, destination: borrowing String) {
        let copy = copy destination
        context.write(utf8: "<a href=\"")
        context.escapeAttributeValue(copy)
        context.write(utf8: "\">")

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        context.stateStack.append(
            State(
                tag: "a",
                isVoid: false,
                isBlock: false,
                isPreElement: false,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    public static func _popLink(_ context: inout Self) {
        guard let state = context.stateStack.popLast() else { return }
        context.attributes = state.savedAttributes
        context.currentIndentation = state.savedIndentation
        context.writeClosingTag("a")
    }
}

extension HTML.Context {

    mutating func writeOpeningTag(_ tag: String) {
        if let sheeted, sheeted < Int(clamping: styles.count) { writeStyle(from: sheeted) }
        bytes.append(.ascii.lessThanSign)
        write(utf8: tag)

        let currentAttributes = attributes
        currentAttributes.forEach { name, value in
            bytes.append(.ascii.space)
            write(utf8: name)
            if !value.isEmpty {
                bytes.append(.ascii.equalsSign)
                bytes.append(.ascii.dquote)
                escapeAttributeValue(value)
                bytes.append(.ascii.dquote)
            }
        }
        bytes.append(.ascii.greaterThanSign)
    }

    private mutating func writeStyle(from first: Int) {
        bytes.append(contentsOf: [Byte].html.tag.open("style"))
        bytes.append(contentsOf: stylesheet(from: first, baseIndentation: []))
        bytes.append(contentsOf: configuration.newline)
        bytes.append(contentsOf: [Byte].html.tag.close("style"))
        sheeted = Int(clamping: styles.count)
    }

    mutating func writeClosingTag(_ tag: String) {
        bytes.append(.ascii.lessThanSign)
        bytes.append(.ascii.slant)
        write(utf8: tag)
        bytes.append(.ascii.greaterThanSign)
    }

    mutating func escapeAttributeValue(_ value: String) {
        write(escaping: value, quotes: true)
    }
}

extension HTML.Context {

    mutating func write(utf8 string: String) {
        var string = string
        string.withUTF8 { utf8 in
            unsafe write(utf8: utf8)
        }
    }

    private mutating func write(utf8: UnsafeBufferPointer<UInt8>) {
        guard !utf8.isEmpty else { return }
        unsafe utf8.withMemoryRebound(to: Byte.self) { rebound in
            unsafe bytes.append(contentsOf: rebound)
        }
    }

    private mutating func write(escaping string: String, quotes: Bool) {
        var string = string
        string.withUTF8 { utf8 in
            let raw = UnsafeRawBufferPointer(utf8)
            let count = utf8.count
            var written = 0
            var index = 0
            while index < count {
                let entity: [Byte]
                switch unsafe raw[index] {
                case 0x26: entity = .html.ampersand
                case 0x3C: entity = .html.lt
                case 0x3E: entity = .html.gt
                case 0x22 where quotes: entity = .html.doubleQuotationMark
                case 0x27 where quotes: entity = .html.apostrophe

                default:
                    index += 1
                    continue
                }
                unsafe write(utf8: UnsafeBufferPointer(rebasing: utf8[written..<index]))
                bytes.append(contentsOf: entity)
                index += 1
                written = index
            }
            unsafe write(utf8: UnsafeBufferPointer(rebasing: utf8[written..<count]))
        }
    }
}

extension HTML.Context {

    public static func tagName(forBlock role: Renderer.Document.Semantic.Block?) -> String {
        switch role {
        case .heading(let level): "h\(level)"
        case .paragraph: "p"
        case .blockquote: "blockquote"
        case .section: "section"
        case .pre: "pre"
        case .table: "table"
        case .row: "tr"
        case .cell(header: true): "th"
        case .cell(header: false): "td"
        case nil: "div"
        }
    }

    public static func tagName(forInline role: Renderer.Document.Semantic.Inline?) -> String {
        switch role {
        case .emphasis: "em"
        case .strong: "strong"
        case .code: "code"
        case nil: "span"
        }
    }
}

extension HTML.Context {
    public mutating func set(attribute name: String, _ value: String?) {
        guard let value else { return }
        if name == "class", let existing = attributes[name], !existing.isEmpty {
            attributes[name] = value.isEmpty ? existing : existing + " " + value
        } else {
            attributes[name] = value
        }
    }

    public mutating func add(`class` name: String) {
        if let existing = attributes["class"] {
            attributes["class"] = existing + " " + name
        } else {
            attributes["class"] = name
        }
    }

    public static func _pushAttributes(_ context: inout Self) {
        context.stateStack.append(
            State(
                tag: "",
                isVoid: false,
                isBlock: false,
                isPreElement: false,
                savedAttributes: context.attributes,
                savedIndentation: context.currentIndentation
            )
        )
    }

    public static func _popAttributes(_ context: inout Self) {
        guard let state = context.stateStack.popLast() else { return }
        context.attributes = state.savedAttributes
    }

    public mutating func write(raw bytes: [Byte]) {
        self.bytes.append(contentsOf: bytes)
    }

    static func _pushElement(
        _ context: inout Self,
        tagName: String,
        isBlock: Bool,
        isVoid: Bool,
        isPreElement: Bool
    ) {
        let isPrettyPrinting = !context.configuration.newline.isEmpty
        let htmlIsBlock = isPrettyPrinting && isBlock

        if htmlIsBlock {
            if !context.isAtStart {
                context.bytes.append(contentsOf: context.configuration.newline)
            }
            context.bytes.append(contentsOf: context.currentIndentation)
        }

        context.writeOpeningTag(tagName)

        let savedAttributes = context.attributes
        let savedIndentation = context.currentIndentation
        context.attributes.removeAll()

        if isVoid {

            context.stateStack.append(
                State(
                    tag: tagName,
                    isVoid: true,
                    isBlock: isBlock,
                    isPreElement: isPreElement,
                    savedAttributes: savedAttributes,
                    savedIndentation: savedIndentation
                )
            )
            return
        }

        if htmlIsBlock && !isPreElement {
            context.currentIndentation += context.configuration.indentation
        }

        context.stateStack.append(
            State(
                tag: tagName,
                isVoid: false,
                isBlock: isBlock,
                isPreElement: isPreElement,
                savedAttributes: savedAttributes,
                savedIndentation: savedIndentation
            )
        )
    }

    static func _popElement(_ context: inout Self, isBlock: Bool) {
        guard let state = context.stateStack.popLast() else { return }

        context.attributes = state.savedAttributes
        context.currentIndentation = state.savedIndentation

        if state.isVoid { return }

        let isPrettyPrinting = !context.configuration.newline.isEmpty
        if isPrettyPrinting && state.isBlock && !state.isPreElement {
            context.bytes.append(contentsOf: context.configuration.newline)
            context.bytes.append(contentsOf: context.currentIndentation)
        }
        context.writeClosingTag(state.tag)
    }

    public mutating func register(
        style declaration: String,
        atRule: String?,
        selector: String?,
        pseudo: String?
    ) -> String? {
        let style = HTML.Style.Rule(
            declaration: declaration,
            atRule: atRule.map { HTML.Style.Rule.At(rawValue: $0) },
            selector: selector.map { HTML.Selector(rawValue: $0) },
            pseudo: pseudo.map { HTML.Pseudo(rawValue: $0) }
        )
        return register(style)
    }
}

extension HTML.Context {

    public mutating func register(
        _ style: HTML.Style.Rule
    ) -> String {
        if let existing = styles[style] {
            return existing
        }
        let className = "\(scope)\(style.propertyName)-\(styleCounter)"
        styleCounter += 1
        styles[style] = className
        return className
    }
}

extension HTML.Context {

    public func stylesheet(baseIndentation: [Byte] = []) -> ContiguousArray<Byte> {
        stylesheet(from: 0, baseIndentation: baseIndentation)
    }

    func stylesheet(from first: Int, baseIndentation: [Byte]) -> ContiguousArray<Byte> {

        var index = 0
        var grouped: [HTML.Style.Rule.At?: [(style: HTML.Style.Rule, className: String)]] = [:]
        var groupOrder: [HTML.Style.Rule.At?] = []
        styles.forEach { style, className in
            defer { index += 1 }
            guard index >= first else { return }
            if grouped[style.enclosing] == nil {
                groupOrder.append(style.enclosing)
            }
            grouped[style.enclosing, default: []].append((style, className))
        }

        var sheet = ContiguousArray<Byte>()
        let sortedGroups =
            groupOrder
            .compactMap { key in grouped[key].map { (key: key, value: $0) } }
            .sorted(by: { $0.key == nil ? $1.key != nil : false })

        for (atRule, stylesForAtRule) in sortedGroups {
            if let atRule {
                sheet.append(contentsOf: configuration.newline)
                sheet.append(contentsOf: baseIndentation)
                sheet.append(contentsOf: atRule.description.utf8.lazy.map(Byte.init(bitPattern:)))
                sheet.append(.ascii.leftBrace)
            }

            for (style, className) in stylesForAtRule {
                var selector = ""
                if let pre = style.selector.map(String.init) {
                    selector.append(pre)
                    selector.append(" ")
                }
                selector.append(".")
                selector.append(className)
                if let pseudo = style.pseudo.map(String.init) {
                    selector.append(pseudo)
                }

                sheet.append(contentsOf: configuration.newline)
                sheet.append(contentsOf: baseIndentation)
                if atRule != nil {
                    sheet.append(contentsOf: configuration.indentation)
                }
                sheet.append(contentsOf: selector.utf8.lazy.map(Byte.init(bitPattern:)))
                sheet.append(.ascii.leftBrace)
                sheet.append(contentsOf: style.declaration.utf8.lazy.map(Byte.init(bitPattern:)))
                if configuration.forceImportant {
                    sheet.append(
                        contentsOf: [.ascii.space] + .html.important
                    )
                }
                sheet.append(.ascii.rightBrace)
            }

            if atRule != nil {
                sheet.append(contentsOf: configuration.newline)
                sheet.append(contentsOf: baseIndentation)
                sheet.append(.ascii.rightBrace)
            }
        }
        return sheet
    }

    public var stylesheet: String {
        String(decoding: stylesheet(baseIndentation: []), as: UTF8.self)
    }
}

extension HTML.Context {

    mutating func writeStart(head: borrowing Self, margin: [Byte]) {
        let indent = configuration.indentation
        let newline = configuration.newline

        bytes.append(contentsOf: [Byte].html.tag.doctype)

        bytes.append(contentsOf: newline)
        bytes.append(contentsOf: [Byte].html.tag.open)

        bytes.append(contentsOf: newline)
        bytes.append(contentsOf: indent)
        bytes.append(contentsOf: [Byte].html.tag.open("head"))

        if head.bytes.starts(with: margin) {
            bytes.append(contentsOf: newline)
        }
        bytes.append(contentsOf: head.bytes)

        let stylesheet = head.stylesheet(baseIndentation: margin + indent)
        if !head.styles.isEmpty {
            bytes.append(contentsOf: newline)
            bytes.append(contentsOf: indent)
            bytes.append(contentsOf: indent)
            bytes.append(contentsOf: [Byte].html.tag.open("style"))
            bytes.append(contentsOf: stylesheet)
            bytes.append(contentsOf: newline)
            bytes.append(contentsOf: indent)
            bytes.append(contentsOf: indent)
            bytes.append(contentsOf: [Byte].html.tag.close("style"))
        }

        bytes.append(contentsOf: newline)
        bytes.append(contentsOf: indent)
        bytes.append(contentsOf: [Byte].html.tag.close("head"))

        bytes.append(contentsOf: newline)
        bytes.append(contentsOf: indent)
        bytes.append(contentsOf: [Byte].html.tag.open("body"))
    }

    mutating func write(body: ContiguousArray<Byte>, margin: [Byte]) {
        if body.starts(with: margin) {
            bytes.append(contentsOf: configuration.newline)
        }
        bytes.append(contentsOf: body)
    }

    mutating func writeEnd() {
        bytes.append(contentsOf: configuration.newline)
        bytes.append(contentsOf: configuration.indentation)
        bytes.append(contentsOf: [Byte].html.tag.close("body"))

        bytes.append(contentsOf: configuration.newline)
        bytes.append(contentsOf: [Byte].html.tag.close)
    }
}

extension HTML {
    static let important: [Byte] = [
        .ascii.exclamationPoint,
        .ascii.i,
        .ascii.m,
        .ascii.p,
        .ascii.o,
        .ascii.r,
        .ascii.t,
        .ascii.a,
        .ascii.n,
        .ascii.t,
    ]
}

extension HTML.Context {

    public typealias Styles = __DictionaryOrdered<
        Buffer<Hash.Indexed<Buffer<Storage<Memory.Allocator<Memory.Heap>>.Contiguous<__DictionaryEntry<HTML.Style.Rule, String>>>.Linear>>.Shared
    >
}
