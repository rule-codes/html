#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Copy {
        public enum Script {}
    }

    extension HTML.Site.Copy.Script {
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document, w = window;
              if (w.siteCopy) return;
              w.siteCopy = true;
              d.addEventListener("click", (e) => {
                const b = e.target instanceof Element ? e.target.closest("button[data-site-copy]") : null;
                if (!b) return;
                const at = (a) => b.getAttribute(a);
                const id = at("data-site-copy-source"), input = id ? d.getElementById(id) : null;
                const text = input ? input.value : (at("data-site-copy-text") || "");
                const select = () => { if (input) { input.focus(); input.select(); } };
                const shown = () => {
                  const was = b.siteCopyLabel === undefined ? b.textContent : b.siteCopyLabel;
                  b.siteCopyLabel = was;
                  b.textContent = at("data-site-copy-done") || was;
                  clearTimeout(b.siteCopyTimer);
                  b.siteCopyTimer = setTimeout(() => { b.textContent = was; b.siteCopyLabel = undefined; }, Number(at("data-site-copy-ms")) || 2000);
                };
                if (!navigator.clipboard || !navigator.clipboard.writeText) { select(); return; }
                navigator.clipboard.writeText(text).then(shown, select);
              });
            })();
            """#
    }
#endif
