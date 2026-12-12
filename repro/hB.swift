public protocol View {}
public struct Tag<C>: View { public init() {} }
public enum Meta { public typealias Element = Tag<Meta> }
public struct Document<Body: View, Head: View>: View { public init(_ b: Body, _ h: Head) {} }
public struct Div { public init() {}; public func callAsFunction<T: View>(_ c: () -> T) -> some View { c() } }
