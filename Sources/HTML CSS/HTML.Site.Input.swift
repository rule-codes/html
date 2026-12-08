#if CSS
    import CSS
    public import HTML

    extension HTML.Site {
        /// A field of a form with its label, a hint under the label and, after a failed try, what was wrong. The
        /// hint and the problem are tied to the field, so a screen reader reads them with it.
        public struct Input: Sendable, Hashable {
            public var label: String
            public var name: String
            public var id: String
            public var value: String
            public var kind: Kind
            public var hint: String?
            public var problem: Problem?
            public var requirement: Requirement
            public var focus: Focus

            public init(
                _ label: String,
                name: String,
                id: String? = nil,
                value: String = "",
                kind: Kind = .text,
                hint: String? = nil,
                problem: Problem? = nil,
                requirement: Requirement = .required,
                focus: Focus = .waiting
            ) {
                self.label = label
                self.name = name
                self.id = id ?? name
                self.value = value
                self.kind = kind
                self.hint = hint
                self.problem = problem
                self.requirement = requirement
                self.focus = focus
            }
        }
    }

    extension HTML.Site.Input {
        /// What the field takes, which decides its keyboard, what the browser may fill in and how it is drawn.
        public enum Kind: Sendable, Hashable {
            /// A line of text.
            case text
            /// A person's name, at most sixty characters.
            case name
            /// An email address that also names the account a passkey signs in to.
            case email
            /// A code of digits sent to the reader.
            case code
            /// A code to keep, written in a typewriter face.
            case recovery
            /// A day of the calendar.
            case day
            /// The name of an account at another service, which the browser does not fill in.
            case handle
            /// A secret for another service, such as its password: hidden as it is typed, and not filled in or kept
            /// by the browser.
            case secret
            /// Text of more than one line, at most `limit` characters.
            case paragraph(limit: Int)
        }

        /// Whether the form can be sent with the field empty.
        public enum Requirement: Sendable, Hashable {
            case required
            case optional
        }

        /// Whether the field takes the keyboard when the page opens. A field with a problem always does.
        public enum Focus: Sendable, Hashable {
            case taken
            case waiting
        }

        /// What was wrong with what was given, and the word a screen reader says before it.
        public struct Problem: Sendable, Hashable {
            public var text: String
            public var prefix: String

            public init(_ text: String, prefix: String) {
                self.text = text
                self.prefix = prefix
            }
        }
    }

    extension HTML.Site.Input: HTML.View {
        public var body: some HTML.View {
            HTML.div {
                HTML.Tag.Element(for: HTML.Label.Element.self) { label }
                    .attribute("for", id)
                if let hint {
                    HTML.p { hint }.class(HTML.Site.Class.hint).attribute("id", id + "-hint")
                }
                if let problem {
                    HTML.p {
                        HTML.span { problem.prefix }.class(HTML.Site.Class.unseen)
                        problem.text
                    }
                    .class(HTML.Site.Class.error)
                    .attribute("id", id + "-error")
                    .attribute("role", "alert")
                }
                switch kind {
                case .paragraph(let limit):
                    HTML.Tag.Element(for: HTML.Textarea.Element.self) { value }
                        .class(HTML.Site.Class.entry)
                        .attribute("id", id)
                        .attribute("name", name)
                        .attribute("rows", "3")
                        .attribute("maxlength", "\(limit)")
                        .attribute("required", requirement == .required ? "required" : nil)
                        .attribute("aria-describedby", described)
                        .attribute("aria-invalid", problem == nil ? nil : "true")
                        .attribute("autofocus", focus == .taken || problem != nil ? "autofocus" : nil)
                default:
                    HTML.Tag.Element(for: HTML.Input.Element.self) { HTML.Empty() }
                        .class(look)
                        .attribute("id", id)
                        .attribute("name", name)
                        .attribute("type", type)
                        .attribute("value", value)
                        .attribute("autocomplete", completion)
                        .attribute("inputmode", mode)
                        .attribute("autocapitalize", spelled ? "none" : nil)
                        .attribute("spellcheck", spelled ? "false" : nil)
                        .attribute("maxlength", kind == .name ? "60" : nil)
                        .attribute("required", requirement == .required ? "required" : nil)
                        .attribute("aria-describedby", described)
                        .attribute("aria-invalid", problem == nil ? nil : "true")
                        .attribute("autofocus", focus == .taken || problem != nil ? "autofocus" : nil)
                }
            }
            .class(problem == nil ? [HTML.Site.Class.input] : [HTML.Site.Class.input, HTML.Site.Class.wrong])
        }

        var type: String {
            switch kind {
            case .email: "email"
            case .day: "date"
            case .secret: "password"
            case .text, .name, .code, .recovery, .handle, .paragraph: "text"
            }
        }

        var completion: String? {
            switch kind {
            case .email: "username webauthn"
            case .code: "one-time-code"
            case .recovery, .name, .handle, .secret: "off"
            case .text, .day, .paragraph: nil
            }
        }

        var mode: String? {
            switch kind {
            case .email: "email"
            case .code: "numeric"
            case .text, .name, .recovery, .day, .handle, .secret, .paragraph: nil
            }
        }

        var spelled: Bool {
            switch kind {
            case .email, .code, .recovery, .handle, .secret: true
            case .text, .name, .day, .paragraph: false
            }
        }

        var look: [HTML.Class.Name] {
            switch kind {
            case .code: [HTML.Site.Class.entry, HTML.Site.Class.digits]
            case .recovery: [HTML.Site.Class.entry, HTML.Site.Class.typed]
            case .text, .name, .email, .day, .handle, .secret, .paragraph: [HTML.Site.Class.entry]
            }
        }

        var described: String? {
            let ids = (hint == nil ? [] : [id + "-hint"]) + (problem == nil ? [] : [id + "-error"])
            return ids.isEmpty ? nil : ids.joined(separator: " ")
        }
    }
#endif
