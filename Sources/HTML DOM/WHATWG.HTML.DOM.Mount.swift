#if DOM
    import Observer
    import Ordinal
    import Renderer
    import Renderer_Document
    import Sequence
    import WHATWG_DOM

    extension WHATWG.HTML.DOM {

        public final class Mount {

            let host: WHATWG.HTML.DOM.Host

            let render: (inout Renderer.Document.Context) -> Void

            var batch: WHATWG.HTML.DOM.Batch

            let root: WHATWG.HTML.DOM.Live

            var styles: [WHATWG.HTML.Style.Rule: String]

            public private(set) var renders: Int

            var dirty: Bool

            init(
                selector: String,
                host: WHATWG.HTML.DOM.Host,
                render: @escaping (inout Renderer.Document.Context) -> Void
            ) {
                self.host = host
                self.render = render
                var batch = WHATWG.HTML.DOM.Batch()
                let node = batch.select(selector)
                batch.clear(node)
                self.batch = batch
                self.root = WHATWG.HTML.DOM.Live(node: node, name: "#root", key: nil)
                self.styles = [:]
                self.renders = 0
                self.dirty = true
            }
        }
    }

    extension WHATWG.HTML.DOM.Mount {

        public func update() {
            dirty = false
            renders += 1
            let sink = WHATWG.HTML.DOM.Sink(style: { self.register($0) })
            let index = unsafe WHATWG.HTML.DOM.Runtime.shared.index(of: self)
            Observer.Tracking.run(
                {
                    var context = sink.context
                    render(&context)
                },
                onChange: { unsafe WHATWG.HTML.DOM.Runtime.shared.invalidate(index) }
            )
            reconcile(root, sink.children)
            if !batch.isEmpty { host.flush(batch.drain()) }
        }

        func register(_ rule: WHATWG.HTML.Style.Rule) -> String {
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

    extension WHATWG.HTML.DOM.Mount {

        func create(_ virtual: WHATWG.HTML.DOM.Virtual) -> WHATWG.HTML.DOM.Live {
            if virtual.name == WHATWG.HTML.DOM.Virtual.text {
                let live = WHATWG.HTML.DOM.Live(node: batch.text(virtual.data), name: virtual.name, key: virtual.key)
                live.data = virtual.data
                return live
            }
            let live = WHATWG.HTML.DOM.Live(node: batch.element(virtual.name), name: virtual.name, key: virtual.key)
            patch(live, virtual)
            return live
        }

        func destroy(_ live: WHATWG.HTML.DOM.Live, detach: Bool) {
            for listener in live.listeners { unsafe WHATWG.HTML.DOM.Runtime.shared.remove(listener.id) }
            for child in live.children { destroy(child, detach: false) }
            if detach { batch.remove(live.node) } else { batch.release(live.node) }
        }

        func patch(_ live: WHATWG.HTML.DOM.Live, _ virtual: WHATWG.HTML.DOM.Virtual) {
            if live.name == WHATWG.HTML.DOM.Virtual.text {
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

        func attributes(_ live: WHATWG.HTML.DOM.Live, _ attributes: [(name: String, value: String)]) {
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

        func listeners(_ live: WHATWG.HTML.DOM.Live, _ listeners: [Renderer.Document.Listener]) {
            let host = self.host
            var kept: [(event: WHATWG.DOM.Event, id: Int32)] = []
            let old = live.listeners
            var pool: [String: [Int]] = [:]
            for index in old.indices.reversed() { pool[old[index].event.type, default: []].append(index) }
            var taken = Set<Int>()
            for listener in listeners {
                let handle = listener.handle
                let handler: (Renderer.Document.Event) -> Void = { _ in
                    let target = host.target()
                    handle(Renderer.Document.Event(value: target.value, checked: target.checkedness == .checked))
                }
                if let index = pool[listener.name]?.popLast() {
                    taken.insert(index)
                    let reused = old[index]
                    unsafe WHATWG.HTML.DOM.Runtime.shared.replace(reused.id, with: handler)
                    kept.append(reused)
                } else {
                    let id = unsafe WHATWG.HTML.DOM.Runtime.shared.register(handler)
                    batch.listen(WHATWG.DOM.Event(listener.name), id, on: live.node)
                    kept.append((WHATWG.DOM.Event(listener.name), id))
                }
            }
            for index in old.indices where !taken.contains(index) {
                let stale = old[index]
                batch.ignore(stale.event, stale.id, on: live.node)
                unsafe WHATWG.HTML.DOM.Runtime.shared.remove(stale.id)
            }
            live.listeners = kept
        }

        func reconcile(_ parent: WHATWG.HTML.DOM.Live, _ virtuals: [WHATWG.HTML.DOM.Virtual]) {
            let old = parent.children
            let difference = Sequence.Difference.Keyed(
                old: old.map { $0.key },
                new: virtuals.map { $0.key }
            ) { from, to in
                old[Int(bitPattern: from)].name == virtuals[Int(bitPattern: to)].name
            }
            for index in difference.removed {
                destroy(old[Int(bitPattern: index)], detach: true)
            }
            var children = [WHATWG.HTML.DOM.Live?](repeating: nil, count: virtuals.count)
            var anchor: WHATWG.HTML.DOM.Node? = nil
            for index in virtuals.indices.reversed() {
                let live: WHATWG.HTML.DOM.Live
                switch difference.placements[index] {
                case .kept(let source):
                    live = old[Int(bitPattern: source)]
                    patch(live, virtuals[index])

                case .moved(let source):
                    live = old[Int(bitPattern: source)]
                    patch(live, virtuals[index])
                    batch.insert(live.node, into: parent.node, before: anchor)

                case .inserted:
                    live = create(virtuals[index])
                    batch.insert(live.node, into: parent.node, before: anchor)
                }
                children[index] = live
                anchor = live.node
            }
            parent.children = children.compactMap { $0 }
        }
    }
#endif
