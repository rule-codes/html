#if Layout
    import Layout
    import W3C_CSS
    import W3C_CSS_Alignment

    extension W3C.CSS.AlignItems {

        init(_ alignment: Layout::Layout.Cross.Alignment) {
            switch alignment {
            case .leading: self = .flexStart
            case .center: self = .center
            case .trailing: self = .flexEnd
            case .fill: self = .stretch
            }
        }
    }
#endif
