#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import Testing

    #if canImport(JavaScriptCore)
        import JavaScriptCore

        enum `Finder Script Tests` {}

        extension `Finder Script Tests` {
            @Suite enum Test {
                @Suite struct Unit {}
                @Suite struct `Edge Case` {}
            }

            static func quoted(_ text: String) -> String {
                let escaped =
                    text
                    .replacing("\\", with: "\\\\")
                    .replacing("\"", with: "\\\"")
                    .replacing("\n", with: "\\n")
                    .replacing("\r", with: "\\r")
                return "\"" + escaped + "\""
            }

            static func finder(source: String = "/finder", recent: String? = nil) -> HTML.Site.Finder {
                .init(
                    action: "/search",
                    source: source,
                    recent: recent,
                    labels: .init(
                        name: "Search",
                        placeholder: "Search",
                        close: "Close",
                        move: "to move",
                        open: "to open",
                        shut: "to close",
                        unavailable: "Search is not available right now"
                    )
                )
            }

            static func answer(_ words: String, _ addresses: [String], kind: String? = "Page", line: String? = nil) throws -> String {
                try String(
                    HTML.Site.Finder.Answer(words: words, none: "Nothing matches.", line: line) {
                        addresses.map { address in
                            HTML.Site.Finder.Option(address, name: "Name of " + address, note: "A note", kind: kind)
                        }
                    }
                )
            }

            static let above =
                "[dialog.querySelector('.site-fline').textContent, dialog.querySelector('.site-fline').hidden, dialog.querySelector('.site-fnone').textContent]"

            static func start() throws -> String {
                try String(HTML.Site.Finder.Start { HTML.p { "Go to" } })
            }

            static func panel(_ finder: HTML.Site.Finder, stored: String? = nil) throws -> JSContext {
                let context = try #require(JSContext())
                let view = try String(HTML.Site.Finder.View(finder))
                let markup = view.prefix(upTo: try #require(view.firstRange(of: "<script>")).lowerBound)
                context.evaluateScript(browser)
                if let stored {
                    context.evaluateScript("kept.set('site-finder-recent', \(quoted(stored)))")
                }
                context.evaluateScript("mount(\(quoted(String(markup))))")
                context.evaluateScript(HTML.Site.Finder.Script.source.description)
                context.evaluateScript("opener()")
                return context
            }

            static func read(_ context: JSContext, _ script: String) -> String {
                context.evaluateScript("JSON.stringify(\(script))")?.toString() ?? ""
            }

            static let browser = #"""
                var now = 0, clock = [], ids = 0, requests = [], opened = [], submitted = [], kept = new Map(), writes = 0;
                var setTimeout = (run, wait) => { ids += 1; clock.push({ id: ids, at: now + wait, run }); return ids; };
                var clearTimeout = (id) => { clock = clock.filter((t) => t.id !== id); };
                var advance = (by) => {
                  const end = now + by;
                  for (;;) {
                    const due = clock.filter((t) => t.at <= end).sort((a, b) => a.at - b.at)[0];
                    if (!due) break;
                    clearTimeout(due.id); now = due.at; due.run();
                  }
                  now = end;
                };
                var fetch = (url) => new Promise((resolve) => { requests.push({ url, resolve }); });
                var respond = (index, body, ok = true) => { requests[index].resolve({ ok, status: ok ? 200 : 500, text: () => Promise.resolve(body) }); };
                var localStorage = {
                  getItem: (k) => kept.has(k) ? kept.get(k) : null,
                  setItem: (k, v) => { writes += 1; kept.set(k, String(v)); },
                  removeItem: (k) => { kept.delete(k); }
                };
                var matches = (e, selector) => {
                  const m = selector.match(/^([a-z]*)(\.[\w-]+)?(\[([\w-]+)(=([\w-]+))?\])?$/);
                  return (!m[1] || e.tag === m[1]) && (!m[2] || (e.getAttribute("class") || "").split(" ").includes(m[2].slice(1)))
                    && (!m[4] || (e.hasAttribute(m[4]) && (!m[6] || e.getAttribute(m[4]) === m[6])));
                };
                class Element {
                  constructor(tag) { this.tag = tag; this.attributes = new Map(); this.nodes = []; this.parent = null; this.heard = {}; this.typed = null; }
                  get children() { return this.nodes.filter((n) => typeof n !== "string"); }
                  getAttribute(name) { return this.attributes.has(name) ? this.attributes.get(name) : null; }
                  setAttribute(name, value) { this.attributes.set(name, String(value)); }
                  removeAttribute(name) { this.attributes.delete(name); }
                  hasAttribute(name) { return this.attributes.has(name); }
                  get id() { return this.getAttribute("id") || ""; }
                  set id(value) { this.setAttribute("id", value); }
                  get hidden() { return this.hasAttribute("hidden"); }
                  set hidden(value) { if (value) this.setAttribute("hidden", ""); else this.removeAttribute("hidden"); }
                  get value() { return this.typed ?? this.getAttribute("value") ?? ""; }
                  set value(value) { this.typed = value; }
                  get textContent() { return this.nodes.map((n) => typeof n === "string" ? n : n.textContent).join(""); }
                  set textContent(value) { this.nodes = [String(value)]; }
                  appendChild(node) {
                    if (typeof node !== "string") {
                      if (node.parent) node.parent.nodes = node.parent.nodes.filter((n) => n !== node);
                      node.parent = this;
                    }
                    this.nodes.push(node);
                    return node;
                  }
                  prepend(node) {
                    if (node.parent) node.parent.nodes = node.parent.nodes.filter((n) => n !== node);
                    node.parent = this;
                    this.nodes.unshift(node);
                  }
                  replaceChildren(...nodes) {
                    this.children.forEach((n) => { n.parent = null; });
                    this.nodes = [];
                    nodes.forEach((n) => this.appendChild(n));
                  }
                  querySelectorAll(selector) { return this.children.flatMap((n) => (matches(n, selector) ? [n] : []).concat(n.querySelectorAll(selector))); }
                  querySelector(selector) { return this.querySelectorAll(selector)[0] || null; }
                  closest(selector) { return matches(this, selector) ? this : this.parent ? this.parent.closest(selector) : null; }
                  addEventListener(name, run) { (this.heard[name] ||= []).push(run); }
                  dispatch(name, detail = {}) {
                    const event = { target: this, prevented: false, preventDefault() { this.prevented = true; }, ...detail };
                    for (let at = this; at; at = at.parent) (at.heard[name] || []).forEach((run) => run(event));
                    return event;
                  }
                  click() {
                    const event = this.dispatch("click", { clientX: 0, clientY: 0 });
                    if (!event.prevented && this.tag === "a") opened.push(this.getAttribute("href"));
                  }
                  showModal() { this.open = true; }
                  close() { this.open = false; this.dispatch("close"); }
                  getBoundingClientRect() { return { left: 0, top: 0, right: 600, bottom: 600 }; }
                  requestSubmit() { submitted.push(field.value); }
                  focus() {}
                  select() {}
                  scrollIntoView() {}
                }
                var parse = (text) => {
                  const root = new Element("root"), stack = [root];
                  const plain = (s) => s.replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, "\"").replace(/&#39;/g, "'").replace(/&amp;/g, "&");
                  const tokens = /<!doctype[^>]*>|<\/[\w-]+\s*>|<([\w-]+)((?:\s+[^\s=\/>]+(?:="[^"]*")?)*)\s*(\/?)>|([^<]+)/gi;
                  for (const token of text.matchAll(tokens)) {
                    const top = stack[stack.length - 1];
                    if (token[1]) {
                      const e = new Element(token[1]);
                      for (const a of token[2].matchAll(/([^\s=]+)(?:="([^"]*)")?/g)) e.setAttribute(a[1], plain(a[2] || ""));
                      top.appendChild(e);
                      if (!token[3] && !/^(input|br|hr|meta|img)$/.test(e.tag)) stack.push(e);
                    } else if (token[4]) top.appendChild(plain(token[4]));
                    else if (token[0].startsWith("</")) stack.pop();
                  }
                  return root;
                };
                var page, dialog, field, link;
                var document = {
                  body: null,
                  activeElement: null,
                  getElementById: (id) => page.querySelector("[id=" + id + "]"),
                  querySelectorAll: (selector) => page.querySelectorAll(selector),
                  addEventListener: () => {},
                  createElement: (tag) => {
                    if (tag !== "template") return new Element(tag);
                    let content = new Element("root");
                    return { get content() { return content; }, set innerHTML(text) { content = parse(text); } };
                  }
                };
                var mount = (markup) => {
                  page = parse("<a data-site-finder href=\"/search\"></a>" + markup);
                  dialog = page.querySelector("dialog");
                  field = dialog.querySelector("input");
                  link = page.querySelector("a");
                };
                var opener = () => link.dispatch("click");
                var type = (words) => { field.value = words; field.dispatch("input"); };
                var press = (key) => {
                  const event = field.dispatch("keydown", { key });
                  if (key === "Enter" && !event.prevented) submitted.push(field.value);
                };
                var listed = () => dialog.querySelector("[role=listbox]").querySelectorAll(".site-fopt").map((o) => o.getAttribute("href"));
                var selected = () => dialog.querySelectorAll("[aria-selected=true]").map((o) => o.getAttribute("href"));
                var said = () => dialog.querySelector("[role=status]").textContent;
                """#
        }

        extension `Finder Script Tests`.Test.Unit {
            typealias Tests = `Finder Script Tests`

            @Test
            func `The panel asks for no list of rows, and asks for the words after a pause in typing`() throws {
                let panel = try Tests.panel(Tests.finder())
                #expect(Tests.read(panel, "requests.map((r) => r.url)") == #"["/finder"]"#)
                panel.evaluateScript("respond(0, \(Tests.quoted(try Tests.start())))")
                #expect(Tests.read(panel, "[listed(), dialog.querySelector('.site-fbefore').textContent]") == #"[[],"Go to"]"#)
                panel.evaluateScript("type('bu'); advance(60); type('buf f'); advance(99)")
                #expect(Tests.read(panel, "requests.length") == "1")
                panel.evaluateScript("advance(1)")
                #expect(Tests.read(panel, "requests[1].url") == #""/finder?q=buf%20f""#)
            }

            @Test
            func `A source with a query of its own keeps it beside the words`() throws {
                let panel = try Tests.panel(Tests.finder(source: "/finder?v=1"))
                panel.evaluateScript("type('a'); advance(100)")
                #expect(Tests.read(panel, "requests.map((r) => r.url)") == #"["/finder?v=1","/finder?v=1&q=a"]"#)
            }

            @Test
            func `The rows of an answer are one list with the first chosen, and the arrows move`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('name'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("name", ["/a", "/b", "/c"]))))")
                #expect(Tests.read(panel, "[listed(), selected()]") == #"[["/a","/b","/c"],["/a"]]"#)
                #expect(Tests.read(panel, "dialog.querySelector('strong').textContent") == #""Name""#)
                panel.evaluateScript("press('ArrowDown')")
                #expect(Tests.read(panel, "selected()") == #"["/b"]"#)
                panel.evaluateScript("press('ArrowUp'); press('ArrowUp')")
                #expect(Tests.read(panel, "selected()") == #"["/c"]"#)
                panel.evaluateScript("press('Enter')")
                #expect(Tests.read(panel, "[opened, submitted]") == #"[["/c"],[]]"#)
            }

            @Test
            func `A line an answer brings stands above its rows and is told, and the next answer replaces both`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('nmae'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("nmae", ["/a"], line: #"No "nmae" <here>. Nearest:"#))))")
                #expect(Tests.read(panel, Tests.above) == #"["No \"nmae\" <here>. Nearest:",false,""]"#)
                #expect(Tests.read(panel, "[said(), listed(), selected()]") == #"["No \"nmae\" <here>. Nearest:",["/a"],["/a"]]"#)
                panel.evaluateScript("type('name'); advance(100)")
                panel.evaluateScript("respond(2, \(Tests.quoted(try Tests.answer("name", ["/b"]))))")
                #expect(Tests.read(panel, Tests.above) == #"["",true,""]"#)
                #expect(Tests.read(panel, "[said(), listed()]") == #"["",["/b"]]"#)
            }

            @Test
            func `The arrows and Return pass the line by, and it is never a recent item`() throws {
                let panel = try Tests.panel(Tests.finder(recent: "Recent"))
                panel.evaluateScript("type('nmae'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("nmae", ["/a", "/b"], line: "Nearest:"))))")
                panel.evaluateScript("press('ArrowDown'); press('ArrowDown')")
                #expect(Tests.read(panel, "selected()") == #"["/a"]"#)
                panel.evaluateScript("press('ArrowUp'); press('Enter'); dialog.querySelector('.site-fline').click(); type('')")
                #expect(Tests.read(panel, "[opened, listed()]") == #"[["/b"],["/b"]]"#)
                #expect(Tests.read(panel, Tests.above) == #"["",true,""]"#)
            }

            @Test
            func `An answer with a line and no rows shows the line and not the nothing text`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('zz'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("zz", [], line: "Try fewer words."))))")
                #expect(Tests.read(panel, Tests.above) == #"["Try fewer words.",false,""]"#)
                #expect(Tests.read(panel, "said()") == #""Try fewer words.""#)
            }

            @Test
            func `An answer that arrives out of order brings no line`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('a'); advance(100); type('ab'); advance(100)")
                panel.evaluateScript("respond(2, \(Tests.quoted(try Tests.answer("ab", ["/new"]))))")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("a", ["/old"], line: "Nearest:"))))")
                #expect(Tests.read(panel, Tests.above) == #"["",true,""]"#)
                #expect(Tests.read(panel, "listed()") == #"["/new"]"#)
            }

            @Test
            func `Return straight after typing opens the first result for those words, never a row of earlier words`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('a'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("a", ["/earlier"]))))")
                panel.evaluateScript("type('ab'); press('Enter')")
                #expect(Tests.read(panel, "[opened, submitted, listed(), requests[2].url]") == #"[[],[],["/earlier"],"/finder?q=ab"]"#)
                panel.evaluateScript("respond(2, \(Tests.quoted(try Tests.answer("ab", ["/first", "/second"]))))")
                #expect(Tests.read(panel, "[opened, submitted]") == #"[["/first"],[]]"#)
                panel.evaluateScript("advance(5000)")
                #expect(Tests.read(panel, "submitted") == "[]")
            }

            @Test
            func `Return with no answer after one second submits the form, and the late answer opens nothing`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('ab'); press('Enter'); advance(999)")
                #expect(Tests.read(panel, "submitted") == "[]")
                panel.evaluateScript("advance(1)")
                #expect(Tests.read(panel, "submitted") == #"["ab"]"#)
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("ab", ["/a"]))))")
                #expect(Tests.read(panel, "opened") == "[]")
            }

            @Test
            func `An answer that arrives after a newer one is dropped, and the old rows stay until the new ones arrive`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('a'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("a", ["/a"]))))")
                panel.evaluateScript("type('ab'); advance(100); type('abc'); advance(100)")
                #expect(Tests.read(panel, "listed()") == #"["/a"]"#)
                panel.evaluateScript("respond(3, \(Tests.quoted(try Tests.answer("abc", ["/new"]))))")
                panel.evaluateScript("respond(2, \(Tests.quoted(try Tests.answer("ab", ["/old"]))))")
                #expect(Tests.read(panel, "listed()") == #"["/new"]"#)
            }

            @Test
            func `With recent items off the browser keeps nothing, and what was kept before is removed`() throws {
                let panel = try Tests.panel(Tests.finder(), stored: #"[{"h":"/x","n":"X","s":"","k":"Page"}]"#)
                #expect(Tests.read(panel, "[listed(), kept.size]") == "[[],0]")
                panel.evaluateScript("type('a'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("a", ["/a"]))))")
                panel.evaluateScript("press('Enter')")
                #expect(Tests.read(panel, "[opened, writes, kept.size]") == #"[["/a"],0,0]"#)
            }

            @Test
            func `With recent items on, the last five opened rows of a kind show before typing`() throws {
                let panel = try Tests.panel(Tests.finder(recent: "Recent"))
                #expect(Tests.read(panel, "dialog.querySelector('.site-frecent').hidden") == "true")
                panel.evaluateScript("type('a'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("a", ["/1", "/2", "/3", "/4", "/5", "/6"]))))")
                panel.evaluateScript("dialog.querySelector('[role=listbox]').children.forEach((o) => o.click())")
                panel.evaluateScript("type('b'); advance(100)")
                panel.evaluateScript("respond(2, \(Tests.quoted(try Tests.answer("b", ["/all"], kind: nil))))")
                panel.evaluateScript("press('Enter'); type('')")
                #expect(Tests.read(panel, "listed()") == #"["/6","/5","/4","/3","/2"]"#)
                #expect(Tests.read(panel, "[selected(), dialog.querySelector('.site-frecent').hidden]") == "[[],false]")
                panel.evaluateScript("press('ArrowDown'); press('Enter')")
                #expect(Tests.read(panel, "opened[opened.length - 1]") == #""/6""#)
            }
        }

        extension `Finder Script Tests`.Test.`Edge Case` {
            typealias Tests = `Finder Script Tests`

            @Test(arguments: [
                "<!doctype html><html><body><a class=\"site-fopt\" href=\"/evil\">x</a></body></html>",
                "<div><a class=\"site-fopt\" href=\"/evil\">x</a></div>",
                "<div data-site-finder-answer=\"other\"><a class=\"site-fopt\" href=\"/evil\">x</a></div>",
                "<div data-site-finder-answer=\"ab\"></div><a class=\"site-fopt\" href=\"/evil\">x</a>",
                "",
            ])
            func `An answer without the mark for the words is never inserted, and Return submits the form`(_ body: String) throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('ab'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(body)))")
                #expect(Tests.read(panel, "[listed(), said()]") == #"[[],"Search is not available right now"]"#)
                panel.evaluateScript("press('Enter')")
                #expect(Tests.read(panel, "[opened, submitted]") == #"[[],["ab"]]"#)
            }

            @Test
            func `A failed answer is not inserted, and a start state without the mark neither`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("respond(0, '<p>Go to</p>')")
                #expect(Tests.read(panel, "[dialog.querySelector('.site-fbefore').textContent, said()]") == #"["","Search is not available right now"]"#)
                panel.evaluateScript("type('ab'); advance(100)")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("ab", ["/a"]))), false)")
                #expect(Tests.read(panel, "listed()") == "[]")
            }

            @Test
            func `Return on an answer without rows says so and submits the form`() throws {
                let panel = try Tests.panel(Tests.finder())
                panel.evaluateScript("type('zz'); press('Enter')")
                panel.evaluateScript("respond(1, \(Tests.quoted(try Tests.answer("zz", []))))")
                #expect(Tests.read(panel, "[said(), opened, submitted]") == #"["Nothing matches.",[],["zz"]]"#)
            }

            @Test
            func `A kept address with a scheme other than the web's is not shown`() throws {
                let panel = try Tests.panel(
                    Tests.finder(recent: "Recent"),
                    stored: #"[{"h":"javascript:alert(1)","n":"X","s":"","k":"Page"},{"h":"/y","n":"Y","s":"","k":"Page"}]"#
                )
                #expect(Tests.read(panel, "listed()") == #"["/y"]"#)
            }
        }
    #endif
#endif
