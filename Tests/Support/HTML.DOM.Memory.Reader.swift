#if Memory
    public import HTML_DOM

    extension WHATWG.HTML.DOM.Memory {

        public struct Reader {

            let bytes: [Byte]

            var at: Int

            public init(_ bytes: [Byte]) {
                self.bytes = bytes
                self.at = 0
            }
        }
    }

    extension WHATWG.HTML.DOM.Memory.Reader {

        public mutating func byte() -> Byte {
            defer { at += 1 }
            return bytes[at]
        }

        public mutating func operation() -> WHATWG.HTML.DOM.Operation? {
            guard at < bytes.count else { return nil }
            return WHATWG.HTML.DOM.Operation(byte())
        }

        public mutating func int() -> Int32 {
            defer { at += 4 }
            var value: UInt32 = 0
            for (shift, byte) in zip(stride(from: 0, to: 32, by: 8), bytes[at..<(at + 4)]) {
                value |= UInt32(UInt8(bitPattern: byte)) << UInt32(shift)
            }
            return Int32(bitPattern: value)
        }

        public mutating func string() -> String {
            let count = Int(int())
            defer { at += count }
            return String(decoding: bytes[at..<(at + count)].map { UInt8(bitPattern: $0) }, as: UTF8.self)
        }
    }
#endif
