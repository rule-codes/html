public import IETF_RFC_5646
public import Renderer
public import Renderer_Document
public import WHATWG_HTML

extension HTML {
    public protocol View: Renderer.Document.View where Body: HTML.View {
        @HTML.Builder var body: Body { get }
    }
}

extension HTML.View {
    public func onclick(_ content: String) -> some HTML.View {
        self.attribute("onclick", content)
    }
}

extension HTML.View {
    @HTML.Builder
    public func `if`<X>(
        `let` value: X?,
        @HTML.Builder _ then: (Self, X) -> some HTML.View
    ) -> some HTML.View {
        if let value {
            then(self, value)
        } else {
            self
        }
    }
}

extension HTML.View where Body == Never {

    static var unrendered: Never {
        fatalError("Body is Never and must not be accessed.")
    }
}

extension HTML.View {

    public func attribute(_ name: String, _ value: String? = "") -> HTML._Attributes<Self> {
        var attributes = HTML.Context.Attributes()
        if let value {
            attributes[name] = value
        }
        return HTML._Attributes(content: self, attributes: attributes)
    }
}

extension CustomStringConvertible where Self: HTML.View {
    public var description: String {
        do throws(HTML.Render.Configuration.Error) {
            return try String(self)
        } catch {
            return ""
        }
    }
}

extension HTML.View {

    @discardableResult
    package func abbr(
        _ value: WHATWG.HTML.Abbr.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func accept(
        _ value: WHATWG.HTML.Accept.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }

}

extension HTML.View {

    @discardableResult
    package func acceptCharset(
        _ value: WHATWG.HTML.AcceptCharset.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    public func action(
        _ value: WHATWG.HTML.Action.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func allow(
        _ value: WHATWG.HTML.Allow.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func allowfullscreen(
        _ value: WHATWG.HTML.Allowfullscreen.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func alt(
        _ value: WHATWG.HTML.Alt.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func `as`(
        _ value: WHATWG.HTML.As.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func async(
        _ value: WHATWG.HTML.Async.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func attributionSrc(
        _ value: WHATWG.HTML.AttributionSrc.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func autocomplete(
        _ value: WHATWG.HTML.Autocomplete.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func autoplay(
        _ value: WHATWG.HTML.Autoplay.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func behavior(
        _ value: WHATWG.HTML.Behavior.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func blocking(
        _ value: WHATWG.HTML.Blocking.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.Button.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.Button.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func capture(
        _ value: WHATWG.HTML.Capture.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func charset(
        _ value: WHATWG.HTML.CharSet.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func checked(_ value: WHATWG.HTML.Checked.Attribute?) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func cite(
        _ value: WHATWG.HTML.Cite.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func colspan(
        _ value: WHATWG.HTML.ColSpan.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func color(
        _ value: WHATWG.HTML.Color.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func cols(
        _ value: WHATWG.HTML.Cols.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

@available(*, deprecated)
extension HTML.View {

    @discardableResult
    package func compact(
        _ value: WHATWG.HTML.Compact.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func content(
        _ value: WHATWG.HTML.Content.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func controls(
        _ value: WHATWG.HTML.Controls.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func controlsList(
        _ value: WHATWG.HTML.ControlsList.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func crossorigin(
        _ value: WHATWG.HTML.Crossorigin.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func dateTime(
        _ value: WHATWG.HTML.DateTime.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func `default`(
        _ value: WHATWG.HTML.Default.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func `defer`(
        _ value: WHATWG.HTML.Defer.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func direction(
        _ value: WHATWG.HTML.Direction.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {
    @discardableResult
    package func dirname(
        _ value: WHATWG.HTML.Dirname.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func disablePictureInPicture(
        _ value: WHATWG.HTML.DisablePictureInPicture.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func disableRemotePlayback(
        _ value: WHATWG.HTML.DisableRemotePlayback.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func disabled(_ value: WHATWG.HTML.Disabled.Attribute?) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func download(
        _ value: WHATWG.HTML.Download.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func EncType(
        _ value: WHATWG.HTML.EncType.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func face(
        _ value: WHATWG.HTML.Face.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func fetchPriority(
        _ value: WHATWG.HTML.FetchPriority.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func size(
        _ value: WHATWG.HTML.Font.Size.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func `for`(
        _ value: WHATWG.HTML.For.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func formAction(
        _ value: WHATWG.HTML.FormAction.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func formEncType(
        _ value: WHATWG.HTML.FormEncType.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func formMethod(
        _ value: WHATWG.HTML.FormMethod.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func formNovalidate(
        _ value: WHATWG.HTML.FormNovalidate.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func formTarget(
        _ value: WHATWG.HTML.FormTarget.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func frameBorder(
        _ value: WHATWG.HTML.FrameBorder.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {
    @discardableResult
    public func autocapitalize(
        _ value: WHATWG.HTML.Autocapitalize.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {
    @discardableResult
    public func autocorrect(
        _ value: WHATWG.HTML.Autocorrect.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {
    public var autofocus: HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Autofocus.Attribute.attribute)
    }
}

extension HTML.View {
    @discardableResult
    public func autofocus(
        _ value: WHATWG.HTML.Autofocus.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {
    @discardableResult
    public func `class`(
        _ names: WHATWG.HTML.Class.Name...
    ) -> HTML._Attributes<Self> {
        self.class(names)
    }

    @discardableResult
    public func `class`(
        _ names: [WHATWG.HTML.Class.Name]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Class.Attribute.attribute, WHATWG.HTML.Class.Attribute(names).serialized)
    }
}

extension HTML.View {
    @discardableResult
    public func contenteditable(
        _ value: WHATWG.HTML.Contenteditable.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Contenteditable.Attribute.attribute, value.serialized)
    }

    public var contenteditable: HTML._Attributes<Self> {
        self.contenteditable(.true)
    }
}

extension HTML.View {
    @discardableResult
    public func data(
        _ name: some CustomStringConvertible,
        _ value: some CustomStringConvertible
    ) -> HTML._Attributes<Self> {
        let attribute = WHATWG.HTML.Data.Attribute(name: name, value: value)
        return self.attribute(attribute.attributeName, attribute.serialized)
    }

    @discardableResult
    public func data(
        _ value: WHATWG.HTML.Data.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(value?.attributeName ?? "", value?.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func dir(
        _ value: WHATWG.HTML.Dir.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Dir.Attribute.attribute, value.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func draggable(
        _ value: WHATWG.HTML.Draggable.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Draggable.Attribute.attribute, value.serialized)
    }

    public var draggable: HTML._Attributes<Self> {
        self.draggable(.true)
    }
}

extension HTML.View {

    @discardableResult
    public func enterkeyhint(
        _ value: WHATWG.HTML.Enterkeyhint.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Enterkeyhint.Attribute.attribute, value.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func exportparts(
        _ parts: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Exportparts.Attribute.attribute, parts.joined(separator: ", "))
    }

    @discardableResult
    public func exportparts(
        _ parts: String...
    ) -> HTML._Attributes<Self> {
        self.exportparts(parts)
    }

    @discardableResult
    public func exportparts(
        _ mappings: [WHATWG.HTML.Exportparts.Attribute.PartMapping]
    ) -> HTML._Attributes<Self> {
        self.exportparts(WHATWG.HTML.Exportparts.Attribute(mappings))
    }

    @discardableResult
    public func exportparts(
        _ attribute: WHATWG.HTML.Exportparts.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Exportparts.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func hidden(
        _ hidden: WHATWG.HTML.Hidden.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Hidden.Attribute.attribute, hidden == .hidden ? "" : hidden.description)
    }

    @discardableResult
    public func hidden() -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Hidden.Attribute.attribute)
    }
}

extension HTML.View {

    @discardableResult
    public func id(
        _ id: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Id.Attribute.attribute, id)
    }

    @discardableResult
    public func id(
        _ id: WHATWG.HTML.Id.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: id)
    }
}

extension HTML.View {

    public var inert: HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Inert.Attribute.attribute)
    }

}

extension HTML.View {

    @discardableResult
    public func inputmode(
        _ mode: WHATWG.HTML.Inputmode.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: mode)
    }
}

extension HTML.View {

    @discardableResult
    public func `is`(
        _ value: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Is.Attribute.attribute, WHATWG.HTML.Is.Attribute(value).serialized)
    }

    @discardableResult
    public func `is`(
        _ value: WHATWG.HTML.Is.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Is.Attribute.attribute, value.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func itemid(
        _ identifier: String
    ) -> HTML._Attributes<Self> {
        self.attribute(
            WHATWG.HTML.Itemid.Attribute.attribute,
            WHATWG.HTML.Itemid.Attribute(identifier).serialized
        )
    }

    @discardableResult
    public func itemid(
        _ value: WHATWG.HTML.Itemid.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemid.Attribute.attribute, value.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func itemprop(
        _ propertyName: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, propertyName)
    }

    @discardableResult
    public func itemprop(
        _ propertyNames: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, propertyNames.joined(separator: " "))
    }

    @discardableResult
    public func itemprop(
        _ propertyNames: String...
    ) -> HTML._Attributes<Self> {
        self.itemprop(propertyNames)
    }

    @discardableResult
    public func itemprop(
        _ attribute: WHATWG.HTML.Itemprop.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func itemref(
        _ id: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, id)
    }

    @discardableResult
    public func itemref(
        _ ids: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, ids.joined(separator: " "))
    }

    @discardableResult
    public func itemref(
        _ ids: String...
    ) -> HTML._Attributes<Self> {
        self.itemref(ids)
    }

    @discardableResult
    public func itemref(
        _ attribute: WHATWG.HTML.Itemref.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    public var itemscope: HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemscope.Attribute.attribute)
    }

    @discardableResult
    public func itemscope(
        _ value: WHATWG.HTML.Itemscope.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    public func itemtype(
        _ value: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, value)
    }

    @discardableResult
    public func itemtype(
        _ values: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, values.joined(separator: " "))
    }

    @discardableResult
    public func itemtype(
        _ values: String...
    ) -> HTML._Attributes<Self> {
        self.itemtype(values)
    }

    @discardableResult
    public func itemtype(
        _ attribute: WHATWG.HTML.Itemtype.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, attribute.serialized)
    }

    @discardableResult
    public func itemtype(
        schemaOrg type: String
    ) -> HTML._Attributes<Self> {
        self.itemtype(WHATWG.HTML.Itemtype.Attribute(schemaOrg: type))
    }
}

extension HTML.View {

    @discardableResult
    public func lang(
        _ language: IETF.RFC.`5646`.Tag
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Lang.Attribute.attribute, language.value)
    }

    @discardableResult
    public func lang(
        _ attribute: WHATWG.HTML.Lang.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Lang.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func nonce(
        _ attribute: WHATWG.HTML.Nonce.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: attribute)
    }
}

extension HTML.View {

    @discardableResult
    public func part(
        _ partName: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Part.Attribute.attribute, partName)
    }

    @discardableResult
    public func part(
        _ partNames: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Part.Attribute.attribute, partNames.joined(separator: " "))
    }

    @discardableResult
    public func part(
        _ partNames: String...
    ) -> HTML._Attributes<Self> {
        self.part(partNames)
    }

    @discardableResult
    public func part(
        _ attribute: WHATWG.HTML.Part.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Part.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func popover() -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Popover.Attribute.attribute, "")
    }

    @discardableResult
    public func popover(
        _ type: WHATWG.HTML.Popover.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Popover.Attribute.attribute, type.serialized)
    }

    @discardableResult
    public func popover(
        _ value: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Popover.Attribute.attribute, value)
    }
}

extension HTML.View {

    @discardableResult
    public func popovertarget(
        _ id: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.PopoverTarget.Attribute.attribute, id)
    }

    @discardableResult
    public func popovertarget(
        _ attribute: WHATWG.HTML.PopoverTarget.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: attribute)
    }
}

extension HTML.View {

    @discardableResult
    public func popovertargetaction(
        _ action: WHATWG.HTML.PopoverTargetAction.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.PopoverTargetAction.Attribute.attribute, action?.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func slot(
        _ name: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Slot.Attribute.attribute, name)
    }

    @discardableResult
    public func slot(
        _ attribute: WHATWG.HTML.Slot.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Slot.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    package func spellcheck(
        _ attribute: WHATWG.HTML.Spellcheck.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: attribute)
    }
}

extension HTML.View {

    @discardableResult
    public func style(
        _ attribute: WHATWG.HTML.Style.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Style.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func tabindex(
        _ value: some BinaryInteger
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Tabindex.Attribute.attribute, String(value))
    }

    @discardableResult
    public func tabindex(
        _ attribute: WHATWG.HTML.Tabindex.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Tabindex.Attribute.attribute, attribute.serialized)
    }

    @discardableResult
    public func notTabbable() -> HTML._Attributes<Self> {
        self.tabindex(WHATWG.HTML.Tabindex.Attribute.notTabbable)
    }

    @discardableResult
    public func tabbableInDocumentOrder() -> HTML._Attributes<Self> {
        self.tabindex(WHATWG.HTML.Tabindex.Attribute.inDocumentOrder)
    }
}

extension HTML.View {

    @discardableResult
    public func title(
        _ value: String
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Title.Attribute.attribute, value)
    }

    @discardableResult
    public func title(
        lines: [String]
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Title.Attribute.attribute, lines.joined(separator: "\n"))
    }

    @discardableResult
    public func title(
        lines: String...
    ) -> HTML._Attributes<Self> {
        self.title(lines: lines)
    }

    @discardableResult
    public func title(
        _ attribute: WHATWG.HTML.Title.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: attribute)
    }

    @discardableResult
    public func noTitle() -> HTML._Attributes<Self> {
        self.title(WHATWG.HTML.Title.Attribute.empty)
    }
}

extension HTML.View {

    @discardableResult
    public func translate(
        _ attribute: WHATWG.HTML.Translate.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Translate.Attribute.attribute, attribute.serialized)
    }
}

extension HTML.View {

    @discardableResult
    public func virtualkeyboardpolicy(
        _ policy: WHATWG.HTML.Virtualkeyboardpolicy.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Virtualkeyboardpolicy.Attribute.attribute, policy.serialized)
    }

    @discardableResult
    public func autoKeyboard() -> HTML._Attributes<Self> {
        self.virtualkeyboardpolicy(.auto)
    }

    @discardableResult
    public func manualKeyboard() -> HTML._Attributes<Self> {
        self.virtualkeyboardpolicy(.manual)
    }
}

extension HTML.View {

    @discardableResult
    public func writingsuggestions(
        _ attribute: WHATWG.HTML.Writingsuggestions.Attribute
    ) -> HTML._Attributes<Self> {
        self.attribute(WHATWG.HTML.Writingsuggestions.Attribute.attribute, attribute.serialized)
    }

    @discardableResult
    public func enableWritingSuggestions() -> HTML._Attributes<Self> {
        self.writingsuggestions(WHATWG.HTML.Writingsuggestions.Attribute.true)
    }

    @discardableResult
    public func disableWritingSuggestions() -> HTML._Attributes<Self> {
        self.writingsuggestions(WHATWG.HTML.Writingsuggestions.Attribute.false)
    }
}

extension HTML.View {

    @discardableResult
    package func httpEquiv(
        _ value: WHATWG.HTML.HttpEquiv.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute("http-equiv", value?.serialized)
    }
}

extension HTML.View {

    @discardableResult
    package func headers(
        _ value: WHATWG.HTML.Headers.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func height(
        _ value: WHATWG.HTML.Height.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func high(
        _ value: WHATWG.HTML.High.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    public func href(
        _ value: WHATWG.HTML.Href.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func hreflang(
        _ value: WHATWG.HTML.Hreflang.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func imagesrcset(
        _ value: WHATWG.HTML.ImageSrcSet.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }

    @discardableResult
    package func srcset(
        _ value: WHATWG.HTML.SrcSet.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func sizes(
        _ value: WHATWG.HTML.ImageSizes.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func integrity(
        _ value: WHATWG.HTML.Integrity.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func isMap(
        _ value: WHATWG.HTML.Ismap.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func kind(
        _ value: WHATWG.HTML.Kind.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func label(
        _ value: WHATWG.HTML.Label.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.Link.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.Link.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func list(
        _ value: WHATWG.HTML.List.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.OrderedList.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.OrderedList.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func decoding(
        _ value: WHATWG.HTML.Decoding.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func loading(
        _ value: WHATWG.HTML.Loading.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func loop(
        _ value: WHATWG.HTML.Loop.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func low(
        _ value: WHATWG.HTML.Low.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func marginHeight(
        _ value: WHATWG.HTML.MarginHeight.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func marginWidth(
        _ value: WHATWG.HTML.MarginWidth.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func max(
        _ value: WHATWG.HTML.Max.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func maxlength(
        _ value: WHATWG.HTML.Maxlength.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func media(
        _ value: WHATWG.HTML.Media.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func method(
        _ value: WHATWG.HTML.Method.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func min(
        _ value: WHATWG.HTML.Min.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func minlength(
        _ value: WHATWG.HTML.Minlength.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func multiple(_ value: WHATWG.HTML.Multiple.Attribute?) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func muted(
        _ value: WHATWG.HTML.Muted.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func name(
        _ value: WHATWG.HTML.Name.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func name(
        _ value: WHATWG.HTML.Meta.Name.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func property(
        _ value: WHATWG.HTML.Meta.Property.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func noResize(
        _ value: WHATWG.HTML.NoResize.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func nomodule(
        _ value: WHATWG.HTML.Nomodule.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func novalidate(
        _ value: WHATWG.HTML.Novalidate.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func data(
        _ value: WHATWG.HTML.ExternalObject.Data.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func form(
        _ value: WHATWG.HTML.Id.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute("form", value?.serialized)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.ExternalObject.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.ExternalObject.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func open(
        _ value: WHATWG.HTML.Open.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func optimum(
        _ value: WHATWG.HTML.Optimum.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func pattern(
        _ value: WHATWG.HTML.Pattern.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func ping(
        _ value: WHATWG.HTML.Ping.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func placeholder(
        _ value: WHATWG.HTML.Placeholder.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func playsinline(
        _ value: WHATWG.HTML.Playsinline.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func poster(
        _ value: WHATWG.HTML.Poster.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func preload(
        _ value: WHATWG.HTML.Preload.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func readonly(
        _ value: WHATWG.HTML.Readonly.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func referrerPolicy(
        _ value: WHATWG.HTML.ReferrerPolicy.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func rel(
        _ value: WHATWG.HTML.Rel.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @HTML.Builder
    package func required(
        _ value: WHATWG.HTML.Required.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func reversed(
        _ value: WHATWG.HTML.Reversed.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func rowspan(
        _ value: WHATWG.HTML.RowSpan.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func rows(
        _ value: WHATWG.HTML.Rows.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func scope(
        _ value: WHATWG.HTML.Scope.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.Script.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.Script.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func scrolling(
        _ value: WHATWG.HTML.Scrolling.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func selected(
        _ value: WHATWG.HTML.Selected.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(boolean: value)
    }
}

extension HTML.View {

    @discardableResult
    package func shadowRootClonable(
        _ value: WHATWG.HTML.ShadowRootClonable.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func shadowRootDelegatesFocus(
        _ value: WHATWG.HTML.ShadowRootDelegatesFocus.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func shadowRootMode(
        _ value: WHATWG.HTML.ShadowRootMode.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func size(
        _ value: WHATWG.HTML.Size.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func sizes(
        _ value: WHATWG.HTML.Sizes.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func type(
        _ value: WHATWG.HTML.Source.`Type`.Attribute?
    ) -> HTML._Attributes<Self> {
        typealias Value = WHATWG.HTML.Source.`Type`.Attribute
        return self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func span(
        _ value: WHATWG.HTML.Span.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func src(
        _ value: WHATWG.HTML.Src.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func srcLang(
        _ value: WHATWG.HTML.SrcLang.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func start(
        _ value: WHATWG.HTML.Start.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func step(
        _ value: WHATWG.HTML.Step.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func target(
        _ value: WHATWG.HTML.Target.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    public func target(
        anchor value: WHATWG.HTML.Target.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }

    @discardableResult
    public func openInNewTab() -> some HTML.View {
        self.target(anchor: .blank).rel(.noopener)
    }

    @discardableResult
    public func openInParent() -> HTML._Attributes<Self> {
        self.target(anchor: .parent)
    }

    @discardableResult
    public func openInTop() -> HTML._Attributes<Self> {
        self.target(anchor: .top)
    }
}

extension HTML.View {

    @discardableResult
    package func usemap(
        _ value: WHATWG.HTML.Usemap.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func value<Element: CustomStringConvertible>(
        _ value: WHATWG.HTML.Value.Attribute<Element>?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func width(
        _ value: WHATWG.HTML.Width.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func wrap(
        _ value: WHATWG.HTML.Wrap.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    @discardableResult
    package func xmlns(
        _ value: WHATWG.HTML.Xmlns.Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {

    package func attribute<Attribute: WHATWG.HTML.BooleanAttribute>(
        boolean value: Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(serialized: value)
    }
}

extension HTML.View {
    package func attribute<Attribute: WHATWG.HTML.Attribute>(
        serialized value: Attribute?
    ) -> HTML._Attributes<Self> {
        self.attribute(Attribute.attribute, value?.serialized)
    }
}
