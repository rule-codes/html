import M0
import M1
import M2
import M3
func test() {
    let d = Document(Div()({ Tag<Int>() }), Tuple<Tag<String>, NS.meta>(Tag<String>(), NS.meta()))
    print(d)
}
