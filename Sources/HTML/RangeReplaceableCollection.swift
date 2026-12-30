import Buffer_Linear
import Buffer_Sharing
public import Byte
import Dictionary_Ordered
import Ownership
import Renderer
import Renderer_Document
import WHATWG_HTML
import Hash_Table_Indexed

extension RangeReplaceableCollection<Byte> {

    public init<View: HTML.View>(
        _ view: View,
        configuration: HTML.Render.Configuration? = nil
    ) {
        let state = Ownership.Mutable(HTML.Context(configuration ?? .current))
        var context = Renderer.Document.Context.html(state: state)
        context.render(view)
        self.init(state.value.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    public init<View: HTML.View>(
        _ view: View,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        let state = Ownership.Mutable(HTML.Context(configuration ?? .current))
        var context = Renderer.Document.Context.html(state: state)
        context.render(view)
        self.init(state.value.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<Document: HTML.Document.`Protocol`>(
        _ document: Document,
        configuration: HTML.Render.Configuration? = nil
    ) {
        var context = HTML.Context(configuration ?? .current)
        Document._renderHTMLDocument(document, context: &context)
        self.init(context.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    @inlinable
    public init<Document: HTML.Document.`Protocol`>(
        _ document: Document,
        configuration: HTML.Render.Configuration? = nil
    ) async {
        var context = HTML.Context(configuration ?? .current)
        Document._renderHTMLDocument(document, context: &context)
        self.init(context.bytes)
    }
}

extension RangeReplaceableCollection<Byte> {

    public init<View: HTML.View>(
        fragment view: View,
        scope: String,
        configuration: HTML.Render.Configuration? = nil
    ) {
        var initial = HTML.Context(configuration ?? .current)
        initial.scope = scope + "-"
        let state = Ownership.Mutable(initial)
        var context = Renderer.Document.Context.html(state: state)
        context.render(view)
        var bytes = ContiguousArray<Byte>()
        if !state.value.styles.isEmpty {
            bytes.append(contentsOf: [Byte].html.tag.open("style"))
            bytes.append(contentsOf: state.value.stylesheet())
            bytes.append(contentsOf: state.value.configuration.newline)
            bytes.append(contentsOf: [Byte].html.tag.close("style"))
            bytes.append(contentsOf: state.value.configuration.newline)
        }
        bytes.append(contentsOf: state.value.bytes)
        self.init(bytes)
    }
}
