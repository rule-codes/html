import ASCII
public import Renderer
public import Renderer_Document
public import WHATWG_HTML

extension HTML.Tag {

    public struct Element<Content> {

        public let name: String

        public let isBlock: Bool

        public let isVoid: Bool

        let isPreElement: Bool

        public let content: Content?
    }
}

extension HTML.Tag.Element where Content: HTML.View {

    private static func elementType(for tag: String) -> (any WHATWG.HTML.Element.Type)? {
        switch tag {
        case "base": return WHATWG.HTML.Base.Element.self

        case "meta": return WHATWG.HTML.Meta.Element.self
        case "link": return WHATWG.HTML.Link.Element.self

        case "hr": return WHATWG.HTML.ThematicBreak.Element.self

        case "a": return WHATWG.HTML.Anchor.Element.self
        case "em": return WHATWG.HTML.Emphasis.Element.self
        case "strong": return WHATWG.HTML.StrongImportance.Element.self
        case "small": return WHATWG.HTML.Small.Element.self
        case "s": return WHATWG.HTML.Strikethrough.Element.self
        case "cite": return WHATWG.HTML.Cite.Element.self
        case "q": return WHATWG.HTML.InlineQuotation.Element.self
        case "dfn": return WHATWG.HTML.Definition.Element.self
        case "abbr": return WHATWG.HTML.Abbreviation.Element.self
        case "ruby": return WHATWG.HTML.Ruby.Element.self
        case "data": return WHATWG.HTML.Data.Element.self
        case "time": return WHATWG.HTML.Time.Element.self
        case "code": return WHATWG.HTML.Code.Element.self
        case "var": return WHATWG.HTML.Variable.Element.self
        case "samp": return WHATWG.HTML.Samp.Element.self
        case "kbd": return WHATWG.HTML.KeyboardInput.Element.self
        case "sub": return WHATWG.HTML.Subscript.Element.self
        case "sup": return WHATWG.HTML.Superscript.Element.self
        case "i": return WHATWG.HTML.IdiomaticText.Element.self
        case "b": return WHATWG.HTML.B.Element.self
        case "u": return WHATWG.HTML.UnarticulatedAnnotation.Element.self
        case "bdi": return WHATWG.HTML.BidirectionalIsolate.Element.self
        case "bdo": return WHATWG.HTML.BidirectionalTextOverride.Element.self
        case "span": return WHATWG.HTML.ContentSpan.Element.self
        case "br": return WHATWG.HTML.BR.Element.self
        case "wbr": return WHATWG.HTML.LineBreakOpportunity.Element.self
        case "mark": return WHATWG.HTML.Mark.Element.self

        case "ins": return WHATWG.HTML.InsertedText.Element.self
        case "del": return WHATWG.HTML.Del.Element.self

        case "picture": return WHATWG.HTML.Picture.Element.self
        case "source": return WHATWG.HTML.Source.Element.self
        case "img": return WHATWG.HTML.Image.Element.self
        case "iframe": return WHATWG.HTML.InlineFrame.Element.self
        case "embed": return WHATWG.HTML.Embed.Element.self
        case "object": return WHATWG.HTML.ExternalObject.Element.self
        case "video": return WHATWG.HTML.Video.Element.self
        case "audio": return WHATWG.HTML.Audio.Element.self
        case "track": return WHATWG.HTML.Track.Element.self
        case "map": return WHATWG.HTML.Map.Element.self
        case "area": return WHATWG.HTML.Area.Element.self
        case "canvas": return WHATWG.HTML.Canvas.Element.self

        case "col": return WHATWG.HTML.TableColumn.Element.self

        case "label": return WHATWG.HTML.Label.Element.self
        case "input": return WHATWG.HTML.Input.Element.self
        case "button": return WHATWG.HTML.Button.Element.self
        case "select": return WHATWG.HTML.Select.Element.self
        case "datalist": return WHATWG.HTML.DataList.Element.self
        case "textarea": return WHATWG.HTML.Textarea.Element.self
        case "output": return WHATWG.HTML.Output.Element.self
        case "progress": return WHATWG.HTML.ProgressIndicator.Element.self
        case "meter": return WHATWG.HTML.Meter.Element.self

        case "script": return WHATWG.HTML.Script.Element.self
        case "noscript": return WHATWG.HTML.Noscript.Element.self
        case "template": return WHATWG.HTML.ContentTemplate.Element.self
        case "slot": return WHATWG.HTML.WebComponentSlot.Element.self

        case "frame": return WHATWG.HTML.Frame.Element.self
        default: return nil
        }
    }

    public init<Tag: WHATWG.HTML.Element>(
        for tagType: Tag.Type,
        @HTML.Builder content: () -> Content? = { Never?.none }
    ) {
        self.name = Tag.tag
        self.isBlock = !Tag.categories.contains(.phrasing)
        self.isVoid = Tag.content.model == .nothing
        self.isPreElement = Tag.tag == "pre"
        self.content = content()
    }

    public init(
        tag: String,
        @HTML.Builder content: () -> Content? = { Never?.none }
    ) {
        if let elementType = Self.elementType(for: tag) {
            self.isBlock = !elementType.categories.contains(
                WHATWG.HTML.Content.Category.phrasing
            )
            self.isVoid = elementType.content.model == WHATWG.HTML.Content.Model.nothing
        } else {
            self.isBlock = true
            self.isVoid = tag == "param"
        }
        self.name = tag
        self.isPreElement = tag == "pre"
        self.content = content()
    }
}

extension HTML.Tag.Element: Renderer.Document.View where Content: HTML.View, Content: Copyable {
    public typealias Body = Never

    public static func _render(
        _ view: borrowing Self,
        context: inout Renderer.Document.Context
    ) {
        context.open(
            push: .element(
                tagName: view.name,
                isBlock: view.isBlock,
                isVoid: view.isVoid,
                isPreElement: view.isPreElement
            ),
            pop: .element(isBlock: view.isBlock)
        )

        if !view.isVoid, let content = view.content {
            Content._render(content, context: &context)
        }
    }
}

extension HTML.Tag.Element: HTML.View where Content: HTML.View {}

extension HTML.Tag.Element: Sendable where Content: Sendable {}

extension HTML.Tag.Element: Swift.Equatable where Content: Swift.Equatable {}
extension HTML.Tag.Element: Swift.Hashable where Content: Swift.Hashable {}
