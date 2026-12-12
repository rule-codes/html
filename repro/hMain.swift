import A
import B
import C
func test() {
    let d = Document(Div()({ Tag<String>() }), Tuple<Tag<String>, meta>(Tag<String>(), meta()))
    _ = d
}
