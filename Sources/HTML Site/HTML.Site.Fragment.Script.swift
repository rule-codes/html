#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Fragment {
        public enum Script {}
    }

    extension HTML.Site.Fragment.Script {
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document, w = window;
              const typed = (e) => e.tagName === "TEXTAREA" || (e.tagName === "INPUT" && /^(text|search|email|url|tel|number)$/.test(e.type));
              const kept = (e) => e.name && !e.disabled && !/^(hidden|submit|button|reset|file|image)$/.test(e.type);
              const bind = (f) => {
                if (f.siteFragment) return;
                const name = f.getAttribute("data-site-fragment"), at = (a) => f.getAttribute(a);
                let running = null, timer = 0, last = location.href;
                const address = () => {
                  const u = new URL(at("action") || location.href, location.href), q = new URLSearchParams();
                  new FormData(f).forEach((v, k) => { if (typeof v === "string" && v !== "") q.append(k, v); });
                  u.search = q.toString();
                  return u.href;
                };
                const titled = () => {
                  const pattern = at("data-site-fragment-title");
                  if (pattern === null) return;
                  const field = f.elements.namedItem(at("data-site-fragment-field") || "");
                  const v = field && typeof field.value === "string" ? field.value.trim() : "";
                  const empty = at("data-site-fragment-empty");
                  if (v) d.title = pattern.split("{}").join(v);
                  else if (empty !== null) d.title = empty;
                };
                const restore = (url) => {
                  const q = new URL(url).searchParams;
                  [...f.elements].filter(kept).forEach((e) => {
                    if (e.type === "checkbox" || e.type === "radio") e.checked = q.getAll(e.name).includes(e.value);
                    else if (e.multiple) [...e.options].forEach((o) => { o.selected = q.getAll(e.name).includes(o.value); });
                    else e.value = q.get(e.name) ?? "";
                  });
                };
                const swap = (url, pushed) => {
                  clearTimeout(timer);
                  if (running) running.abort();
                  const c = running = new AbortController(), failure = d.getElementById(at("data-site-fragment-failure") || "");
                  last = url;
                  fetch(url, { headers: { "X-Fragment": name }, signal: c.signal, cache: "no-store", credentials: "same-origin" })
                    .then((r) => {
                      if (!r.ok) { location.assign(url); return; }
                      return r.text().then((t) => {
                        if (c.signal.aborted) return;
                        const part = d.getElementById(at("data-site-fragment-target") || "");
                        if (!part) { location.assign(url); return; }
                        part.innerHTML = t;
                        if (failure) failure.hidden = true;
                        if (pushed && url !== location.href) history.pushState({ siteFragment: name }, "", url);
                        titled();
                      });
                    })
                    .catch((e) => {
                      if (c.signal.aborted || (e && e.name === "AbortError")) return;
                      last = null;
                      if (failure) failure.hidden = false;
                      else location.assign(url);
                    })
                    .finally(() => { if (running === c) running = null; });
                };
                const send = () => { const url = address(); if (url !== last) swap(url, true); };
                f.siteFragment = { swap, restore };
                f.addEventListener("change", send);
                f.addEventListener("submit", (e) => { e.preventDefault(); swap(address(), true); });
                f.addEventListener("input", (e) => {
                  if (!typed(e.target)) return;
                  clearTimeout(timer);
                  timer = setTimeout(send, 300);
                });
                history.replaceState(Object.assign({}, history.state, { siteFragment: name }), "");
              };
              d.querySelectorAll("form[data-site-fragment]").forEach(bind);
              if (w.siteFragment) return;
              w.siteFragment = true;
              w.addEventListener("popstate", (e) => {
                const name = e.state && e.state.siteFragment;
                if (!name) return;
                d.querySelectorAll("form[data-site-fragment]").forEach((f) => {
                  if (f.getAttribute("data-site-fragment") !== name || !f.siteFragment) return;
                  f.siteFragment.restore(location.href);
                  f.siteFragment.swap(location.href, false);
                });
              });
            })();
            """#
    }
#endif
