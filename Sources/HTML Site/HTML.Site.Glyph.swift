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

        /// A magnifying glass: the way to search.
        public static let glass = line(size: 20) {
            SVG.circle(cx: 11, cy: 11, r: 7)
            SVG.path(d: "M21 21l-4.3-4.3")
        }

        public static let screen = line(size: 14) {
            SVG.rect(x: 3, y: 4, width: 18, height: 12).rx(2)
            SVG.path(d: "M8 20h8M12 16v4")
        }

        public static let sun = line(size: 14) {
            SVG.circle(cx: 12, cy: 12, r: 4)
            SVG.path(d: "M12 2v2M12 20v2M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M2 12h2M20 12h2M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4")
        }

        public static let moon = line(size: 14) {
            SVG.path(d: "M21 12.8A9 9 0 1 1 11.2 3a7 7 0 0 0 9.8 9.8z")
        }

        /// A door with an arrow out of it: the way out.
        public static let leave = line(size: 16) {
            SVG.path(d: "M9 21H6a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h3")
            SVG.path(d: "M16 17l5-5-5-5M21 12H9")
        }

        /// A question in a circle: the way to help.
        public static let help = line(size: 18) {
            SVG.circle(cx: 12, cy: 12, r: 9)
            SVG.path(d: "M9.500 9.500a2.500 2.500 0 1 1 3.700 2.200c-.800.450-1.200 1-1.200 1.800M12 17h.010")
        }

        /// A point to the right: what folds open beside.
        public static let chevron = line(size: 14) {
            SVG.path(d: "M9 6l6 6-6 6")
        }

        /// Two sliders: the settings.
        public static let sliders = line(size: 18) {
            SVG.path(d: "M4 7h8M16 7h4M4 17h4M12 17h8")
            SVG.circle(cx: 14, cy: 7, r: 2)
            SVG.circle(cx: 10, cy: 17, r: 2)
        }

        /// A cross: what closes.
        public static let close = line {
            SVG.path(d: "M6 6l12 12M18 6L6 18")
        }
    }
#endif
