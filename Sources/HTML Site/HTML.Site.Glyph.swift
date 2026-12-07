#if Site
    public import HTML_CSS
    public import HTML_SVG
    import W3C_SVG

    extension HTML.Site {
        /// The line drawings the frame draws itself, and the way a site draws its own in the same hand.
        public enum Glyph {}
    }

    extension HTML.Site.Glyph {
        /// A 24-unit line drawing in the current color, shown at `size` pixels.
        public static func line<Content: SVG.View>(size: Double = 18, @SVG.Builder _ content: () -> Content) -> HTML.Drawing {
            HTML.Drawing {
                svg(width: .number(size), height: .number(size), viewBox: .init(minX: 0, minY: 0, width: 24, height: 24)) { content() }
                    .fill(.none)
                    .stroke(.currentColor)
                    .strokeWidth(2)
                    .strokeLinecap(.round)
                    .strokeLinejoin(.round)
                    .attribute("aria-hidden", "true")
            }
        }

        /// A page with a column on its left: the button that collapses and opens the sidebar.
        public static let side = line(size: 20) {
            SVG.rect(x: 3, y: 4, width: 18, height: 16).rx(3)
            SVG.path(d: "M9 4v16")
        }

        /// A person: the one a page is drawn for.
        public static let person = line(size: 16) {
            SVG.circle(cx: 12, cy: 8, r: 4)
            SVG.path(d: "M4 21c0-4 3.6-7 8-7s8 3 8 7")
        }

        /// A door with an arrow out of it: the way out.
        public static let leave = line(size: 16) {
            SVG.path(d: "M9 21H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h3")
            SVG.path(d: "M16 17l5-5-5-5M21 12H9")
        }
    }
#endif
