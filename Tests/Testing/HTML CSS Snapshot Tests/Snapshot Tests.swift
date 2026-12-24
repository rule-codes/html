import HTML_CSS

@MainActor
@Suite(
    .serialized,
    .snapshots(configuration: .init(recording: .missing))
)
struct `Snapshot Tests` {}
