#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Frame {
        /// The frame's two scripts. Their text never changes, so a content security policy allows each by its hash.
        public enum Script {}
    }

    extension HTML.Site.Frame.Script {
        /// Before the sidebar is drawn: a choice to collapse it, stored in `localStorage` as `site-rail`, as the
        /// root's `site-sideless` class.
        public static let restoring: WHATWG.HTML.Script.Text = #"""
            try{if(localStorage.getItem("site-rail"))document.documentElement.classList.add("site-sideless")}catch(e){}
            """#

        /// After the page is drawn: a `data-site-side` button collapses and opens the sidebar on a wide screen
        /// and keeps that choice, and opens and closes the drawer on a narrow one; `data-site-shut` and Escape
        /// close the drawer; Shift, Command or Control, and S do what the button does.
        public static let source: WHATWG.HTML.Script.Text = #"""
            (()=>{const d=document,r=d.documentElement,s=d.getElementById("site-shell"),side=d.getElementById("site-side");
            if(!s||!side)return;
            const n=matchMedia("(max-width: 760px)");
            const sided=()=>s.classList.contains("site-sided");
            const shown=()=>{const on=n.matches?sided():!r.classList.contains("site-sideless");d.querySelectorAll("[data-site-side]").forEach((b)=>b.setAttribute("aria-expanded",String(on)))};
            const drawer=(on)=>{const open=on&&n.matches;s.classList.toggle("site-sided",open);side.inert=n.matches&&!on;for(const m of s.children)if(m!==side&&m.tagName!=="SCRIPT"&&!m.hasAttribute("data-site-shut"))m.inert=open;
            if(open)requestAnimationFrame(()=>{const f=side.querySelector("a, button");if(f)f.focus()});shown()};
            const toggle=()=>{if(n.matches){const on=!sided();drawer(on);if(!on){const b=s.querySelector(".site-burger");if(b)b.focus()}}
            else{const closed=r.classList.toggle("site-sideless");try{if(closed)localStorage.setItem("site-rail","1");else localStorage.removeItem("site-rail")}catch(e){}
            r.classList.toggle("site-opening",!closed);if(!closed)setTimeout(()=>r.classList.remove("site-opening"),320);shown()}};
            drawer(false);n.addEventListener("change",()=>drawer(false));
            d.addEventListener("click",(e)=>{const el=(q)=>e.target.closest&&e.target.closest(q);if(el("[data-site-side]"))toggle();else if(el("[data-site-shut]"))drawer(false);else{const c=el("[data-copy]");if(c&&navigator.clipboard){const was=c.textContent;navigator.clipboard.writeText(c.dataset.copy).then(()=>{c.textContent=c.dataset.copied||"Copied";setTimeout(()=>{c.textContent=was},1500)}).catch(()=>{})}}});
            d.addEventListener("keydown",(e)=>{if(e.key==="Escape"){if(sided())toggle();return}
            if((e.metaKey||e.ctrlKey)&&e.shiftKey&&e.key.toLowerCase()==="s"){e.preventDefault();toggle()}});
            requestAnimationFrame(()=>requestAnimationFrame(()=>r.classList.add("site-settled")))})();
            """#
    }
#endif
