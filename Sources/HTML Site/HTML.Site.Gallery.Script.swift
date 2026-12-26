#if Site
    public import HTML
    public import WHATWG_HTML

    extension HTML.Site.Gallery {
        public enum Script {}
    }

    extension HTML.Site.Gallery.Script {
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document, w = window;
              if (w.siteGallery) return;
              w.siteGallery = true;
              d.addEventListener("click", (e) => {
                const a = e.target.closest && e.target.closest("a[data-site-more]");
                if (!a || e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
                const part = a.closest("[data-site-gallery]");
                if (!part) return;
                e.preventDefault();
                if (a.getAttribute("aria-busy") === "true") return;
                a.setAttribute("aria-busy", "true");
                const url = a.href, name = part.getAttribute("data-site-gallery");
                fetch(url, { credentials: "same-origin" })
                  .then((r) => { if (!r.ok) throw new Error(); return r.text(); })
                  .then((t) => {
                    const answer = new DOMParser().parseFromString(t, "text/html");
                    const same = [...answer.querySelectorAll("[data-site-gallery]")].find((p) => p.getAttribute("data-site-gallery") === name);
                    const items = same ? [...same.querySelectorAll("ul > li")].map((li) => d.importNode(li, true)) : [];
                    if (!items.length) throw new Error();
                    part.querySelector("ul").append(...items);
                    const next = same.querySelector("a[data-site-more]");
                    if (next) a.setAttribute("href", next.getAttribute("href"));
                    else a.remove();
                    a.removeAttribute("aria-busy");
                    const first = items[0].querySelector("a");
                    if (first) first.focus({ preventScroll: true });
                  })
                  .catch(() => location.assign(url));
              });
            })();
            """#
    }
#endif
