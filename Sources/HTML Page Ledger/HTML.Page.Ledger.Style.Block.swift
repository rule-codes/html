#if Ledger
    import HTML
    import HTML_Page
    import IEC
    import IEC_61966
    import IEC_61966_2_1

    extension HTML.Page.Ledger.Style {
        struct Block {
            var preludes: [String]
            var declarations: [Declaration] = []
        }
    }

    extension HTML.Page.Ledger.Style.Block {
        var colors: [String: IEC.`61966`.`2`.`1`.SRGB] {
            declarations.reduce(into: [:]) { colors, declaration in
                guard declaration.name.hasPrefix("--"), declaration.value.hasPrefix("#") else { return }
                colors[String(declaration.name.dropFirst(2))] = IEC.`61966`.`2`.`1`.SRGB(
                    hex: String(declaration.value.prefix(7))
                )
            }
        }

        var isStill: Bool {
            preludes.contains { prelude in
                prelude.filter { !$0.isWhitespace } == "@media(prefers-reduced-motion:no-preference)"
            }
        }

        func moves(_ motion: HTML.Page.Ledger.Style.Motion) -> Bool {
            preludes.last?.hasPrefix("@" + motion.rawValue) == true
                || declarations.contains { $0.name.hasPrefix(motion.rawValue) }
        }
    }
#endif
