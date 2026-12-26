#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import Testing

    #if canImport(JavaScriptCore)
        import JavaScriptCore

        enum `Gallery Script Tests` {}

        extension `Gallery Script Tests` {
            @Suite enum Test {
                @Suite struct Unit {}
                @Suite struct `Edge Case` {}
            }

            static func shown() throws -> JSContext {
                let context = try #require(JSContext())
                context.evaluateScript(browser)
                context.evaluateScript(HTML.Site.Gallery.Script.source.description)
                context.evaluateScript(HTML.Site.Gallery.Script.source.description)
                return context
            }

            static func read(_ context: JSContext, _ script: String) -> String {
                context.evaluateScript("JSON.stringify(\(script))")?.toString() ?? ""
            }

            static let browser = #"""
                var listeners = [], requests = [], went = [], focused = [], answer = null;
                var window = {}, location = { assign: (url) => went.push(url) };
                const item = (name) => ({ name, querySelector: () => ({ focus: () => focused.push(name) }) });
                const gallery = (names, next) => {
                  const cards = names.map(item);
                  const link = next === null ? null : {
                    attributes: { href: next }, gone: false, href: "https://site.example" + next,
                    getAttribute(n) { return n in this.attributes ? this.attributes[n] : null; },
                    setAttribute(n, v) { this.attributes[n] = v; if (n === "href") this.href = "https://site.example" + v; },
                    removeAttribute(n) { delete this.attributes[n]; },
                    remove() { this.gone = true; },
                  };
                  const part = {
                    cards, link,
                    getAttribute: () => "packages",
                    querySelector: (s) => s === "ul" ? { append: (...more) => cards.push(...more) } : link,
                    querySelectorAll: () => cards,
                  };
                  if (link) link.closest = (s) => s === "[data-site-gallery]" ? part : link;
                  return part;
                };
                var document = {
                  addEventListener: (kind, run) => listeners.push(run),
                  importNode: (node) => node,
                };
                var DOMParser = function () {
                  this.parseFromString = () => ({ querySelectorAll: () => answer ? [answer] : [] });
                };
                var fetch = (url) => new Promise((resolve, reject) => requests.push({ url, resolve, reject }));
                var shown = gallery(["a", "b"], "/packages?from=30");
                const click = (more) => {
                  const event = Object.assign({ target: shown.link, button: 0, prevented: false, preventDefault() { this.prevented = true; } }, more);
                  listeners.forEach((run) => run(event));
                  return event.prevented;
                };
                const reply = (at, ok) => requests[at].resolve({ ok, text: () => Promise.resolve("") });
                """#
        }

        extension `Gallery Script Tests`.Test.Unit {
            @Test
            func `More adds the next cards in place and moves to the address after them`() throws {
                let context = try `Gallery Script Tests`.shown()
                #expect(`Gallery Script Tests`.read(context, "listeners.length") == "1")
                context.evaluateScript("answer = gallery(['c', 'd'], '/packages?from=60')")
                #expect(`Gallery Script Tests`.read(context, "click()") == "true")
                context.evaluateScript("reply(0, true)")
                #expect(`Gallery Script Tests`.read(context, "shown.cards.map((c) => c.name)") == #"["a","b","c","d"]"#)
                #expect(`Gallery Script Tests`.read(context, "shown.link.getAttribute('href')") == #""/packages?from=60""#)
                #expect(`Gallery Script Tests`.read(context, "[focused, went]") == #"[["c"],[]]"#)
            }

            @Test
            func `The last part takes the link away`() throws {
                let context = try `Gallery Script Tests`.shown()
                context.evaluateScript("answer = gallery(['c'], null); click(); reply(0, true)")
                #expect(`Gallery Script Tests`.read(context, "shown.link.gone") == "true")
            }
        }

        extension `Gallery Script Tests`.Test.`Edge Case` {
            @Test
            func `A second press while the first waits asks nothing`() throws {
                let context = try `Gallery Script Tests`.shown()
                context.evaluateScript("click(); click()")
                #expect(`Gallery Script Tests`.read(context, "requests.length") == "1")
            }

            @Test
            func `A press with a modifier or another button stays the browser's own`() throws {
                let context = try `Gallery Script Tests`.shown()
                #expect(`Gallery Script Tests`.read(context, "[click({ metaKey: true }), click({ button: 1 })]") == "[false,false]")
                #expect(`Gallery Script Tests`.read(context, "requests.length") == "0")
            }

            @Test
            func `An answer that fails or holds no card opens the address`() throws {
                let context = try `Gallery Script Tests`.shown()
                context.evaluateScript("click(); reply(0, false)")
                #expect(`Gallery Script Tests`.read(context, "went") == #"["https://site.example/packages?from=30"]"#)
                let empty = try `Gallery Script Tests`.shown()
                empty.evaluateScript("click(); reply(0, true)")
                #expect(`Gallery Script Tests`.read(empty, "went.length") == "1")
            }
        }
    #endif
#endif
