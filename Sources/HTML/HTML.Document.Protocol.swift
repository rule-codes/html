import Buffer
import Buffer_Linear
import Buffer_Sharing
public import Byte
import Dictionary_Ordered
import Hash_Table
import Hash_Table_Indexed
import Memory
import Ownership
import Renderer
import Renderer_Document
import Storage
import WHATWG_HTML

extension HTML {

    public protocol __DocumentProtocol: HTML.View {
        associatedtype Head: HTML.View

        @HTML.Builder
        var head: Head { get }
    }
}

extension HTML.__DocumentProtocol {

    public static func _render(
        _ html: borrowing Self,
        context: inout Renderer.Document.Context
    ) {
        context.render(html.head)
        context.render(html.body)
    }

    public static func _renderHTMLDocument(
        _ html: borrowing Self,
        context: inout HTML.Context
    ) {
        let configuration = context.configuration
        let indent = configuration.indentation

        let bodyState = Ownership.Mutable(HTML.Context(configuration))
        bodyState.value.currentIndentation = indent + indent
        var bodyRenderCtx = Renderer.Document.Context.html(state: bodyState)
        bodyRenderCtx.render(html.body)
        let bodyBytes = bodyState.value.bytes

        let newline = configuration.newline

        let contentIndent = indent + indent

        context.bytes.append(contentsOf: [Byte].html.tag.doctype)

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: [Byte].html.tag.open)

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: indent)
        context.bytes.append(contentsOf: [Byte].html.tag.open("head"))

        bodyState.value.bytes = ContiguousArray<Byte>()
        bodyState.value.currentIndentation = indent + indent
        var headRenderCtx = Renderer.Document.Context.html(state: bodyState)
        headRenderCtx.render(html.head)
        let headBytes = bodyState.value.bytes
        if headBytes.starts(with: contentIndent) {
            context.bytes.append(contentsOf: newline)
        }
        context.bytes.append(contentsOf: headBytes)
        bodyState.value.styles.forEach { key, value in
            context.styles[key] = value
        }

        let styleContentIndent = indent + indent + indent
        let stylesheetBytes = bodyState.value.stylesheet(baseIndentation: styleContentIndent)
        if !bodyState.value.styles.isEmpty {
            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.open("style"))
            context.bytes.append(contentsOf: stylesheetBytes)
            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.close("style"))
        }

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: indent)
        context.bytes.append(contentsOf: [Byte].html.tag.close("head"))

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: indent)
        context.bytes.append(contentsOf: [Byte].html.tag.open("body"))

        if bodyBytes.starts(with: contentIndent) {
            context.bytes.append(contentsOf: newline)
        }
        context.bytes.append(contentsOf: bodyBytes)

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: indent)
        context.bytes.append(contentsOf: [Byte].html.tag.close("body"))

        context.bytes.append(contentsOf: newline)
        context.bytes.append(contentsOf: [Byte].html.tag.close)
    }
}

extension HTML.__DocumentProtocol {

    @inlinable
    public func bytes(
        configuration: HTML.Render.Configuration? = nil
    ) async -> [Byte] {
        await [Byte](self, configuration: configuration)
    }

    @inlinable
    public func string(
        configuration: HTML.Render.Configuration? = nil
    ) async -> String {
        await String(self, configuration: configuration)
    }
}
