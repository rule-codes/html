#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Finder {
        public enum Script {}
    }

    extension HTML.Site.Finder.Script {
        public static let source: WHATWG.HTML.Script.Text = #"""
            (() => {
              const d = document;
              const f = d.getElementById("site-finder");
              if (!f || !f.showModal) return;
              const q = f.querySelector("input[type=search]"), body = f.querySelector(".site-fbody"), told = f.querySelector("[role=status]");
              const list = f.querySelector("[role=listbox]"), note = f.querySelector(".site-fnone"), line = f.querySelector(".site-fline"), before = f.querySelector(".site-fbefore"), heading = f.querySelector(".site-frecent");
              const kept = "site-finder-recent", pause = 100, patience = 1000;
              let rows = [], chosen = -1, loading = null;
              let asked = 0, applied = 0, pending = null, answered = null, failed = null, timer = 0, waiting = 0;
              const words = () => q.value.replace(/\u00ad/g, "").trim();
              const tell = (text) => { if (told.textContent !== text) told.textContent = text; };
              const say = (text) => {
                note.textContent = text;
                note.hidden = !text;
                tell(text);
              };
              const head = (text) => {
                line.textContent = text;
                line.hidden = !text;
              };
              const unavailable = () => {
                head("");
                say(note.getAttribute("data-unavailable"));
              };
              const get = (w) => {
                const src = body.getAttribute("data-src");
                const url = w ? src + (src.includes("?") ? "&" : "?") + encodeURIComponent(q.getAttribute("name")) + "=" + encodeURIComponent(w) : src;
                return fetch(url, { credentials: "omit" })
                  .then((r) => { if (!r.ok) throw new Error(r.status); return r.text(); })
                  .then((text) => {
                    const t = d.createElement("template");
                    t.innerHTML = text;
                    const parts = t.content.children;
                    return parts.length === 1 && parts[0].getAttribute("data-site-finder-answer") === w ? parts[0] : null;
                  })
                  .catch(() => null);
              };
              const pick = (i) => {
                rows.forEach((o, k) => o.setAttribute("aria-selected", k === i ? "true" : "false"));
                chosen = i;
                if (i >= 0) { rows[i].scrollIntoView({ block: "nearest" }); q.setAttribute("aria-activedescendant", rows[i].id); }
                else q.removeAttribute("aria-activedescendant");
              };
              const marked = (o, w) => {
                const b = o.querySelector("b"), name = b ? b.textContent : "", at = w ? name.toLowerCase().indexOf(w.toLowerCase()) : -1;
                if (at < 0) return;
                const strong = d.createElement("strong");
                strong.textContent = name.slice(at, at + w.length);
                b.replaceChildren(name.slice(0, at), strong, name.slice(at + w.length));
              };
              const show = (found, first) => {
                rows = found;
                list.replaceChildren(...rows);
                rows.forEach((o, k) => { o.id = "fo" + k; });
                q.setAttribute("aria-expanded", rows.length ? "true" : "false");
                pick(rows.length ? first : -1);
              };
              const recalled = () => {
                try {
                  const all = JSON.parse(localStorage.getItem(kept) || "[]");
                  return all.filter((x) => x && typeof x.h === "string" && (!/^[a-z][a-z0-9+.-]*:/i.test(x.h) || /^https?:/i.test(x.h))).slice(0, 5);
                } catch { return []; }
              };
              const made = (tag, name, text) => {
                const e = d.createElement(tag);
                if (name) e.setAttribute("class", name);
                if (text) e.textContent = text;
                return e;
              };
              const recent = (x) => {
                const o = made("a", "site-fopt"), t = made("span", "site-ftext");
                o.setAttribute("href", x.h);
                o.setAttribute("role", "option");
                t.appendChild(made("b", "", x.n));
                if (x.s) t.appendChild(made("small", "", x.s));
                o.appendChild(t);
                o.appendChild(made("span", "site-fkind", x.k));
                return o;
              };
              const keep = (o) => {
                const kind = o.querySelector(".site-fkind"), b = o.querySelector("b"), small = o.querySelector("small");
                if (!heading || !kind || !b) return;
                const item = { h: o.getAttribute("href"), n: b.textContent, s: small ? small.textContent : "", k: kind.textContent };
                try { localStorage.setItem(kept, JSON.stringify([item, ...recalled().filter((x) => x.h !== item.h)].slice(0, 5))); } catch {}
              };
              if (!heading) try { localStorage.removeItem(kept); } catch {}
              const idle = () => {
                applied = asked;
                pending = answered = failed = null;
                before.hidden = false;
                const found = heading ? recalled().map(recent) : [];
                if (heading) heading.hidden = !found.length;
                show(found, -1);
                head("");
                say("");
              };
              const load = () => loading || (loading = get("").then((part) => {
                if (part) before.replaceChildren(part);
                else loading = null;
                if (!words()) { if (part) say(""); else unavailable(); }
              }));
              const stop = () => { clearTimeout(waiting); waiting = 0; };
              const submit = () => f.querySelector("form").requestSubmit();
              const settle = () => {
                const w = words();
                if (!waiting || (answered !== w && failed !== w)) return;
                stop();
                if (answered === w && chosen >= 0) rows[chosen].click();
                else submit();
              };
              const ask = () => {
                const w = words();
                if (!w || w === pending) return;
                if (w === answered) { applied = asked; pending = null; return; }
                pending = w;
                failed = null;
                const n = ++asked;
                get(w).then((part) => {
                  if (n <= applied || (!part && n !== asked)) return;
                  applied = n;
                  if (pending === w) pending = null;
                  before.hidden = true;
                  if (heading) heading.hidden = true;
                  if (part) {
                    answered = w;
                    const found = [...part.querySelectorAll(".site-fopt")], none = part.querySelector(".site-fnone");
                    found.forEach((o) => marked(o, w));
                    const lead = part.querySelector(".site-fline"), text = lead ? lead.textContent : "";
                    head(text);
                    // The line is told before the first row is chosen, so that it is heard before the rows.
                    say(found.length || text || !none ? "" : none.textContent);
                    if (text) tell(text);
                    show(found, 0);
                  } else {
                    answered = null;
                    failed = w;
                    show([], -1);
                    unavailable();
                  }
                  settle();
                });
              };
              let back = null;
              const open = () => {
                if (f.open) return;
                back = d.activeElement;
                f.showModal();
                q.focus();
                q.select();
                if (words()) ask(); else idle();
                load();
              };
              f.addEventListener("close", () => {
                const was = back;
                back = null;
                stop();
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
                const o = e.target.closest(".site-fopt");
                if (o) keep(o);
                const r = f.getBoundingClientRect();
                if (e.clientX < r.left || e.clientX > r.right || e.clientY < r.top || e.clientY > r.bottom) f.close();
              });
              q.addEventListener("input", () => {
                stop();
                clearTimeout(timer);
                failed = null;
                if (words()) timer = setTimeout(ask, pause);
                else idle();
              });
              q.addEventListener("keydown", (e) => {
                if (e.key === "ArrowDown" && rows.length) { e.preventDefault(); pick((chosen + 1) % rows.length); }
                else if (e.key === "ArrowUp" && rows.length) { e.preventDefault(); pick((chosen > 0 ? chosen : rows.length) - 1); }
                else if (e.key === "Enter" && !e.isComposing) {
                  const w = words();
                  if (!w || w === answered) {
                    if (chosen >= 0) { e.preventDefault(); rows[chosen].click(); }
                  } else if (w !== failed) {
                    e.preventDefault();
                    if (waiting) return;
                    clearTimeout(timer);
                    waiting = setTimeout(() => { waiting = 0; submit(); }, patience);
                    ask();
                  }
                }
              });
            })();
            """#
    }
#endif
