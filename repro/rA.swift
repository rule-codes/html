public enum Rule { public enum CI { public enum Validation {} } }
extension Rule.CI.Validation {
    public struct Defect: Error { public init() {} }
    public protocol Validator: Sendable {
        var rules: [String] { get }
        func findings(in subject: String) throws(Defect) -> [String]
    }
    public struct Corpus { public init() {} }
    public struct Readme: Validator {
        public init() {}
        public var rules: [String] { [] }
        public func findings(in subject: String) throws(Defect) -> [String] { [] }
    }
}
