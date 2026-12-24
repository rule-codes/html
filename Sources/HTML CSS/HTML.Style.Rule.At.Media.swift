#if CSS
    import HTML
    import W3C_CSS
    import W3C_CSS_Media_Queries

    extension HTML.Style.Rule.At.Media {

        public static let dark = Self(W3C.CSS.Media.dark)

        public static let print = Self(W3C.CSS.Media.print)
        public static let desktop = Self(W3C.CSS.Media.desktop)
        public static let mobile = Self(W3C.CSS.Media.mobile)
        public static let tablet = Self(W3C.CSS.Media.tablet)
        public static let landscape = Self(W3C.CSS.Media.landscape)
        public static let portrait = Self(W3C.CSS.Media.portrait)

        public static let retina = Self(W3C.CSS.Media.retina)

        public static let smallMobile = Self(W3C.CSS.Media.smallMobile)
        public static let largeMobile = Self(W3C.CSS.Media.largeMobile)
        public static let largeDesktop = Self(W3C.CSS.Media.largeDesktop)
        public static let hover = Self(W3C.CSS.Media.hover)
        public static let reducedMotion = Self(W3C.CSS.Media.reducedMotion)
    }
#endif
