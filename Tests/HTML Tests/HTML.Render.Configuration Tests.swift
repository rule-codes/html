import ASCII
import Byte
import HTML
import HTML_Test_Support
import Testing
import WHATWG_HTML

@Suite struct `HTML.Render.Configuration Tests` {
    @Test func `the presets differ in layout, importance and capacity`() {
        let presets: [HTML.Render.Configuration] = [.default, .pretty, .email, .optimized, .current]
        let layout = presets.map { "\($0.forceImportant) \($0.indentation.count) \($0.newline.count) \($0.reservedCapacity)" }
        #expect(layout == ["false 0 0 1024", "false 2 1 2048", "true 1 1 2048", "false 0 0 4096", "false 0 0 1024"])
    }

    @Test func `the current configuration is the default outside a binding`() {
        #expect(HTML.Render.Configuration.current.reservedCapacity == 1024)
    }

    @Test func `a configuration keeps what it was given`() {
        let configuration = HTML.Render.Configuration(forceImportant: true, indentation: [.ascii.htab], newline: [.ascii.cr, .ascii.lf], reservedCapacity: 8192)
        #expect(configuration.forceImportant)
        #expect(configuration.indentation == [.ascii.htab] as [Byte])
        #expect(configuration.newline == [.ascii.cr, .ascii.lf] as [Byte])
        #expect(configuration.reservedCapacity == 8192)
    }

    @Test func `the layout presets use two spaces and line feeds`() {
        #expect(HTML.Render.Configuration.pretty.indentation == [.ascii.space, .ascii.space] as [Byte])
        #expect(HTML.Render.Configuration.email.newline == [.ascii.lf] as [Byte])
    }

    @Test func `a bound configuration rules the rendering inside the binding`() throws {
        let view = HTML.Document { tag("div") { "x" }.inline(style: "color", "red") }
        let inside = try HTML.Render.Configuration.$current.withValue(.email) { () throws(HTML.Render.Configuration.Error) in
            try String(view)
        }
        let outside = try String(view)
        #expect(
            inside == """
                <!doctype html>
                <html>
                 <head>
                  <style>
                   .color-0{color:red !important}
                  </style>
                 </head>
                 <body>
                  <div class="color-0">x
                  </div>
                 </body>
                </html>
                """
        )
        #expect(outside == #"<!doctype html><html><head><style>.color-0{color:red}</style></head><body><div class="color-0">x</div></body></html>"#)
    }

    @Test func `concurrent bindings do not see each other`() async {
        let flags = await withTaskGroup(of: Bool.self) { group in
            for configuration in [HTML.Render.Configuration.email, .default] {
                group.addTask {
                    HTML.Render.Configuration.$current.withValue(configuration) {
                        HTML.Render.Configuration.current.forceImportant
                    }
                }
            }
            return await group.reduce(into: [Bool]()) { $0.append($1) }
        }
        #expect(flags.count(where: { $0 }) == 1)
        #expect(flags.count == 2)
    }
}
