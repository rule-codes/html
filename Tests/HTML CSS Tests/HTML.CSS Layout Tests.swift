#if CSS
    import CSS
    import HTML
    @testable import HTML_CSS
    import HTML_Test_Support
    import Testing
    import W3C_CSS_Alignment
    import W3C_CSS_Box_Model
    import W3C_CSS_Display
    import W3C_CSS_Flexbox
    import W3C_CSS_Grid
    import W3C_CSS_Positioning
    import W3C_CSS_Text
    import W3C_CSS_Text_Decoration
    import W3C_CSS_Values

    private func missing(_ view: sending some HTML.View, _ declarations: [String]) throws -> [String] {
        let html = try String(HTML.Document { view })
        return declarations.filter { !html.contains($0) }
    }

    @Suite
    struct `HTML.CSS Layout Tests` {

        @Test
        func `the grid modifiers declare each value given, in order`() throws {
            let css = HTML.Empty().css
            let container = css.gridContainer(
                columns: .global(.inherit),
                rows: .global(.inherit),
                gap: .global(.inherit),
                rowGap: .global(.inherit),
                columnGap: .global(.inherit),
                justifyItems: .global(.inherit),
                alignItems: .global(.inherit)
            )
            let item = css.gridItem(
                column: .global(.inherit),
                row: .global(.inherit),
                columnStart: .global(.inherit),
                columnEnd: .global(.inherit),
                rowStart: .global(.inherit),
                rowEnd: .global(.inherit),
                justifySelf: .global(.inherit),
                alignSelf: .global(.inherit)
            )

            #expect(
                try missing(
                    container,
                    [
                        "display:grid", "grid-template-columns:inherit", "grid-template-rows:inherit", "gap:inherit", "row-gap:inherit",
                        "column-gap:inherit", "justify-items:inherit", "align-items:inherit",
                    ]
                ) == []
            )
            #expect(
                try missing(
                    item,
                    [
                        "grid-column:inherit", "grid-row:inherit", "grid-column-start:inherit", "grid-column-end:inherit",
                        "grid-row-start:inherit", "grid-row-end:inherit", "justify-self:inherit", "align-self:inherit",
                    ]
                ) == []
            )
        }

        @Test
        func `the flex modifiers declare each value given, in order`() throws {
            let css = HTML.Empty().css
            let container = css.flexContainer(
                direction: .global(.inherit),
                wrap: .global(.inherit),
                justification: .global(.inherit),
                itemAlignment: .global(.inherit),
                rowGap: .global(.inherit),
                columnGap: .global(.inherit)
            )
            let item = css.flexItem(grow: .global(.inherit), shrink: .global(.inherit), basis: .global(.inherit))

            #expect(
                try missing(
                    container,
                    [
                        "display:flex", "flex-direction:inherit", "flex-wrap:inherit", "justify-content:inherit", "align-items:inherit",
                        "row-gap:inherit", "column-gap:inherit",
                    ]
                ) == []
            )
            #expect(try missing(item, ["flex-grow:inherit", "flex-shrink:inherit", "flex-basis:inherit"]) == [])
        }

        @Test
        func `the frame, position, spacing and text modifiers declare each value given`() throws {
            let css = HTML.Empty().css
            let frame = css.frame(
                width: .global(.inherit),
                height: .global(.inherit),
                minWidth: .global(.inherit),
                minHeight: .global(.inherit),
                maxWidth: .global(.inherit),
                maxHeight: .global(.inherit)
            )
            let positioned = css.positioned(.absolute, top: .global(.inherit), zIndex: .global(.inherit))
            let spaced = css.spacing(padding: .global(.inherit), margin: .global(.inherit))
            let written = css.text(
                align: .global(.inherit),
                decoration: .global(.inherit),
                transform: .global(.inherit),
                overflow: .global(.inherit)
            )

            #expect(
                try missing(
                    frame,
                    [
                        "width:inherit", "height:inherit", "min-width:inherit", "min-height:inherit", "max-width:inherit",
                        "max-height:inherit",
                    ]
                ) == []
            )
            #expect(try missing(positioned, ["position:absolute", "top:inherit", "z-index:inherit"]) == [])
            #expect(try missing(css.absoluteFill(), ["position:absolute", "top:0px", "right:0px", "bottom:0px", "left:0px"]) == [])
            #expect(try missing(spaced, ["padding:inherit", "margin:inherit"]) == [])
            #expect(try missing(written, ["text-align:inherit", "text-decoration:inherit", "text-transform:inherit", "text-overflow:inherit"]) == [])
        }

        @Test
        func `margin and padding by axis use the shorthand only when both are given`() throws {
            let css = HTML.Empty().css

            #expect(try missing(css.margin(vertical: .px(1), horizontal: .px(2)), ["margin:1px 2px"]) == [])
            #expect(try missing(css.margin(vertical: .px(1), horizontal: nil), ["margin-top:1px", "margin-bottom:1px"]) == [])
            #expect(try missing(css.margin(vertical: nil, horizontal: .px(2)), ["margin-right:2px", "margin-left:2px"]) == [])
            #expect(try missing(css.padding(vertical: .px(1), horizontal: .px(2)), ["padding:1px 2px"]) == [])
            #expect(try missing(css.padding(vertical: .px(1), horizontal: nil), ["padding-top:1px", "padding-bottom:1px"]) == [])
            #expect(try missing(css.padding(vertical: nil, horizontal: .px(2)), ["padding-right:2px", "padding-left:2px"]) == [])
            #expect(try missing(css.margin(top: .px(1), horizontal: .px(2), bottom: .px(3)), ["margin:1px 2px 3px"]) == [])
            #expect(try missing(css.margin(top: .px(1), horizontal: .px(2), bottom: nil), ["margin-top:1px", "margin-right:2px", "margin-left:2px"]) == [])
            #expect(try missing(css.padding(top: .px(1), horizontal: .px(2), bottom: .px(3)), ["padding:1px 2px 3px"]) == [])
            #expect(try missing(css.padding(top: nil, horizontal: .px(2), bottom: .px(3)), ["padding-right:2px", "padding-bottom:3px", "padding-left:2px"]) == [])
        }

        @Test
        func `padding on four sides takes the shortest shorthand`() throws {
            let css = HTML.Empty().css

            #expect(try missing(css.padding(top: .px(1), right: .px(1), bottom: .px(1), left: .px(1)), ["padding:1px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: .px(2), bottom: .px(1), left: .px(2)), ["padding:1px 2px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: .px(2), bottom: .px(3), left: .px(4)), ["padding:1px 2px 3px 4px"]) == [])
            #expect(try missing(css.padding(top: .px(1), right: nil, bottom: nil, left: nil), ["padding-top:1px"]) == [])
        }
    }
#endif
