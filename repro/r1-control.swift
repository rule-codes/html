public enum NS { public enum Inner {} }
extension NS.Inner {
    public protocol P { func f() }
    public struct S: P { public init() {}; public func f() {} }
}
struct T {
    typealias Inner = NS.Inner
    static func run() {
        let v: any NS.Inner.P = Inner.S()
        v.f()
    }
}
