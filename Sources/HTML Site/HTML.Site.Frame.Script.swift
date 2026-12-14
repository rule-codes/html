#if Site
    public import HTML_CSS
    public import WHATWG_HTML

    extension HTML.Site.Frame {
        public enum Script {}
    }

    extension HTML.Site.Frame.Script {
        public static let restoring: WHATWG.HTML.Script.Text = #"""
            try{if(localStorage.getItem("site-rail"))document.documentElement.classList.add("site-sideless")}catch(e){}
            """#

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
            d.addEventListener("click",(e)=>{const el=(q)=>e.target.closest&&e.target.closest(q);if(el("[data-site-side]"))toggle();else if(el("[data-site-shut]"))drawer(false);else{const c=el("[data-copy]");if(c&&navigator.clipboard){const t=c.querySelector("[data-copy-tip]");const was=t?t.textContent:"";navigator.clipboard.writeText(c.dataset.copy).then(()=>{c.setAttribute("data-done","");if(t)t.textContent=c.dataset.copied||"Copied";setTimeout(()=>{c.removeAttribute("data-done");if(t)t.textContent=was},1500)}).catch(()=>{})}}});
            d.addEventListener("keydown",(e)=>{if(e.key==="Escape"){if(sided())toggle();return}
            if((e.metaKey||e.ctrlKey)&&e.shiftKey&&e.key.toLowerCase()==="s"){e.preventDefault();toggle()}});
            requestAnimationFrame(()=>requestAnimationFrame(()=>r.classList.add("site-settled")))})();
            (()=>{const calm=matchMedia("(prefers-reduced-motion: reduce)");
            document.querySelectorAll("[data-scroller]").forEach((s)=>{const track=s.querySelector(".site-track"),items=[...track.children],row=s.querySelector(".site-dots");
            const dots=[...row.children],[back,ahead]=s.querySelectorAll("[data-scroll]");if(!items.length)return;
            let stops=[0],at=-1;
            const near=()=>stops.reduce((best,x,k)=>Math.abs(x-track.scrollLeft)<Math.abs(stops[best]-track.scrollLeft)?k:best,0);
            const show=()=>{const k=near();if(k===at)return;at=k;dots.forEach((dot,j)=>dot.classList.toggle("site-on",j===k));back.disabled=k===0;ahead.disabled=k===stops.length-1};
            const measure=()=>{const most=track.scrollWidth-track.clientWidth,start=items[0].offsetLeft;
            const page=track.clientWidth-2*start+(parseFloat(getComputedStyle(track).columnGap)||0);
            const columns=[...new Set(items.map((it)=>it.offsetLeft-start))].sort((a,b)=>a-b);
            stops=[0];while(stops[stops.length-1]<most-1){const from=stops[stops.length-1],seen=columns.filter((x)=>x>from+1&&x<=from+page+1);
            stops.push(Math.min(seen.length?seen[seen.length-1]:columns.find((x)=>x>from+1)??most,most))}
            dots.forEach((dot,k)=>{dot.hidden=k>=stops.length});row.hidden=stops.length<2;s.classList.toggle("site-still",stops.length<2);at=-1;show()};
            const go=(k)=>track.scrollTo({left:stops[Math.max(0,Math.min(stops.length-1,k))],behavior:calm.matches?"auto":"smooth"});
            track.addEventListener("scroll",show,{passive:true});
            s.addEventListener("click",(e)=>{const b=e.target.closest("[data-scroll]");if(b)go(near()+Number(b.dataset.scroll));else if(e.target.parentNode===row)go(dots.indexOf(e.target))});
            addEventListener("resize",measure);s.setAttribute("data-ready","");measure()})})();
            """#
    }
#endif
