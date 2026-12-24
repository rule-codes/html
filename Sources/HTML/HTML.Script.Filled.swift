public import IETF_RFC_8259
import WHATWG_HTML

extension HTML.Script {
    public struct Filled: HTML.View {
        @usableFromInline let element: WHATWG.HTML.Script.Element
        @usableFromInline let text: WHATWG.HTML.Script.Text

        @usableFromInline
        init(element: WHATWG.HTML.Script.Element, text: WHATWG.HTML.Script.Text) {
            self.element = element
            self.text = text
        }
    }
}

extension WHATWG.HTML.Script.Element {
    public func callAsFunction(
        _ script: () -> WHATWG.HTML.Script.Text = { .empty }
    ) -> HTML.Script.Filled {
        HTML.Script.Filled(element: self, text: script())
    }

    public func callAsFunction(
        json value: IETF.RFC.`8259`.Value
    ) -> HTML.Script.Filled {
        HTML.Script.Filled(element: self, text: WHATWG.HTML.Script.Text(json: value))
    }
}

extension WHATWG.HTML.Script.Text {
    public init(json value: IETF.RFC.`8259`.Value) {
        let encoded = IETF.RFC.`8259`.Encode.encode(value)
        var lessThan = 0
        for byte in encoded where byte == 0x3C {
            lessThan += 1
        }
        let text: String
        if lessThan == 0 {
            text = String(decoding: encoded, as: UTF8.self)
        } else {
            let escape: [UInt8] = [0x5C, 0x75, 0x30, 0x30, 0x33, 0x43]
            var bytes: [UInt8] = []
            bytes.reserveCapacity(encoded.count - lessThan + lessThan * escape.count)
            for byte in encoded {
                if byte == 0x3C {
                    bytes.append(contentsOf: escape)
                } else {
                    bytes.append(byte)
                }
            }
            text = String(decoding: bytes, as: UTF8.self)
        }
        do {
            self = try Self(validating: text)
        } catch {
            preconditionFailure("JSON text without a less-than sign meets the script restriction")
        }
    }
}

extension HTML.Script.Filled {
    public var body: some HTML.View {
        HTML.Tag.Element(for: WHATWG.HTML.Script.Element.self) {
            if text == .empty { HTML.Empty() } else { HTML.Raw(text.description) }
        }
        .src(element.src)
        .`async`(element.`async`)
        .`defer`(element.`defer`)
        .type(element.type)
        .integrity(element.integrity)
        .referrerPolicy(element.referrerpolicy)
        .nomodule(element.nomodule)
        .fetchPriority(element.fetchpriority)
        .blocking(element.blocking)
        .crossorigin(element.crossorigin)
        .nonce(element.nonce)
        .attributionSrc(element.attributionsrc)
    }
}

extension WHATWG.HTML.Script.Element: HTML.View, @retroactive Renderer.Document.View {
    public var body: some HTML.View {
        callAsFunction()
    }
}

extension HTML.Script.Filled: Swift.Sendable {}
extension HTML.Script.Filled: Swift.Equatable {}
extension HTML.Script.Filled: Swift.Hashable {}
