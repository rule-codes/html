import RV
extension Rule.CI.Validation.Corpus {
    struct Test {
        typealias Validation = Rule.CI.Validation
        static func run(in corpus: Validation.Corpus) throws -> [String] {
            let validator: any Validation.Validator = Validation.Readme()
            return try validator.findings(in: "x")
        }
    }
}
