import A
import B
import C
func test() {
    let d = Document(Div()({ Tag<String>() }), Tuple<Tag<String>, Tag<Meta>>(Tag<String>(), Tag<Meta>()))
    _ = d
}
