#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Finder {
        /// The finder's script. Its text never changes, so a content security policy allows it by its hash.
        public enum Script {}
    }

    extension HTML.Site.Finder.Script {
        /// How the options of one group are chosen for what is typed: those whose words hold it, at most `most`. A
        /// name that is what is typed comes first, then a name that begins with it, then a name that holds it, then a
        /// match in the words only; within each, the list's own order holds.
        public static let ranked = #"(rows, t, most) => { const tier = (r) => { const n = r.name.toLowerCase(); return n === t ? 0 : n.startsWith(t) ? 1 : n.includes(t) ? 2 : 3; }; return rows.filter((r) => r.k.includes(t)).map((r, i) => ({ r, i, s: tier(r) })).sort((a, b) => a.s - b.s || a.i - b.i).slice(0, most).map((x) => x.r); }"#

        /// Opens the finder from every `data-site-finder` control and from Command or Control and K, fetches its
        /// list the first time (or as soon as a pointer nears a control), and shows the options whose words hold
        /// what is typed: in each group at most its `data-most`, in the order `ranked` gives.
        /// The arrows move the choice, Return opens it, and Escape or a click outside closes the finder.
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document;
              const f = d.getElementById("site-finder");
              if (!f || !f.showModal) return;
              const q = f.querySelector("input[type=search]"), list = f.querySelector(".site-fbody");
              let start = null, results = null, none = null, groups = [], loading = null;
              const load = () => loading || (loading = fetch(list.dataset.src, { credentials: "omit" })
                .then((r) => { if (!r.ok) throw new Error(r.status); return r.text(); })
                .then((t) => {
                  list.innerHTML = t;
                  start = list.querySelector(".site-fstart"); results = list.querySelector(".site-fresults");
                  none = list.querySelector(".site-fnone"); groups = [...list.querySelectorAll(".site-fgroup")];
                  list.querySelectorAll(".site-fopt").forEach((o, k) => { o.id = "fo" + k; });
                })
                .catch(() => { loading = null; }));
              const plain = (s) => s.replace(/­/g, "");
              const esc = (s) => s.replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
              const ranked = \#(ranked);
              let shown = [], chosen = -1;
              const pick = (i) => {
                shown.forEach((o, k) => o.setAttribute("aria-selected", k === i ? "true" : "false"));
                chosen = i;
                if (i >= 0) { shown[i].scrollIntoView({ block: "nearest" }); q.setAttribute("aria-activedescendant", shown[i].id); }
                else q.removeAttribute("aria-activedescendant");
              };
              const run = () => {
                if (!start) return;
                const t = plain(q.value.trim().toLowerCase());
                start.hidden = !!t; results.hidden = !t;
                q.setAttribute("aria-expanded", t ? "true" : "false");
                shown = [];
                groups.forEach((g, gi) => {
                  const most = Number(g.dataset.most) || 4;
                  const opts = [...g.querySelectorAll(".site-fopt")].sort((x, y) => x.id.slice(2) - y.id.slice(2));
                  const title = (o) => plain(o.querySelector("[data-name]").dataset.name);
                  const taken = t ? ranked(opts.map((o) => ({ o, k: plain(o.dataset.k), name: title(o) })), t, most).map((r) => r.o) : [];
                  opts.forEach((o) => { o.hidden = !taken.includes(o); });
                  const tpl = g.querySelector("template.site-fglyph");
                  taken.forEach((o) => {
                    if (tpl) { const art = o.querySelector(".site-fart"); if (art && !art.firstChild) art.appendChild(tpl.content.cloneNode(true)); }
                    o.parentNode.appendChild(o); shown.push(o);
                    const b = o.querySelector("[data-name]"), name = title(o), at = name.toLowerCase().indexOf(t);
                    b.innerHTML = at < 0 ? esc(name) : esc(name.slice(0, at)) + "<strong>" + esc(name.slice(at, at + t.length)) + "</strong>" + esc(name.slice(at + t.length));
                  });
                  g.hidden = taken.length === 0;
                });
                none.hidden = !t || shown.length > 0;
                pick(shown.length ? 0 : -1);
              };
              let back = null;
              const open = () => { if (f.open) return; back = d.activeElement; f.showModal(); q.focus(); q.select(); load().then(run); };
              f.addEventListener("close", () => {
                const was = back;
                back = null;
                if (was && was !== d.body && was.isConnected && was.focus) was.focus({ preventScroll: true });
              });
              // The field is a search field, whose own Escape only clears its words, so the dialog closes itself.
              f.addEventListener("keydown", (e) => {
                if (e.key === "Escape" && !e.isComposing) { e.preventDefault(); f.close(); }
              });
              d.querySelectorAll("[data-site-finder]").forEach((a) => {
                a.addEventListener("click", (e) => { e.preventDefault(); open(); });
                ["pointerenter", "focus", "touchstart"].forEach((early) => a.addEventListener(early, load, { passive: true }));
              });
              d.addEventListener("keydown", (e) => {
                if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === "k") { e.preventDefault(); if (f.open) f.close(); else open(); }
              });
              f.querySelector(".site-fclose").addEventListener("click", () => f.close());
              f.addEventListener("click", (e) => {
                const r = f.getBoundingClientRect();
                if (e.clientX < r.left || e.clientX > r.right || e.clientY < r.top || e.clientY > r.bottom) f.close();
              });
              q.addEventListener("input", run);
              q.addEventListener("keydown", (e) => {
                if (e.key === "ArrowDown" && shown.length) { e.preventDefault(); pick((chosen + 1) % shown.length); }
                else if (e.key === "ArrowUp" && shown.length) { e.preventDefault(); pick((chosen - 1 + shown.length) % shown.length); }
                else if (e.key === "Enter" && chosen >= 0 && q.value.trim()) { e.preventDefault(); shown[chosen].click(); }
              });
            })();
            """#
    }
#endif
