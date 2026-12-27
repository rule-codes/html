#if Site
    import HTML
    import HTML_CSS
    import HTML_Site
    import Testing

    @Suite struct `Site Sheet Tests` {
        @Test
        func `the sheet of a site and its frame is these rules, in this order`() {
            let text = HTML.Site.Frame.Sheet.text(HTML.Theme(palette: `Theme Tests`.palette))
            let written = text.split(separator: "}", omittingEmptySubsequences: false).map { $0 + "}" }.dropLast()
            let rules = Self.rules.split(separator: "\n")
            for (one, other) in zip(written, rules) { #expect(one == other) }
            #expect(written.count == rules.count)
        }

        private static let rules = #"""
                :root{--page:#ffffff;--surface:#f5f5f5;--deep:#eeeeee;--raised:#fafafa;--ink:#111111;--soft:#555555;--faint:#999999;--line:#dddddd;--on-ink:#ffffff;--accent:#0055cc;--focus:#0055cc;--ok:#117722;--warn:#aa6600;--danger:#bb2222;--syntax-keyword:#9b2393;--syntax-string:#c41a16;--syntax-number:#1c00cf;--syntax-comment:#5d6c79;--syntax-declaration:#0f68a0;--syntax-type:#3900a0;--syntax-member:#6c36a9;color-scheme:light}
                @media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--page:#000000;--surface:#111111;--deep:#222222;--raised:#1a1a1a;--ink:#f5f5f5;--soft:#aaaaaa;--faint:#777777;--line:#333333;--on-ink:#000000;--accent:#66aaff;--focus:#66aaff;--ok:#77dd88;--warn:#ffbb55;--danger:#ff8877;--syntax-keyword:#ff7ab2;--syntax-string:#ff8170;--syntax-number:#d9c97c;--syntax-comment:#7f8c98;--syntax-declaration:#4eb0cc;--syntax-type:#d0a8ff;--syntax-member:#a167e6;color-scheme:dark}
                }
                :root[data-theme="dark"]{--page:#000000;--surface:#111111;--deep:#222222;--raised:#1a1a1a;--ink:#f5f5f5;--soft:#aaaaaa;--faint:#777777;--line:#333333;--on-ink:#000000;--accent:#66aaff;--focus:#66aaff;--ok:#77dd88;--warn:#ffbb55;--danger:#ff8877;--syntax-keyword:#ff7ab2;--syntax-string:#ff8170;--syntax-number:#d9c97c;--syntax-comment:#7f8c98;--syntax-declaration:#4eb0cc;--syntax-type:#d0a8ff;--syntax-member:#a167e6;color-scheme:dark}
                *{box-sizing:border-box}
                html{-webkit-text-size-adjust:100%}
                body{margin:0px;background:var(--page);color:var(--ink);font-family:system-ui, -apple-system, "Segoe UI", sans-serif;font-size:16px;line-height:1.5;overflow-wrap:anywhere;-webkit-font-smoothing:antialiased;text-rendering:optimizeLegibility}
                a{color:var(--accent);text-underline-offset:2px}
                a:focus-visible,button:focus-visible,summary:focus-visible,input:focus-visible,select:focus-visible,textarea:focus-visible{outline:2px solid var(--focus);outline-offset:2px}
                h1{font-size:2.25rem;line-height:1.15;letter-spacing:-0.025em;font-weight:600;text-wrap:balance;margin:0px 0px 0.75rem}
                h2{font-size:1.5rem;line-height:1.25;letter-spacing:-0.025em;font-weight:600;text-wrap:balance;margin:2.5rem 0px 0.75rem}
                h3{font-size:1.0625rem;font-weight:600;margin:1.5rem 0px 0.25rem}
                p{margin:0px 0px 1rem}
                code,pre{font-family:ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace}
                label{display:block;margin:0px 0px 0.75rem}
                .site-lead{font-size:1.25rem;line-height:1.5;color:var(--soft)}
                .site-soft{color:var(--soft);font-size:14px}
                .site-action{display:inline-block;font:inherit;font-size:14px;line-height:20px;font-weight:600;color:var(--on-ink);background:var(--ink);border:0px;border-radius:999px;padding:8px 18px;margin:0px 0.5rem 0.5rem 0px;text-decoration:none;cursor:pointer}
                .site-action.site-quiet{color:var(--ink);background:var(--surface);font-weight:500}
                .site-action.site-quiet:hover{background:var(--deep)}
                .site-field{font:inherit;line-height:20px;color:var(--ink);background:var(--surface);border:0px;border-radius:999px;padding:8px 16px;margin:0px 0.5rem 0.5rem 0px;min-width:14rem}
                .site-chips{display:flex;flex-wrap:wrap;gap:8px;margin:0px 0px 1.5rem}
                .site-chips a{padding:6px 14px;border-radius:999px;background:var(--surface);color:var(--ink);font-size:14px;line-height:20px;font-weight:500;text-decoration:none}
                .site-chips a:hover{background:var(--deep)}
                .site-chips a[aria-current="page"]{background:var(--ink);color:var(--on-ink)}
                .site-cards{display:grid;grid-template-columns:repeat(auto-fit, minmax(16rem, 1fr));gap:1rem;margin:0px 0px 1rem}
                .site-card{background:var(--surface);border-radius:16px;padding:1.25rem}
                .site-card h3{margin-top:0px}
                .site-card>:last-child,.site-note>:last-child{margin-bottom:0px}
                .site-note{border:1px solid var(--line);border-radius:16px;padding:1rem 1.25rem;margin:0px 0px 1rem}
                .site-table{border-collapse:collapse;width:100%;margin:0px 0px 1rem}
                .site-table th,.site-table td{text-align:left;vertical-align:top;padding:0.6rem 0.75rem 0.6rem 0px;border-bottom:1px solid var(--line)}
                .site-table th{font-size:14px;font-weight:500;color:var(--soft);white-space:nowrap;overflow-wrap:normal}
                .site-table th.site-number,.site-table td.site-number{text-align:right}
                .site-number{white-space:nowrap;font-variant-numeric:tabular-nums}
                .site-snippet{position:relative;clear:both;margin:0px 0px 1rem}
                .site-code{background:var(--surface);border-radius:16px;padding:1rem 3rem 1rem 1.25rem;margin:0px;overflow-x:auto;overflow-wrap:normal;font-size:14px;line-height:1.5}
                .site-syntax-string{color:var(--syntax-string)}
                .site-syntax-number{color:var(--syntax-number)}
                .site-syntax-comment{color:var(--syntax-comment)}
                .site-syntax-declaration{color:var(--syntax-declaration)}
                .site-syntax-type{color:var(--syntax-type)}
                .site-syntax-member{color:var(--syntax-member)}
                .site-syntax-keyword{color:var(--syntax-keyword);font-weight:600}
                .site-copy{position:absolute;top:8px;right:8px;display:inline-flex;align-items:center;justify-content:center;width:32px;height:32px;padding:0px;color:var(--soft);background:none;border:0px none var(--line);border-radius:8px;cursor:pointer}
                .site-copy:hover{color:var(--ink);background:var(--deep)}
                .site-sheets{position:relative;display:block;width:11px;height:11px;margin-top:4px;margin-left:4px;border:1.5px solid currentColor;border-radius:3px}
                .site-sheets::before{content:"";position:absolute;top:-5.5px;left:-5.5px;width:11px;height:11px;border-top:1.5px solid currentColor;border-left:1.5px solid currentColor;border-top-left-radius:3px}
                .site-copy[data-done] .site-sheets{width:6px;height:11px;margin-top:0px;margin-left:0px;border:0px solid currentColor;border-right:1.5px solid currentColor;border-bottom:1.5px solid currentColor;border-radius:0px;transform:rotate(45deg)}
                .site-copy[data-done] .site-sheets::before{display:none}
                .site-label{position:absolute;top:calc(100% + 6px);right:0px;padding:4px 8px;border-radius:6px;background:var(--ink);color:var(--page);font-family:system-ui, -apple-system, "Segoe UI", sans-serif;font-size:12px;line-height:16px;font-weight:500;white-space:nowrap;opacity:0;pointer-events:none;z-index:2}
                .site-copy:hover .site-label,.site-copy:focus-visible .site-label,.site-copy[data-done] .site-label{opacity:1}
                .site-day{display:grid;gap:12px;margin:4px 0px 20px}
                .site-day>*{min-width:0px}
                .site-dayname{margin:8px 0px 0px;font-size:14px;font-weight:600;letter-spacing:0.02em;text-transform:uppercase;color:var(--soft)}
                .site-badge a,.site-badge>span{display:inline-flex;border-radius:999px;padding:3px 10px;background:var(--deep);color:var(--ink);text-decoration:none;font-size:13px}
                .site-badge a:hover{background:var(--line)}
                .site-badge a>span,.site-badge>span>span{display:inline-flex;gap:6px;align-items:center}
                .site-dot{width:8px;height:8px;border-radius:50%;background:var(--faint);flex:none}
                .site-state{color:var(--soft)}
                .site-is-waiting .site-dot{background:var(--warn)}
                .site-is-approved .site-dot,.site-is-posted .site-dot,.site-is-held .site-dot{background:var(--ok)}
                .site-is-failed .site-dot,.site-is-late .site-dot{background:var(--danger)}
                .site-is-task .site-dot{background:var(--accent)}
                .site-is-failed .site-state,.site-is-late .site-state{color:var(--danger)}
                .site-approval{display:flex;flex-wrap:wrap;gap:8px 14px;align-items:center}
                .site-approval form{margin:0px}
                .site-deadline{font-size:14px;color:var(--warn);font-weight:500}
                .site-ready{font-size:14px;color:var(--ok)}
                @media (max-width: 640px){.site-table{display:block;overflow-x:auto}
                .site-table td{overflow-wrap:normal}
                }
                .site-unseen{position:absolute;width:1px;height:1px;overflow:hidden;clip-path:inset(50% 50% 50% 50%);white-space:nowrap}
                .site-input{margin:0.75rem 0px}
                .site-input>label{display:block;font-weight:600}
                .site-hint{color:var(--soft);font-size:14px;margin:0.1rem 0px 0px}
                .site-error{color:var(--danger);font-weight:600;font-size:15px;margin:0.25rem 0px 0px}
                .site-entry{display:block;width:100%;min-height:2.75rem;margin-top:0.4rem;font:inherit;padding:0.55rem 0.85rem;border:1px solid var(--soft);border-radius:12px;background:var(--page);color:var(--ink)}
                .site-wrong .site-entry{border:2px solid var(--danger)}
                .site-digits{max-width:11rem;font-family:ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace;font-size:1.25rem;font-weight:600;letter-spacing:0.2em;font-variant-numeric:tabular-nums}
                .site-typed{font-family:ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace}
                .site-notice{border:1px solid var(--danger);border-left-width:4px;color:var(--danger);border-radius:10px;padding:0.6rem 0.8rem;margin:1rem 0px}
                .site-notice.site-done{border-color:var(--ok);color:var(--ink)}
                .site-notice:empty{display:none}
                .site-languages{display:inline-flex;flex-wrap:wrap;gap:4px;font-size:14px}
                .site-languages a{padding:4px 10px;border-radius:999px;color:var(--soft);font-weight:600;text-decoration:none}
                .site-languages a[aria-current]{background:var(--ink);color:var(--on-ink)}
                .site-kicker{color:var(--soft);font-size:14px;font-weight:600;margin:0px 0px 0.5rem}
                .site-version{display:flex;flex-wrap:wrap;gap:4px 12px;margin:0px 0px 2rem}
                .site-legal section{margin:0px 0px 1.5rem}
                .site-listing{list-style:none;margin:0px 0px 1rem;padding:0px;background:var(--surface);border-radius:16px;overflow:hidden}
                .site-item{scroll-margin-top:96px;padding:12px 16px}
                .site-item:has(> details){padding:0px}
                .site-item+.site-item{box-shadow:inset 0px 1px 0px var(--line)}
                .site-item>details>summary{display:grid;grid-template-columns:minmax(0px, 1fr) auto;gap:12px;align-items:center;padding:12px 16px;cursor:pointer;list-style:none}
                .site-item>details>summary::-webkit-details-marker{display:none}
                .site-item>details>summary:hover,.site-item>details[open]>summary{background:var(--deep)}
                .site-headline{display:grid;gap:4px;min-width:0px}
                .site-heading{font-size:16px;font-weight:500;line-height:1.4;overflow-wrap:anywhere}
                .site-facts{display:flex;flex-wrap:wrap;align-items:center;gap:4px 8px;color:var(--soft);font-size:13px;line-height:1.4}
                .site-more{color:var(--soft);font-size:16px;line-height:1}
                details[open]>summary>.site-more{transform:rotate(180deg)}
                .site-opened{display:grid;gap:12px;padding:4px 16px 16px 16px;background:var(--deep)}
                .site-actions{display:flex;flex-wrap:wrap;align-items:center;gap:8px}
                .site-count{display:inline-grid;place-items:center;min-width:18px;height:18px;margin-left:6px;padding:0px 6px;border-radius:999px;background:var(--ink);color:var(--on-ink);font-size:12px;font-weight:600;font-variant-numeric:tabular-nums}
                .site-gallery{display:grid;grid-template-columns:repeat(auto-fill, minmax(256px, 1fr));gap:28px 16px;list-style:none;margin:0px 0px 2rem;padding:0px}
                .site-gallery>li{min-width:0px}
                .site-tile{display:grid;gap:4px;color:var(--ink);text-decoration:none;border-radius:16px}
                .site-tile>strong{font-size:16px;line-height:1.35;font-weight:600}
                .site-frame{aspect-ratio:16 / 9;min-width:0px;margin:0px 0px 6px;padding:16px;overflow:hidden;border-radius:16px;background:var(--surface);font-size:12px;line-height:1.55;white-space:pre;overflow-wrap:normal}
                .site-tile:hover>.site-frame,.site-tile:focus-visible>.site-frame{background:var(--deep)}
                .site-about{max-height:2.8em;overflow:hidden;color:var(--soft);font-size:14px;line-height:1.4}
                .site-frame.site-lettered{display:grid;align-content:center;justify-items:center;gap:4px;white-space:normal;overflow-wrap:anywhere;text-align:center}
                .site-above{color:var(--soft);font-size:14px}
                .site-below{color:var(--ink);font-size:1.75rem;line-height:1.15;font-weight:600}
                .site-frame.site-pictured{padding:0px}
                .site-pictured>img{display:block;width:100%;height:100%;object-fit:cover}
                .site-paged{margin:0px 0px 2rem}
                .site-paged>.site-gallery{margin-bottom:1rem}
                .site-next,.site-all{display:inline-block;padding:8px 18px;border-radius:999px;background:var(--surface);color:var(--ink);font-size:14px;font-weight:500;text-decoration:none}
                .site-next:hover,.site-all:hover{background:var(--deep)}
                .site-shelf{margin:0px 0px 2.5rem}
                .site-shelf>.site-gallery{margin-bottom:1rem}
                .site-tally{color:var(--soft);font-weight:400;font-variant-numeric:tabular-nums}
                .site-filters{position:relative;margin:0px 0px 1.5rem}
                .site-strip{display:flex;align-items:center;gap:8px;overflow-x:auto;padding:4px}
                .site-strip>.site-chips{flex-wrap:nowrap;margin:0px;white-space:nowrap}
                .site-choosers{display:flex;gap:4px;margin-left:auto;white-space:nowrap}
                .site-chooser>summary{padding:6px 10px;border-radius:999px;color:var(--soft);font-size:14px;line-height:20px;cursor:pointer}
                .site-chooser>summary:hover,.site-chooser[open]>summary{background:var(--deep);color:var(--ink)}
                .site-chooser>ul{position:absolute;top:100%;right:0px;z-index:20;min-width:12rem;max-width:100%;max-height:20rem;overflow:auto;margin:0px;padding:6px;list-style:none;border-radius:16px;background:var(--raised);box-shadow:0px 8px 24px rgba(0, 0, 0, 0.2)}
                .site-chooser a{display:block;padding:6px 10px;border-radius:12px;color:var(--ink);font-size:14px;text-decoration:none}
                .site-chooser a:hover,.site-chooser a[aria-current="true"]{background:var(--deep)}
                .site-counts{display:flex;flex-wrap:wrap;gap:12px 32px;margin:0px 0px 1.5rem}
                .site-counts>div{display:flex;flex-direction:column-reverse}
                .site-counts dt{color:var(--soft);font-size:14px}
                .site-counts dd{margin:0px;font-size:1.5rem;font-weight:600;font-variant-numeric:tabular-nums}
                :root{--site-pop:0px 6px 20px rgba(0, 0, 0, 0.1), 0px 24px 60px -12px rgba(0, 0, 0, 0.22);--site-ease:cubic-bezier(0.4, 0, 0.2, 1)}
                @media (prefers-color-scheme: dark){:root:not([data-theme="light"]){--site-pop:0px 6px 20px rgba(0, 0, 0, 0.5), 0px 24px 60px -12px rgba(0, 0, 0, 0.8)}
                }
                :root[data-theme="dark"]{--site-pop:0px 6px 20px rgba(0, 0, 0, 0.5), 0px 24px 60px -12px rgba(0, 0, 0, 0.8)}
                .site-shell{--site-side:calc(260px + env(safe-area-inset-left, 0px));display:grid;grid-template-columns:var(--site-side) minmax(0px, 1fr);min-height:100dvh;transition:grid-template-columns 0.28s var(--site-ease)}
                :root:not(.site-settled) .site-shell,:root:not(.site-settled) .site-shell *{transition:none 0s ease!important;animation:none!important}
                .site-shell button,.site-shell textarea{font:inherit}
                .site-shell :is(button, a, summary):focus-visible{outline:2px solid var(--focus);outline-offset:2px}
                .site-shell :is(button, summary):active{opacity:0.7}
                .site-side{display:flex;flex-direction:column;position:sticky;top:0px;height:100dvh;min-height:0px;isolation:isolate;box-sizing:border-box;padding-left:env(safe-area-inset-left, 0px);background:var(--surface);font-size:0.875rem;line-height:1.25rem}
                .site-brand{display:flex;align-items:center;justify-content:space-between;gap:8px;min-height:52px;padding:0px 8px 0px 17px;margin-bottom:6px;position:relative}
                .site-mark{display:inline-flex;align-items:center;gap:10px;color:var(--ink);font-size:16px;font-weight:600;letter-spacing:-0.02em;text-decoration:none;border-radius:8px}
                .site-brand .site-mark{margin-right:auto}
                .site-logo{flex:none;display:block;width:18px;height:18px}
                .site-logo svg{display:block;width:100%;height:100%}
                .site-icon{all:unset;box-sizing:border-box;display:grid;place-items:center;position:relative;flex:none;width:36px;height:36px;border-radius:50%;color:var(--soft);cursor:pointer}
                .site-icon svg{width:20px;height:20px;stroke-width:1.7}
                .site-icon:hover{background:var(--deep);color:var(--ink)}
                .site-tip{position:absolute;z-index:40;top:calc(100% + 6px);left:50%;transform:translateX(-50%);display:flex;align-items:center;gap:8px;padding:5px 6px 5px 12px;border-radius:999px;background:var(--raised);color:var(--ink);box-shadow:var(--site-pop);font-size:0.8125rem;line-height:1.25rem;font-weight:500;white-space:nowrap;pointer-events:none;opacity:0;transition:opacity 0.12s ease 0.25s}
                .site-tip:not(:has(> kbd)){padding-right:12px}
                .site-tip kbd{all:unset;padding:0px 7px;border-radius:999px;background:var(--deep);color:var(--ink);font-size:0.75rem}
                @media (hover: hover){.site-icon:is(:hover, :focus-visible) .site-tip{opacity:1}
                }
                .site-rows{flex:1 1 0%;min-height:0px;overflow-y:auto;padding:0px 8px 12px}
                .site-rows:focus-visible{outline:2px solid var(--focus);outline-offset:-2px;border-radius:12px}
                .site-group{padding:4px 8px 12px 8px}
                .site-row{all:unset;position:relative;box-sizing:border-box;display:flex;align-items:center;gap:10px;min-height:36px;padding:6px 9px;border-radius:12px;color:var(--ink);cursor:pointer}
                .site-row+.site-row{margin-top:4px}
                .site-row:hover{background:var(--deep)}
                .site-row.site-on{background:var(--deep);font-weight:500}
                .site-row svg{flex:none;width:18px;height:18px;stroke-width:1.7}
                .site-row small{display:block;font-size:0.75rem;line-height:1rem;color:var(--soft)}
                .site-row>span{flex:1 1 0%;min-width:0px;display:flex;align-items:center;justify-content:space-between;gap:8px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
                .site-row kbd{all:unset;color:var(--soft);font-size:0.75rem;opacity:0}
                .site-row:is(:hover, :focus-visible) kbd{opacity:1}
                .site-row.site-trail{display:none}
                .site-foot{display:flex;align-items:center;gap:6px;min-height:calc(54px + max(8px, env(safe-area-inset-bottom, 0px)));box-sizing:border-box;padding:8px 8px max(8px, env(safe-area-inset-bottom, 0px))}
                .site-account{all:unset;box-sizing:border-box;flex:1 1 0%;min-width:0px;display:flex;align-items:center;gap:10px;padding:5px 8px 5px 5px;border-radius:12px;cursor:pointer}
                .site-account:hover{background:var(--deep)}
                .site-account>span:nth-child(2){min-width:0px}
                .site-account b{display:block;font-weight:500;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
                .site-account small{display:block;font-size:0.75rem;line-height:1rem;color:var(--soft)}
                .site-avatar{flex:none;display:grid;place-items:center;width:26px;height:26px;border-radius:50%;overflow:hidden;background:var(--deep);color:var(--ink);font-size:0.75rem}
                .site-avatar svg{width:16px;height:16px}
                .site-avatar img{width:100%;height:100%;object-fit:cover}
                .site-pill{all:unset;box-sizing:border-box;display:inline-flex;align-items:center;justify-content:center;flex:none;min-height:36px;padding:7px 16px;border-radius:999px;background:var(--surface);color:var(--ink);font-size:0.875rem;line-height:1.25rem;font-weight:500;cursor:pointer;text-decoration:none;white-space:nowrap}
                .site-pill:hover{background:var(--deep)}
                .site-foot .site-pill{background:var(--deep)}
                .site-menu{inset:auto;position:fixed;left:8px;bottom:66px;width:244px;max-height:calc(100dvh - 90px);overflow-y:auto;box-sizing:border-box;margin:0px;padding:8px;border:0px;border-radius:24px;background:var(--raised);color:var(--ink);box-shadow:var(--site-pop);font-size:0.875rem;line-height:1.25rem}
                .site-menu:popover-open{display:grid}
                .site-menu>a{padding:8px 12px;border-radius:12px;color:var(--ink);text-decoration:none}
                .site-out{all:unset;box-sizing:border-box;width:100%;padding:8px 12px;border-radius:12px;cursor:pointer}
                .site-menu>a,.site-out,.site-help>summary{display:flex;align-items:center;gap:10px}
                .site-menu>a:hover,.site-out:hover,.site-help>summary:hover{background:var(--surface)}
                .site-menu>a>svg,.site-out>svg{width:18px;height:18px;flex:none}
                .site-menu form{margin:0px}
                .site-menu>hr{height:1px;margin:6px 4px;border:0px;background:var(--line)}
                .site-who{padding:6px 12px 8px;color:var(--soft);overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
                .site-prefs{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:8px;padding:2px 4px 8px}
                .site-themes{display:none;width:fit-content;padding:2px;border-radius:999px;background:var(--surface)}
                .js .site-themes{display:inline-flex}
                .site-themes button{display:grid;place-items:center;width:28px;height:28px;border:0px;border-radius:999px;background:none;color:var(--soft);cursor:pointer}
                .site-themes button[aria-pressed="true"]{background:var(--page);color:var(--ink)}
                .site-help>summary{padding:8px 12px;border-radius:12px;cursor:pointer;list-style:none}
                .site-help>summary::-webkit-details-marker{display:none}
                .site-help>summary>span{flex:1 1 auto}
                .site-sub{position:fixed;left:258px;bottom:66px;width:244px;box-sizing:border-box;display:grid;padding:8px;border-radius:24px;background:var(--raised);box-shadow:var(--site-pop)}
                .site-sub>a{padding:8px 12px;border-radius:12px;color:var(--ink);text-decoration:none}
                .site-sub>a:hover{background:var(--surface)}
                .site-scrim{all:unset;display:none}
                .site-page{min-width:0px;display:flex;flex-direction:column}
                .site-bar{display:none}
                .site-main,.site-footer{box-sizing:border-box;width:100%;max-width:46rem;margin-inline:auto;padding-inline:24px}
                .site-wide{max-width:72rem}
                .site-main{flex:1 1 auto;padding-top:40px;padding-bottom:64px}
                .site-footer{padding-top:20px;padding-bottom:20px;color:var(--soft);font-size:13px;line-height:20px}
                .site-footer p{display:flex;flex-wrap:wrap;gap:4px 18px;margin:0px 0px 4px}
                .site-footer a{color:inherit;text-decoration:none}
                .site-footer a:hover{color:var(--ink)}
                :root:not(.js) :is(.site-burger, [data-site-side]){display:none!important}
                :root:not(.js) .site-side{position:static;transform:none;visibility:visible;height:auto}
                @media (pointer: coarse){.site-shell :is(.site-pill, .site-row),.site-menu>a,.site-out{min-height:44px;box-sizing:border-box}
                .site-icon{width:44px;height:44px}
                .site-themes button{min-width:44px;min-height:44px}
                }
                @media (forced-colors: active){.site-pill{border:1px solid}
                .site-row.site-on{outline:2px solid Highlight;outline-offset:-2px}
                }
                @media (min-width: 761px){.site-shell>.site-side{width:calc(260px + env(safe-area-inset-left, 0px))}
                .site-opening .site-side{animation:280ms var(--site-ease) site-reveal}
                .site-sideless .site-shell{--site-side:calc(52px + env(safe-area-inset-left, 0px))}
                .site-sideless .site-side{overflow:visible;z-index:30;background:var(--page);width:auto}
                .site-sideless .site-brand .site-word,.site-sideless .site-brand [data-site-search],.site-sideless .site-foot .site-pill,.site-sideless .site-account>span:nth-child(2){display:none}
                .site-sideless .site-brand [data-site-side]{position:absolute;inset:8px;background:var(--surface)}
                .site-sideless .site-brand:has(.site-logo) [data-site-side]{opacity:0}
                .site-sideless .site-brand:hover [data-site-side],.site-sideless .site-brand [data-site-side]:focus-visible{opacity:1}
                .site-sideless .site-brand .site-logo{transition:opacity 0.15s ease}
                .site-sideless .site-brand:hover .site-logo,.site-sideless .site-brand:has([data-site-side]:focus-visible) .site-logo{opacity:0}
                .site-sideless .site-rows{overflow:visible}
                .site-sideless .site-row{width:36px;color:var(--ink)}
                .site-sideless .site-row.site-trail{display:flex}
                .site-sideless .site-row>span,.site-sideless .site-brand .site-tip{position:absolute;z-index:40;top:50%;left:calc(100% + 6px);transform:translateY(-50%);display:flex;align-items:center;gap:8px;padding:5px 12px;border-radius:999px;background:var(--raised);color:var(--ink);box-shadow:var(--site-pop);font-size:0.8125rem;line-height:1.25rem;font-weight:500;white-space:nowrap;pointer-events:none;opacity:0;transition:none 0s ease;overflow:visible}
                .site-sideless .site-row:is(:hover, :focus-visible)>span{opacity:1;transition:opacity 0.12s ease 0.15s}
                .site-sideless .site-brand .site-icon:is(:hover, :focus-visible) .site-tip{transition:opacity 0.12s ease 0.15s}
                .site-sideless .site-row>span kbd{all:unset;opacity:1;margin-right:-6px;padding:0px 7px;border-radius:999px;background:var(--deep);color:var(--soft);font-size:0.75rem}
                .site-sideless .site-account{flex:none;padding-right:5px}
                }
                @media (hover: none) and (min-width: 761px){.site-sideless .site-brand [data-site-side]{opacity:1}
                .site-sideless .site-brand .site-mark{visibility:hidden}
                }
                @media (pointer: coarse) and (min-width: 761px){.site-sideless .site-brand [data-site-side]{inset:4px}
                }
                @keyframes site-reveal{from{clip-path:inset(0 208px 0 0)}
                to{clip-path:inset(0 0 0 0)}
                }
                @media (prefers-reduced-motion: reduce){.site-opening .site-side{animation:none}
                }
                @media (max-width: 760px){.site-shell{grid-template-columns:minmax(0px, 1fr)}
                .site-side{position:static;height:auto}
                .site-brand{padding-left:18px}
                .js .site-shell .site-side{position:fixed;z-index:30;inset:0px auto auto 0px;width:min(300px, 84vw);height:100dvh;box-sizing:border-box;transform:translateX(-102%);visibility:hidden;transition:transform 0.25s var(--site-ease),visibility 0.25s ease}
                .js .site-shell.site-sided .site-side{transform:none;visibility:visible;transition:transform 0.25s var(--site-ease),visibility 0s ease;box-shadow:var(--site-pop)}
                .site-shell.site-sided .site-scrim{display:block;position:fixed;inset:0px;z-index:29;background:rgba(0, 0, 0, 0.3)}
                .js .site-bar{display:grid;grid-template-columns:44px minmax(0px, 1fr) minmax(44px, auto);gap:8px;align-items:center;min-height:60px;padding:8px 14px}
                .site-bar .site-mark{justify-self:center}
                .site-bar>:last-child:not(.site-mark, .site-burger){justify-self:end;margin:0px}
                .site-bar .site-burger{margin:0px;width:44px;height:44px}
                .site-bar .site-burger svg{width:22px;height:22px}
                .site-sub{position:static;width:auto;padding:0px 0px 0px 28px;box-shadow:none;background:none}
                .site-help[open]>summary>svg:last-child{transform:rotate(90deg)}
                .site-main,.site-footer{padding-inline:20px}
                .site-main{padding-top:12px}
                }
                @media (prefers-reduced-motion: reduce){.site-side{transition:none 0s ease!important}
                }
                .site-finder{padding:0px;border:0px;width:calc(100% - 32px);max-width:600px;max-height:76vh;margin:12vh auto auto;border-radius:24px;background:var(--page);color:var(--ink);box-shadow:var(--site-pop);overflow:hidden;flex-direction:column}
                .site-finder[open]{display:flex;animation:0.18s var(--site-ease) site-found}
                @keyframes site-found{from{opacity:0;transform:scale(0.98)}
                }
                .site-finder::backdrop{background:rgba(0, 0, 0, 0.25);-webkit-backdrop-filter:blur(2px);backdrop-filter:blur(2px)}
                .site-fhead{display:flex;align-items:center;gap:12px;margin:0px;padding:16px 16px 4px 24px;color:var(--soft)}
                .site-fhead>svg{flex:none}
                .site-fhead input{all:unset;flex:1 1 0%;min-width:0px;height:48px;font-size:16px;color:var(--ink);text-overflow:ellipsis}
                .site-fhead input::placeholder{color:var(--soft)}
                .site-fhead input::-webkit-search-cancel-button{display:none}
                .site-fclose{display:grid;place-items:center;width:32px;height:32px;flex:none;border:0px;border-radius:50%;background:none;color:var(--soft);cursor:pointer}
                .site-fclose:hover{background:var(--surface)}
                .site-fbody{overflow-y:auto;padding:8px 16px 16px}
                .site-fhd{display:flex;align-items:center;justify-content:space-between;margin:0px;padding:4px 8px 0px;font-size:12px;font-weight:600;color:var(--soft)}
                .site-frecent[hidden]{display:none}
                .site-fhd>p{margin:0px}
                .site-fhd>a{display:inline-flex;align-items:center;gap:2px;font-weight:500;color:var(--ink);text-decoration:underline;text-underline-offset:2px}
                .site-fpills+.site-fhd{margin-top:20px}
                .site-fpills{display:flex;flex-wrap:wrap;gap:8px;list-style:none;margin:8px 0px 0px;padding:0px 8px}
                .site-fpill{display:flex;align-items:center;gap:8px;min-height:32px;box-sizing:border-box;padding:0px 12px;border-radius:999px;background:var(--surface);color:var(--ink);text-decoration:none;font-size:13px;font-weight:500;transition:background-color 0.15s var(--site-ease)}
                .site-fpill:hover{background:var(--deep)}
                .site-fart{display:inline-grid;place-items:center;width:36px;height:36px;flex:none;border-radius:10px;background:var(--deep);color:var(--ink)}
                .site-fopt{display:flex;align-items:center;gap:12px;border-radius:12px;padding:8px;color:var(--ink);text-decoration:none}
                .site-ftext{display:grid;min-width:0px;flex:1 1 0%}
                .site-fkind{flex:none;font-size:12px;color:var(--soft)}
                .site-fopt b{font-size:14px;font-weight:500;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
                .site-fopt b strong{font-weight:700}
                .site-fopt small{font-size:13px;color:var(--soft);overflow:hidden;text-overflow:ellipsis;white-space:nowrap}
                .site-fopt[aria-selected="true"]{background:var(--ink);color:var(--on-ink)}
                .site-fopt[aria-selected="true"] small{color:var(--on-ink)}
                .site-fopt[aria-selected="true"] .site-fkind{color:var(--on-ink)}
                .site-fopt[aria-selected="true"] .site-fart{background:var(--page)}
                .site-fnone{margin:0px;padding:12px 8px;color:var(--soft);font-size:14px}
                .site-fkeys{display:flex;gap:16px;padding:10px 20px;border-top:1px solid var(--line);font-size:12px;color:var(--soft)}
                @media (max-width: 760px){.site-finder{margin-top:8vh}
                .site-fkeys{display:none}
                }
                .site-settings{display:grid;gap:16px}
                .site-sethead>h1{margin:0px}
                .site-sethead>p{margin:6px 0px 0px;color:var(--soft)}
                .site-setting{display:grid;gap:12px;justify-items:start;padding:20px;border-radius:16px;background:var(--surface)}
                .site-setting>h2{margin:0px;font-size:16px}
                .site-setting>p{margin:0px;color:var(--soft)}
                .site-setrow{display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:12px;justify-self:stretch}
                .site-setrow .site-themes{background:var(--deep)}
                .site-setgo{display:inline-flex;align-items:center;min-height:36px;box-sizing:border-box;padding:0px 14px;border-radius:999px;background:var(--page);color:var(--ink);text-decoration:none;font-size:14px;font-weight:500}
                .site-setgo:hover{background:var(--deep)}
                .site-scroller{display:grid;margin:0px 0px 1rem}
                .site-scroller .site-track{list-style:none;margin:0px calc(-1 * var(--site-bleed, 0px));padding:0px var(--site-bleed, 0px) 4px;scroll-padding-inline:var(--site-bleed, 0px);display:grid;grid-auto-flow:column;grid-auto-columns:var(--site-column, min(560px, 88%));gap:16px;overflow-x:auto;overscroll-behavior-x:contain;scroll-snap-type:x mandatory;scrollbar-width:none}
                .site-scroller .site-track::-webkit-scrollbar{display:none}
                .site-scroller .site-track>li{scroll-snap-align:start;min-width:0px}
                .site-arrows{display:none;justify-self:end;gap:8px;margin-bottom:12px}
                .site-scroller[data-ready] .site-arrows{display:flex}
                .site-scroller.site-still .site-arrows{display:none}
                .site-round{display:grid;place-items:center;width:36px;height:36px;padding:0px;border:0px none currentColor;border-radius:50%;background:var(--surface);color:var(--ink);cursor:pointer;transition:background-color 0.15s var(--site-ease)}
                .site-round:hover{background:var(--deep)}
                .site-round:disabled{opacity:0.4;cursor:default;background:var(--surface)}
                .site-dots{display:none;justify-content:center;gap:8px;margin-top:16px}
                .site-scroller[data-ready] .site-dots{display:flex}
                .site-dots span{width:8px;height:8px;border-radius:999px;background:var(--deep);cursor:pointer;transition:width 0.45s cubic-bezier(0.32, 0.72, 0, 1),background-color 0.45s cubic-bezier(0.32, 0.72, 0, 1)}
                .site-dots span.site-on{width:24px;background:var(--soft)}
                .site-headed{display:flex;align-items:center;justify-content:space-between;gap:12px;margin-bottom:16px}
                .site-headed>h2{margin:0px}
                .site-headed .site-arrows{margin-bottom:0px}
                .site-scroller.site-grid .site-headed{margin-bottom:24px}
                .site-scroller.site-grid .site-dots{margin-top:24px}
                .site-scroller.site-grid .site-track{grid-auto-columns:var(--site-column, 82%)}
                .site-scroller.site-grid .site-track>li{display:grid}
                @media (min-width: 721px){.site-scroller.site-grid .site-track{grid-auto-columns:calc((100% - 16px) / 2)}
                .site-scroller.site-grid .site-track:has(> li:nth-child(5)){grid-template-rows:repeat(2, auto);row-gap:32px}
                .site-scroller.site-grid .site-track:has(> li:nth-child(5))>li{scroll-snap-align:none}
                .site-scroller.site-grid .site-track:has(> li:nth-child(5))>li:nth-child(4n+1){scroll-snap-align:start}
                }
                @media (min-width: 1024px){.site-scroller.site-grid .site-track,.site-scroller.site-grid .site-track:has(> li:nth-child(5)){margin:0px;padding:0px;overflow:visible;grid-auto-flow:row;grid-template-columns:repeat(3, minmax(0px, 1fr));grid-template-rows:none;gap:32px 16px}
                .site-scroller.site-grid[data-ready] .site-arrows,.site-scroller.site-grid[data-ready] .site-dots{display:none}
                }
                .site-slide{position:relative;flex:0 0 88%;max-width:36rem;min-width:0px;margin:0px;scroll-snap-align:start}
                .site-slide figcaption{display:flex;align-items:center;min-height:32px;padding-right:40px;font-size:13px;font-weight:500;margin:0px 0px 6px}
                .site-slide .site-snippet{position:static;margin:0px}
                .site-slide .site-copy{top:0px;right:0px}
                .site-slide .site-code{padding:1rem 1.25rem 1rem 1.25rem}
                """#
    }
#endif
