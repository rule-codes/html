import M0
public protocol View {}
public struct Tag<C>: View { public init() {} }
extension Tuple: View where repeat each T: View {}
public struct Document<Body: View, Head: View> { public init(_ b: Body, _ h: Head) {} }
public struct Div { public init() {}; public func callAsFunction<T: View>(_ c: () -> T) -> some View { c() } }
