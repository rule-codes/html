public protocol View {}
public struct Tag<C>: View { public init() {} }
public enum Meta { public typealias Element = Tag<Meta> }
public typealias meta = Meta.Element
public struct Tuple<each T: View>: View { public init(_ t: repeat each T) {} }
public struct Document<Body: View, Head: View>: View { public init(_ b: Body, _ h: Head) {} }
public struct Div { public init() {}; public func callAsFunction<T: View>(_ c: () -> T) -> some View { c() } }
func test() {
    let d = Document(Div()({ Tag<String>() }), Tuple<Tag<String>, meta>(Tag<String>(), meta()))
    _ = d
}
