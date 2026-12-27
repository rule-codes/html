import HTML
import HTML_Test_Support
import Testing
import WHATWG_HTML

@Suite struct `HTML.Tag.Element Tests` {
    @Test func `an element made for a type takes its name and shape from it`() {
        let element = HTML.Tag.Element(for: WHATWG.HTML.BR.Element.self) { HTML.Empty() }
        #expect(element.name == "br")
        #expect(element.isVoid)
        #expect(!element.isBlock)
    }

    @Test func `an element made for a name takes the shape of the known tag`() {
        let element = HTML.Tag.Element(tag: "wbr") { "x" }
        #expect(!element.isBlock)
        #expect(element.isVoid)
    }

    @Test func `an element made for a name has the shape of the element made for its type`() {
        expect(WHATWG.HTML.HtmlRoot.Element.self)
        expect(WHATWG.HTML.Head.Element.self)
        expect(WHATWG.HTML.Body.Element.self)
        expect(WHATWG.HTML.Title.Element.self)
        expect(WHATWG.HTML.Base.Element.self)
        expect(WHATWG.HTML.Meta.Element.self)
        expect(WHATWG.HTML.Link.Element.self)
        expect(WHATWG.HTML.Style.Element.self)
        expect(WHATWG.HTML.Article.Element.self)
        expect(WHATWG.HTML.Section.Element.self)
        expect(WHATWG.HTML.NavigationSection.Element.self)
        expect(WHATWG.HTML.Aside.Element.self)
        expect(WHATWG.HTML.Header.Element.self)
        expect(WHATWG.HTML.Footer.Element.self)
        expect(WHATWG.HTML.Address.Element.self)
        expect(WHATWG.HTML.H1.Element.self)
        expect(WHATWG.HTML.H2.Element.self)
        expect(WHATWG.HTML.H3.Element.self)
        expect(WHATWG.HTML.H4.Element.self)
        expect(WHATWG.HTML.H5.Element.self)
        expect(WHATWG.HTML.H6.Element.self)
        expect(WHATWG.HTML.HeadingGroup.Element.self)
        expect(WHATWG.HTML.Paragraph.Element.self)
        expect(WHATWG.HTML.ThematicBreak.Element.self)
        expect(WHATWG.HTML.PreformattedText.Element.self)
        expect(WHATWG.HTML.BlockQuote.Element.self)
        expect(WHATWG.HTML.OrderedList.Element.self)
        expect(WHATWG.HTML.UnorderedList.Element.self)
        expect(WHATWG.HTML.ListItem.Element.self)
        expect(WHATWG.HTML.DescriptionList.Element.self)
        expect(WHATWG.HTML.DescriptionTerm.Element.self)
        expect(WHATWG.HTML.DescriptionDetails.Element.self)
        expect(WHATWG.HTML.Figure.Element.self)
        expect(WHATWG.HTML.FigureCaption.Element.self)
        expect(WHATWG.HTML.Main.Element.self)
        expect(WHATWG.HTML.Search.Element.self)
        expect(WHATWG.HTML.ContentDivision.Element.self)
        expect(WHATWG.HTML.Anchor.Element.self)
        expect(WHATWG.HTML.Emphasis.Element.self)
        expect(WHATWG.HTML.StrongImportance.Element.self)
        expect(WHATWG.HTML.Small.Element.self)
        expect(WHATWG.HTML.Strikethrough.Element.self)
        expect(WHATWG.HTML.Cite.Element.self)
        expect(WHATWG.HTML.InlineQuotation.Element.self)
        expect(WHATWG.HTML.Definition.Element.self)
        expect(WHATWG.HTML.Abbreviation.Element.self)
        expect(WHATWG.HTML.Ruby.Element.self)
        expect(WHATWG.HTML.RubyBase.Element.self)
        expect(WHATWG.HTML.RubyText.Element.self)
        expect(WHATWG.HTML.RubyTextContainer.Element.self)
        expect(WHATWG.HTML.RubyParenthesis.Element.self)
        expect(WHATWG.HTML.Data.Element.self)
        expect(WHATWG.HTML.Time.Element.self)
        expect(WHATWG.HTML.Code.Element.self)
        expect(WHATWG.HTML.Variable.Element.self)
        expect(WHATWG.HTML.Samp.Element.self)
        expect(WHATWG.HTML.KeyboardInput.Element.self)
        expect(WHATWG.HTML.Subscript.Element.self)
        expect(WHATWG.HTML.Superscript.Element.self)
        expect(WHATWG.HTML.IdiomaticText.Element.self)
        expect(WHATWG.HTML.B.Element.self)
        expect(WHATWG.HTML.UnarticulatedAnnotation.Element.self)
        expect(WHATWG.HTML.BidirectionalIsolate.Element.self)
        expect(WHATWG.HTML.BidirectionalTextOverride.Element.self)
        expect(WHATWG.HTML.ContentSpan.Element.self)
        expect(WHATWG.HTML.BR.Element.self)
        expect(WHATWG.HTML.LineBreakOpportunity.Element.self)
        expect(WHATWG.HTML.Mark.Element.self)
        expect(WHATWG.HTML.InsertedText.Element.self)
        expect(WHATWG.HTML.Del.Element.self)
        expect(WHATWG.HTML.Picture.Element.self)
        expect(WHATWG.HTML.Source.Element.self)
        expect(WHATWG.HTML.Image.Element.self)
        expect(WHATWG.HTML.InlineFrame.Element.self)
        expect(WHATWG.HTML.Embed.Element.self)
        expect(WHATWG.HTML.ExternalObject.Element.self)
        expect(WHATWG.HTML.Video.Element.self)
        expect(WHATWG.HTML.Audio.Element.self)
        expect(WHATWG.HTML.Track.Element.self)
        expect(WHATWG.HTML.Map.Element.self)
        expect(WHATWG.HTML.Area.Element.self)
        expect(WHATWG.HTML.Canvas.Element.self)
        expect(WHATWG.HTML.FencedFrame.Element.self)
        expect(WHATWG.HTML.Table.Element.self)
        expect(WHATWG.HTML.Caption.Element.self)
        expect(WHATWG.HTML.TableColumnGroup.Element.self)
        expect(WHATWG.HTML.TableColumn.Element.self)
        expect(WHATWG.HTML.TableHead.Element.self)
        expect(WHATWG.HTML.TableBody.Element.self)
        expect(WHATWG.HTML.TableFoot.Element.self)
        expect(WHATWG.HTML.TableRow.Element.self)
        expect(WHATWG.HTML.TableHeader.Element.self)
        expect(WHATWG.HTML.TableDataCell.Element.self)
        expect(WHATWG.HTML.Form.Element.self)
        expect(WHATWG.HTML.Label.Element.self)
        expect(WHATWG.HTML.Input.Element.self)
        expect(WHATWG.HTML.Button.Element.self)
        expect(WHATWG.HTML.Select.Element.self)
        expect(WHATWG.HTML.DataList.Element.self)
        expect(WHATWG.HTML.OptionGroup.Element.self)
        expect(WHATWG.HTML.Option.Element.self)
        expect(WHATWG.HTML.Textarea.Element.self)
        expect(WHATWG.HTML.Output.Element.self)
        expect(WHATWG.HTML.ProgressIndicator.Element.self)
        expect(WHATWG.HTML.Meter.Element.self)
        expect(WHATWG.HTML.FieldSet.Element.self)
        expect(WHATWG.HTML.Legend.Element.self)
        expect(WHATWG.HTML.Details.Element.self)
        expect(WHATWG.HTML.DisclosureSummary.Element.self)
        expect(WHATWG.HTML.Dialog.Element.self)
        expect(WHATWG.HTML.Menu.Element.self)
        expect(WHATWG.HTML.Script.Element.self)
        expect(WHATWG.HTML.Noscript.Element.self)
        expect(WHATWG.HTML.ContentTemplate.Element.self)
        expect(WHATWG.HTML.WebComponentSlot.Element.self)
        expect(WHATWG.HTML.Center.Element.self)
        expect(WHATWG.HTML.TeletypeText.Element.self)
        expect(WHATWG.HTML.Frame.Element.self)
    }

    @Test func `preformatted text keeps its content on its own lines`() throws {
        let typed = HTML.Tag.Element(for: WHATWG.HTML.PreformattedText.Element.self) { tag("div") { "x" } }
        let plain = HTML.Tag.Element(for: WHATWG.HTML.ContentDivision.Element.self) { tag("div") { "x" } }
        #expect(try String(typed, configuration: .pretty) == "<pre><div>x</div></pre>")
        #expect(try String(plain, configuration: .pretty) == "<div>\n  <div>x</div>\n</div>")
    }

    @Test func `an unknown name makes a block that takes content`() throws {
        let element = HTML.Tag.Element(tag: "my-card") { "x" }
        let html = try String(element)
        #expect(element.isBlock)
        #expect(html == "<my-card>x</my-card>")
    }

    @Test func `a custom element renders its content`() throws {
        let html = try String(tag("custom-element") { "custom" })
        #expect(html == "<custom-element>custom</custom-element>")
    }

    @Test func `a void element writes no closing tag`() throws {
        let html = try String(tag("img").attribute("src", "a.png").attribute("alt", "A"))
        #expect(html == #"<img src="a.png" alt="A">"#)
        #expect(try String(tag("param").attribute("name", "a")) == #"<param name="a">"#)
    }

    @Test func `fifty levels nest and close in order`() throws {
        let html = try String(nest(50))
        #expect(
            html
                == "<i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i>deep</i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i>"
        )
    }

    @Test func `a view made of components renders each in place`() throws {
        let html = try String(Outer())
        #expect(html == "<div><span>Hello, a!</span><span>Hello, b!</span></div>")
    }
}

private func expect<Tag: WHATWG.HTML.Element>(_ type: Tag.Type) {
    let named = HTML.Tag.Element(tag: Tag.tag) { "x" }
    let typed = HTML.Tag.Element(for: type) { "x" }
    #expect(named.name == typed.name)
    #expect(named.isBlock == typed.isBlock, "\(Tag.tag)")
    #expect(named.isVoid == typed.isVoid, "\(Tag.tag)")
}

private func nest(_ depth: Int) -> HTML.Erased {
    guard depth > 0 else { return .init(HTML.Text("deep")) }
    return .init(tag("i") { nest(depth - 1) })
}

private struct Inner: HTML.View {
    let name: String
    var body: some HTML.View { tag("span") { "Hello, \(name)!" } }
}

private struct Outer: HTML.View {
    var body: some HTML.View {
        tag("div") {
            Inner(name: "a")
            Inner(name: "b")
        }
    }
}
