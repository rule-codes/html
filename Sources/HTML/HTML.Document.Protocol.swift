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
        let margin = configuration.indentation + configuration.indentation

        let bodyState = Ownership.Mutable(HTML.Context(configuration))
        bodyState.value.currentIndentation = margin
        var bodyRenderCtx = Renderer.Document.Context.html(state: bodyState)
        bodyRenderCtx.render(html.body)
        let bodyBytes = bodyState.value.bytes

        bodyState.value.bytes = ContiguousArray<Byte>()
        bodyState.value.currentIndentation = margin
        var headRenderCtx = Renderer.Document.Context.html(state: bodyState)
        headRenderCtx.render(html.head)
        bodyState.value.styles.forEach { key, value in
            context.styles[key] = value
        }

        context.writeStart(head: bodyState.value, margin: margin)
        context.write(body: bodyBytes, margin: margin)
        context.writeEnd()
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
