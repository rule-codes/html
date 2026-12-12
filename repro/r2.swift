enum NS { protocol P {} }
struct X: NS.P {}
typealias A = NS
func run() { let v: any A.P = X(); _ = v }
