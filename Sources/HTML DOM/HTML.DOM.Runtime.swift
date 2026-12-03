#if DOM
    import Renderer
    import Renderer_Document

    extension WHATWG.HTML.DOM {

        public final class Runtime {

            var mounts: [WHATWG.HTML.DOM.Mount]

            var handlers: [Int32: (Renderer.Document.Event) -> Void]

            var next: Int32

            var free: [Int32]

            var pending: Bool

            var timers: [Int32: () -> Void]

            var token: Int32

            init() {
                self.mounts = []
                self.handlers = [:]
                self.next = 1
                self.free = []
                self.pending = false
                self.timers = [:]
                self.token = 1
            }
        }
    }

    extension WHATWG.HTML.DOM.Runtime {

        // WHY: a WebAssembly module in a page runs on the page's one thread; the page's events and microtasks are its only callers, one at a time.
        nonisolated(unsafe) public static let shared = WHATWG.HTML.DOM.Runtime()
    }

    extension WHATWG.HTML.DOM.Runtime {

        public var listeners: Int { handlers.count }

        func install(_ mount: WHATWG.HTML.DOM.Mount) {
            mounts.append(mount)
            unsafe WHATWG.HTML.DOM.Loop.dispatch = { id in
                unsafe WHATWG.HTML.DOM.Runtime.shared.dispatch(id)
            }
            unsafe WHATWG.HTML.DOM.Loop.tick = {
                unsafe WHATWG.HTML.DOM.Runtime.shared.tick()
            }
        }

        func index(of mount: WHATWG.HTML.DOM.Mount) -> Int {
            mounts.firstIndex { $0 === mount } ?? -1
        }

        func invalidate(_ index: Int) {
            guard mounts.indices.contains(index) else { return }
            mounts[index].dirty = true
            guard !pending else { return }
            pending = true
            mounts[index].host.schedule()
        }

        public func tick() {
            pending = false
            for mount in mounts where mount.dirty {
                mount.update()
            }
        }

        public func unmount() {
            mounts.removeAll()
            handlers.removeAll()
            free.removeAll()
            next = 1
            pending = false
            timers.removeAll()
            token = 1
        }

        func register(_ handler: @escaping (Renderer.Document.Event) -> Void) -> Int32 {
            let id: Int32
            if let reused = free.popLast() {
                id = reused
            } else {
                id = next
                next += 1
            }
            handlers[id] = handler
            return id
        }

        func replace(_ id: Int32, with handler: @escaping (Renderer.Document.Event) -> Void) {
            handlers[id] = handler
        }

        func remove(_ id: Int32) {
            handlers[id] = nil
            free.append(id)
        }

        func dispatch(_ id: Int32) {
            handlers[id]?(Renderer.Document.Event())
        }
    }

    extension WHATWG.HTML.DOM.Runtime {

        public var elapsed: Duration {
            host.elapsed()
        }

        public var scheduled: Int { timers.count }

        public func after(_ delay: Duration, _ body: @escaping () -> Void) {
            let token = self.token
            self.token &+= 1
            timers[token] = body
            host.timer(delay, token)
        }

        public func fire(_ token: Int32) {
            timers.removeValue(forKey: token)?()
        }

        var host: WHATWG.HTML.DOM.Host {
            if let mount = mounts.last { return mount.host }
            #if arch(wasm32)
                return WHATWG.HTML.DOM.Host.browser
            #else
                return WHATWG.HTML.DOM.Host(flush: { _ in }, schedule: {}, target: { WHATWG.HTML.DOM.Target() })
            #endif
        }
    }
#endif
