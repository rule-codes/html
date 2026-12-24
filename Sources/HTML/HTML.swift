public import Byte
public import Renderer
public import Renderer_Document
public import WHATWG_HTML

@frozen public enum HTML {}

extension HTML {

    public typealias Class = WHATWG.HTML.Class

    public typealias a = WHATWG.HTML.Anchor.Element

    public typealias abbr = WHATWG.HTML.Abbreviation.Element

    public typealias address = WHATWG.HTML.Address.Element

    public typealias area = WHATWG.HTML.Area.Element

    public typealias article = WHATWG.HTML.Article.Element

    public typealias aside = WHATWG.HTML.Aside.Element

    public typealias audio = WHATWG.HTML.Audio.Element

    public typealias b = WHATWG.HTML.B.Element

    public typealias base = WHATWG.HTML.Base.Element

    public typealias body = WHATWG.HTML.Body.Element

    public typealias bdi = WHATWG.HTML.BidirectionalIsolate.Element

    public typealias bdo = WHATWG.HTML.BidirectionalTextOverride.Element

    @available(*, deprecated, message: "Use CSS for styling instead")
    public typealias big = WHATWG.HTML.Big.Element

    public typealias blockquote = WHATWG.HTML.BlockQuote.Element

    public typealias br = WHATWG.HTML.BR.Element

    public typealias button = WHATWG.HTML.Button.Element

    public typealias canvas = WHATWG.HTML.Canvas.Element

    public typealias caption = WHATWG.HTML.Caption.Element

    public typealias center = WHATWG.HTML.Center.Element

    public typealias cite = WHATWG.HTML.Cite.Element

    public typealias code = WHATWG.HTML.Code.Element

    public typealias col = WHATWG.HTML.TableColumn.Element

    public typealias colgroup = WHATWG.HTML.TableColumnGroup.Element

    public typealias data = WHATWG.HTML.Data.Element

    public typealias datalist = WHATWG.HTML.DataList.Element

    public typealias dd = WHATWG.HTML.DescriptionDetails.Element

    public typealias del = WHATWG.HTML.Del.Element

    public typealias details = WHATWG.HTML.Details.Element

    public typealias dfn = WHATWG.HTML.Definition.Element

    public typealias dialog = WHATWG.HTML.Dialog.Element

    @available(*, deprecated, message: "Use <ul> instead.")
    public typealias dir = WHATWG.HTML.Directory.Element

    public typealias div = WHATWG.HTML.ContentDivision.Element

    public typealias dl = WHATWG.HTML.DescriptionList.Element

    public typealias dt = WHATWG.HTML.DescriptionTerm.Element

    public typealias em = WHATWG.HTML.Emphasis.Element

    public typealias embed = WHATWG.HTML.Embed.Element

    public typealias fieldset = WHATWG.HTML.FieldSet.Element

    public typealias figcaption = WHATWG.HTML.FigureCaption.Element

    public typealias figure = WHATWG.HTML.Figure.Element

    @available(*, deprecated, message: "Use CSS for font styling instead.")
    public typealias font = WHATWG.HTML.Font.Element

    public typealias footer = WHATWG.HTML.Footer.Element

    public typealias form = WHATWG.HTML.Form.Element

    public typealias frame = WHATWG.HTML.Frame.Element

    @available(*, deprecated, message: "Use <iframe> and modern CSS layout instead.")
    public typealias frameset = WHATWG.HTML.Frameset.Element

    public typealias h1 = WHATWG.HTML.H1.Element

    public typealias h2 = WHATWG.HTML.H2.Element

    public typealias h3 = WHATWG.HTML.H3.Element

    public typealias h4 = WHATWG.HTML.H4.Element

    public typealias h5 = WHATWG.HTML.H5.Element

    public typealias h6 = WHATWG.HTML.H6.Element

    public typealias head = WHATWG.HTML.Head.Element

    public typealias header = WHATWG.HTML.Header.Element

    public typealias hgroup = WHATWG.HTML.HeadingGroup.Element

    public typealias hr = WHATWG.HTML.ThematicBreak.Element

    public typealias html = WHATWG.HTML.HtmlRoot.Element

    public typealias i = WHATWG.HTML.IdiomaticText.Element

    public typealias iframe = WHATWG.HTML.InlineFrame.Element

    public typealias img = WHATWG.HTML.Image.Element

    public typealias input = WHATWG.HTML.Input.Element

    public typealias ins = WHATWG.HTML.InsertedText.Element

    public typealias kbd = WHATWG.HTML.KeyboardInput.Element

    public typealias label = WHATWG.HTML.Label.Element

    public typealias legend = WHATWG.HTML.Legend.Element

    public typealias li = WHATWG.HTML.ListItem.Element

    public typealias link = WHATWG.HTML.Link.Element

    public typealias main = WHATWG.HTML.Main.Element

    public typealias map = WHATWG.HTML.Map.Element

    public typealias mark = WHATWG.HTML.Mark.Element

    @available(*, deprecated, message: "Use CSS animations instead.")
    public typealias marquee = WHATWG.HTML.Marquee.Element

    public typealias menu = WHATWG.HTML.Menu.Element

    public typealias meta = WHATWG.HTML.Meta.Element

    public typealias meter = WHATWG.HTML.Meter.Element

    public typealias nav = WHATWG.HTML.NavigationSection.Element

    @available(*, deprecated, message: "Use CSS property 'white-space: nowrap' instead.")
    public typealias nobr = WHATWG.HTML.NoBr.Element

    @available(*, deprecated, message: "The <noembed> element is deprecated. Modern browsers support <embed>.")
    public typealias noembed = WHATWG.HTML.EmbedFallback.Element

    @available(
        *,
        deprecated,
        message: "The noframes element is obsolete and shouldn't be used in modern web development"
    )
    public typealias noframes = WHATWG.HTML.FrameFallback.Element

    public typealias noscript = WHATWG.HTML.Noscript.Element

    public typealias object = WHATWG.HTML.ExternalObject.Element

    public typealias ol = WHATWG.HTML.OrderedList.Element

    public typealias optgroup = WHATWG.HTML.OptionGroup.Element

    public typealias option = WHATWG.HTML.Option.Element

    public typealias output = WHATWG.HTML.Output.Element

    public typealias p = WHATWG.HTML.Paragraph.Element

    @available(*, deprecated, message: "Plugin-based content is deprecated. Use modern web standards instead.")
    public typealias param = WHATWG.HTML.Param.Element

    public typealias picture = WHATWG.HTML.Picture.Element

    @available(
        *,
        deprecated,
        message: "The <plaintext> element is deprecated. Use <pre> or <code> instead."
    )
    public typealias plaintext = WHATWG.HTML.PlainText.Element

    public typealias pre = WHATWG.HTML.PreformattedText.Element

    public typealias progress = WHATWG.HTML.ProgressIndicator.Element

    public typealias q = WHATWG.HTML.InlineQuotation.Element

    public typealias rb = WHATWG.HTML.RubyBase.Element

    public typealias rp = WHATWG.HTML.RubyParenthesis.Element

    public typealias rt = WHATWG.HTML.RubyText.Element

    public typealias rtc = WHATWG.HTML.RubyTextContainer.Element

    public typealias ruby = WHATWG.HTML.Ruby.Element

    public typealias s = WHATWG.HTML.Strikethrough.Element

    public typealias samp = WHATWG.HTML.Samp.Element

    public typealias script = WHATWG.HTML.Script.Element

    public typealias search = WHATWG.HTML.Search.Element

    public typealias section = WHATWG.HTML.Section.Element

    public typealias select = WHATWG.HTML.Select.Element

    public typealias slot = WHATWG.HTML.WebComponentSlot.Element

    public typealias small = WHATWG.HTML.Small.Element

    public typealias source = WHATWG.HTML.Source.Element

    public typealias span = WHATWG.HTML.ContentSpan.Element

    @available(*, deprecated, message: "Use <s> for generic strikethrough or <del> for deleted text.")
    public typealias strike = WHATWG.HTML.Strike.Element

    public typealias strong = WHATWG.HTML.StrongImportance.Element

    public typealias style = WHATWG.HTML.Style.Element

    public typealias sub = WHATWG.HTML.Subscript.Element

    public typealias summary = WHATWG.HTML.DisclosureSummary.Element

    public typealias sup = WHATWG.HTML.Superscript.Element

    public typealias table = WHATWG.HTML.Table.Element

    public typealias tbody = WHATWG.HTML.TableBody.Element

    public typealias td = WHATWG.HTML.TableDataCell.Element

    public typealias template = WHATWG.HTML.ContentTemplate.Element

    public typealias textarea = WHATWG.HTML.Textarea.Element

    public typealias tfoot = WHATWG.HTML.TableFoot.Element

    public typealias th = WHATWG.HTML.TableHeader.Element

    public typealias thead = WHATWG.HTML.TableHead.Element

    public typealias time = WHATWG.HTML.Time.Element

    public typealias title = WHATWG.HTML.Title.Element

    public typealias tr = WHATWG.HTML.TableRow.Element

    public typealias track = WHATWG.HTML.Track.Element

    public typealias tt = WHATWG.HTML.TeletypeText.Element

    public typealias u = WHATWG.HTML.UnarticulatedAnnotation.Element

    public typealias ul = WHATWG.HTML.UnorderedList.Element

    public typealias `var` = WHATWG.HTML.Variable.Element

    public typealias video = WHATWG.HTML.Video.Element

    public typealias wbr = WHATWG.HTML.LineBreakOpportunity.Element
}

extension HTML {
    public typealias ForEach = Renderer.Document.ForEach
}

#if !hasFeature(Embedded)
    extension HTML {

        public typealias Awaited = Renderer.Document.Awaited

        public typealias Arriving = Renderer.Document.Arriving
    }
#endif

extension HTML {
    public typealias Builder = Renderer.Document.Builder
}

extension HTML {

    public typealias Empty = Renderer.Document.Empty
}

extension HTML {
    public typealias Group = Renderer.Document.Group
}

extension HTML {

    public static let doubleQuotationMark: [Byte] = [
        .ascii.ampersand,
        .ascii.q,
        .ascii.u,
        .ascii.o,
        .ascii.t,
        .ascii.semicolon,
    ]

    public static let apostrophe: [Byte] = [
        .ascii.ampersand,
        .ascii.numberSign,
        .ascii.3,
        .ascii.9,
        .ascii.semicolon,
    ]

    public static let ampersand: [Byte] = [
        .ascii.ampersand,
        .ascii.a,
        .ascii.m,
        .ascii.p,
        .ascii.semicolon,
    ]

    public static let lt: [Byte] = [
        .ascii.ampersand,
        .ascii.l,
        .ascii.t,
        .ascii.semicolon,
    ]

    public static let gt: [Byte] = [
        .ascii.ampersand,
        .ascii.g,
        .ascii.t,
        .ascii.semicolon,
    ]
}
