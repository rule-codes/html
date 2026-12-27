#if DOM
    public import HTML
    import Observer
    import Ordinal
    import Renderer
    import Renderer_Document
    import Sequence
    import WHATWG_DOM

    extension HTML.DOM {

        @MainActor
        public final class Mount {

            let host: HTML.DOM.Host

            let render: (inout Renderer.Document.Context) -> Void

            var batch: HTML.DOM.Batch

            let root: HTML.DOM.Live

            var styles: [HTML.Style.Rule: String]

            public private(set) var renders: Int

            let signal: HTML.DOM.Signal

            init(
                selector: String,
                host: HTML.DOM.Host,
                render: @escaping (inout Renderer.Document.Context) -> Void
            ) {
                self.host = host
                self.render = render
                var batch = HTML.DOM.Batch()
                let node = batch.select(selector)
                batch.clear(node)
                self.batch = batch
                self.root = HTML.DOM.Live(node: node, name: "#root", key: nil)
                self.styles = [:]
                self.renders = 0
                self.signal = HTML.DOM.Signal(schedule: host.schedule)
            }
        }
    }

    extension HTML.DOM.Mount {

        public func update() {
            signal.lower()
            renders += 1
            let sink = HTML.DOM.Sink(style: { self.register($0) })
            let signal = self.signal
            Observer.Tracking.run(
                {
                    var context = sink.context
                    render(&context)
                },
                onChange: { signal.raise() }
            )
            reconcile(root, sink.children)
            if !batch.isEmpty { host.flush(batch.drain()) }
        }

        func register(_ rule: HTML.Style.Rule) -> String {
            if let existing = styles[rule] { return existing }
            let name = "\(rule.propertyName)-\(styles.count)"
            styles[rule] = name
            var selector = ""
            if let prefix = rule.selector { selector += String(prefix) + " " }
            selector += "." + name
            if let pseudo = rule.pseudo { selector += String(pseudo) }
            var text = selector + "{" + rule.declaration + "}"
            if let enclosing = rule.enclosing { text = String(enclosing) + "{" + text + "}" }
            batch.style(text)
            return name
        }
    }

    extension HTML.DOM.Mount {

        func create(_ virtual: HTML.DOM.Virtual) -> HTML.DOM.Live {
            if virtual.name == HTML.DOM.Virtual.text {
                let live = HTML.DOM.Live(node: batch.text(virtual.data), name: virtual.name, key: virtual.key)
                live.data = virtual.data
                return live
            }
            let live = HTML.DOM.Live(node: batch.element(virtual.name), name: virtual.name, key: virtual.key)
            patch(live, virtual)
            return live
        }

        func destroy(_ live: HTML.DOM.Live, detach: Bool) {
            for listener in live.listeners { HTML.DOM.Runtime.shared.remove(listener.id) }
            for child in live.children { destroy(child, detach: false) }
            if detach { batch.remove(live.node) } else { batch.release(live.node) }
        }

        func patch(_ live: HTML.DOM.Live, _ virtual: HTML.DOM.Virtual) {
            if live.name == HTML.DOM.Virtual.text {
                if live.data != virtual.data {
                    batch.data(virtual.data, on: live.node)
                    live.data = virtual.data
                }
                return
            }
            attributes(live, virtual.attributes)
            listeners(live, virtual.listeners)
            reconcile(live, virtual.children)
        }

        func attributes(_ live: HTML.DOM.Live, _ attributes: [(name: String, value: String)]) {
            let control = live.name == "input" || live.name == "textarea" || live.name == "select"
            var current: [String: String] = [:]
            for attribute in live.attributes where current[attribute.name] == nil { current[attribute.name] = attribute.value }
            var wanted: [String: String] = [:]
            for attribute in attributes where wanted[attribute.name] == nil { wanted[attribute.name] = attribute.value }
            for attribute in attributes {
                if control && attribute.name == "value" {
                    batch.value(attribute.value, on: live.node)
                } else if control && attribute.name == "checked" {
                    continue
                } else if current[attribute.name] != attribute.value {
                    batch.attribute(attribute.name, attribute.value, on: live.node)
                }
            }
            if control, let kind = wanted["type"], kind == "checkbox" || kind == "radio" {
                batch.checked(wanted["checked"] != nil ? .checked : .unchecked, on: live.node)
            }
            for old in live.attributes where !(control && (old.name == "value" || old.name == "checked")) {
                if wanted[old.name] == nil {
                    batch.attribute(old.name, nil, on: live.node)
                }
            }
            live.attributes = attributes
        }

        func listeners(_ live: HTML.DOM.Live, _ listeners: [Renderer.Document.Listener]) {
            let host = self.host
            var kept: [(event: WHATWG.DOM.Event, id: Int32)] = []
            let old = live.listeners
            var pool: [String: [(event: WHATWG.DOM.Event, id: Int32)]] = [:]
            for listener in old.reversed() { pool[listener.event.type, default: []].append(listener) }
            var taken = Set<Int32>()
            for listener in listeners {
                let handle = listener.handle
                let handler: (Renderer.Document.Event) -> Void = { _ in
                    let target = host.target()
                    handle(Renderer.Document.Event(value: target.value, checked: target.checkedness == .checked))
                }
                if let reused = pool[listener.name]?.popLast() {
                    taken.insert(reused.id)
                    HTML.DOM.Runtime.shared.replace(reused.id, with: handler)
                    kept.append(reused)
                } else {
                    let id = HTML.DOM.Runtime.shared.register(handler)
                    batch.listen(WHATWG.DOM.Event(listener.name), id, on: live.node)
                    kept.append((WHATWG.DOM.Event(listener.name), id))
                }
            }
            for stale in old where !taken.contains(stale.id) {
                batch.ignore(stale.event, stale.id, on: live.node)
                HTML.DOM.Runtime.shared.remove(stale.id)
            }
            live.listeners = kept
        }

        func reconcile(_ parent: HTML.DOM.Live, _ virtuals: [HTML.DOM.Virtual]) {
            let old = parent.children
            let difference = Sequence.Difference.Keyed(
                old: old.map { $0.key },
                new: virtuals.map { $0.key }
            ) { from, to in
                old[at: from]?.name == virtuals[at: to]?.name
            }
            for removed in difference.removed.compactMap({ old[at: $0] }) {
                destroy(removed, detach: true)
            }
            var children: [HTML.DOM.Live] = []
            children.reserveCapacity(virtuals.count)
            var anchor: HTML.DOM.Node? = nil
            for (virtual, placement) in zip(virtuals.reversed(), difference.placements.reversed()) {
                let live: HTML.DOM.Live
                if let kept = placement.source.flatMap({ old[at: $0] }) {
                    live = kept
                    patch(live, virtual)
                } else {
                    live = create(virtual)
                }
                if !placement.isKept { batch.insert(live.node, into: parent.node, before: anchor) }
                children.append(live)
                anchor = live.node
            }
            children.reverse()
            parent.children = children
        }
    }
#endif
