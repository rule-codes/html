import ASCII
public import Byte
public import Cardinal
import Renderer
import WHATWG_HTML

extension HTML.Render {

    public struct Configuration: Sendable {

        public let forceImportant: Bool

        public let indentation: [Byte]

        public let newline: [Byte]

        public let reservedCapacity: Int

        public init(
            forceImportant: Bool,
            indentation: [Byte],
            newline: [Byte],
            reservedCapacity: Cardinal
        ) {
            self.forceImportant = forceImportant
            self.indentation = indentation
            self.newline = newline
            self.reservedCapacity = Int(clamping: reservedCapacity)
        }
    }
}

extension HTML.Render.Configuration {

    public static let `default` = Self(
        forceImportant: false,
        indentation: [],
        newline: [],
        reservedCapacity: 1024
    )

    public static let pretty = Self(
        forceImportant: false,
        indentation: [.ascii.space, .ascii.space],
        newline: [.ascii.lf],
        reservedCapacity: 2048
    )

    public static let email = Self(
        forceImportant: true,
        indentation: [.ascii.space],
        newline: [.ascii.lf],
        reservedCapacity: 2048
    )

    public static let optimized = Self(
        forceImportant: false,
        indentation: [],
        newline: [],
        reservedCapacity: 4096
    )
}

extension HTML.Render.Configuration {

    @TaskLocal public static var current: Self = .default
}

extension HTML.Render.Configuration: Swift.Equatable {}
extension HTML.Render.Configuration: Swift.Hashable {}
