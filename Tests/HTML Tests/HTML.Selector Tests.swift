import HTML
import Testing
import WHATWG_HTML

@Suite struct `HTML.Selector Tests` {
    @Test func `a literal or a raw value names the selector`() {
        let all: [HTML.Selector] = [
            HTML.Selector(rawValue: "div"),
            "span" as HTML.Selector,
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                div
                span
                """
        )
    }

    @Test func `combinators join two selectors`() {
        let all: [HTML.Selector] = [
            HTML.Selector("span").descendant(of: "div"),
            HTML.Selector("p").child(of: "div"),
            HTML.Selector("p").adjacent(to: "h1"),
            HTML.Selector("li").sibling(of: "li"),
            HTML.Selector("td").column(of: "col"),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                div span
                div > p
                h1 + p
                li ~ li
                col || td
                """
        )
    }

    @Test func `chained combinators read from the outside in`() {
        let all: [HTML.Selector] = [
            HTML.Selector("p").adjacent(to: "h1").child(of: "div"),
            HTML.Selector("a").descendant(of: HTML.Selector("li").descendant(of: "nav")),
            HTML.Selector("tr").sibling(of: HTML.Selector("tr").child(of: HTML.Selector("tbody").child(of: "table"))),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                div > h1 + p
                nav li a
                table > tbody > tr ~ tr
                """
        )
    }

    @Test func `a list names each selector`() {
        let all: [HTML.Selector] = [
            HTML.Selector("h1").or("h2"),
            HTML.Selector("h1").or("h2", "h3"),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                h1, h2
                h1, h2, h3
                """
        )
    }

    @Test func `and adds a part to the same element`() {
        let all: [HTML.Selector] = [
            HTML.Selector("div").and(.class("header")),
            HTML.Selector("div").and(class: "card").and(id: "header").and(attribute: "role", equals: "banner"),
            HTML.Selector("a").and(pseudo: .hover),
            HTML.Selector.input(.text).and(pseudo: .not(.disabled)).and(pseudo: .focus),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                div.header
                div.card#header[role="banner"]
                a:hover
                input[type="text"]:not(:disabled):focus
                """
        )
    }

    @Test func `attribute selectors state how the value matches`() {
        let all: [HTML.Selector] = [
            HTML.Selector.hasAttribute("disabled"),
            HTML.Selector.attribute("type", equals: "submit"),
            HTML.Selector.attribute("class", containsWord: "active"),
            HTML.Selector.attribute("href", startsWith: "https"),
            HTML.Selector.attribute("src", endsWith: ".jpg"),
            HTML.Selector.attribute("title", contains: "example"),
            HTML.Selector.attribute("lang", startsWithOrHyphen: "en"),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                [disabled]
                [type="submit"]
                [class~="active"]
                [href^="https"]
                [src$=".jpg"]
                [title*="example"]
                [lang|="en"]
                """
        )
    }

    @Test func `class, id and input type selectors`() {
        let all: [HTML.Selector] = [
            HTML.Selector.class("header"),
            HTML.Selector.id("main"),
            HTML.Selector.input(type: "email"),
            HTML.Selector.input(.text),
            HTML.Selector.input(.password),
            HTML.Selector.input(.email),
            HTML.Selector.input(.submit),
            HTML.Selector.input(.checkbox),
            HTML.Selector.input(.radio),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                .header
                #main
                input[type="email"]
                input[type="text"]
                input[type="password"]
                input[type="email"]
                input[type="submit"]
                input[type="checkbox"]
                input[type="radio"]
                """
        )
    }

    @Test func `the universal selector and namespaces`() {
        let all: [HTML.Selector] = [
            HTML.Selector.universal,
            HTML.Selector("circle").namespace("svg"),
            HTML.Selector.namespace("svg", element: "circle"),
        ]
        let text = all.map(\.rawValue).joined(separator: "\n")
        #expect(
            text == """
                *
                svg|circle
                svg|circle
                """
        )
    }
}
