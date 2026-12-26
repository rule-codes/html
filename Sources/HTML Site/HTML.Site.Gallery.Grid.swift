#if Site
    import HTML

    extension HTML.Site.Gallery {
        struct Grid: Sendable {
            let cards: [Card]
        }
    }

    extension HTML.Site.Gallery.Grid: HTML.View {
        var body: some HTML.View {
            HTML.ul { cards.map { card in HTML.li { card } } }.class(HTML.Site.Class.gallery)
        }
    }
#endif
