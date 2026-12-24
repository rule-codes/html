import WHATWG_HTML

extension WHATWG.HTML.Button.Element {
    @HTML.Builder
    public static func submit(
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil,
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        autofocus: WHATWG.HTML.Autofocus.Attribute? = nil,
        formaction: WHATWG.HTML.FormAction.Attribute? = nil,
        formenctype: WHATWG.HTML.FormEncType.Attribute? = nil,
        formmethod: WHATWG.HTML.FormMethod.Attribute? = nil,
        formnovalidate: WHATWG.HTML.FormNovalidate.Attribute? = nil,
        formtarget: WHATWG.HTML.FormTarget.Attribute? = nil,
        popovertarget: WHATWG.HTML.PopoverTarget.Attribute? = nil,
        popovertargetaction: WHATWG.HTML.PopoverTargetAction.Attribute? = nil,
        @HTML.Builder content: () -> some HTML.View
    ) -> some HTML.View {
        WHATWG.HTML.Button.Element(
            type: .submit,
            disabled: disabled,
            form: form,
            name: name,
            value: value,
            autofocus: autofocus,
            formaction: formaction,
            formenctype: formenctype,
            formmethod: formmethod,
            formnovalidate: formnovalidate,
            formtarget: formtarget,
            popovertarget: popovertarget,
            popovertargetaction: popovertargetaction
        ) {
            content()
        }
    }
}

extension WHATWG.HTML.Button.Element {
    public func callAsFunction(
        @HTML.Builder _ content: () -> some HTML.View
    ) -> some HTML.View {
        HTML.Tag.Element(for: Self.self) { content() }
            .type(self.type)
            .disabled(self.disabled)
            .form(self.form)
            .name(self.name)
            .value(self.value)
            .autofocus(self.autofocus)
            .formAction(self.formaction)
            .formEncType(self.formenctype)
            .formMethod(self.formmethod)
            .formNovalidate(self.formnovalidate)
            .formTarget(self.formtarget)
            .popovertarget(self.popovertarget)
            .popovertargetaction(self.popovertargetaction)
    }
}
