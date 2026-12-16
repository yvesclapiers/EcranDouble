import SwiftUI

struct ContentView: View {
    // Pour changer les sites des deux zones, modifier les URL ici.
    @StateObject private var first = PaneModel(title: "Claude", home: URL(string: "https://claude.ai")!)
    @StateObject private var second = PaneModel(title: "GitHub", home: URL(string: "https://github.com")!)

    @State private var ratio: CGFloat = 0.5
    @State private var dragStart: CGFloat?

    private let handleSize: CGFloat = 32
    private let minRatio: CGFloat = 0.08
    private let maxRatio: CGFloat = 0.92

    var body: some View {
        GeometryReader { geo in
            let horizontal = geo.size.width > geo.size.height   // paysage = côte à côte
            let total = horizontal ? geo.size.width : geo.size.height
            let available = max(total - handleSize, 1)
            let size1 = available * ratio
            let size2 = available - size1
            let layout = horizontal
                ? AnyLayout(HStackLayout(spacing: 0))
                : AnyLayout(VStackLayout(spacing: 0))

            layout {
                PaneView(model: first)
                    .frame(width: horizontal ? size1 : nil, height: horizontal ? nil : size1)

                handle(horizontal: horizontal, available: available)

                PaneView(model: second)
                    .frame(width: horizontal ? size2 : nil, height: horizontal ? nil : size2)
            }
        }
        .ignoresSafeArea(.keyboard)
    }

    @ViewBuilder
    private func handle(horizontal: Bool, available: CGFloat) -> some View {
        let inner = horizontal
            ? AnyLayout(VStackLayout(spacing: 10))
            : AnyLayout(HStackLayout(spacing: 18))

        inner {
            Button { set(maxRatio) } label: {
                Image(systemName: horizontal ? "chevron.right.2" : "chevron.down.2")
            }
            Button { set(0.5) } label: { Image(systemName: "equal") }

            Capsule()
                .fill(.secondary.opacity(0.6))
                .frame(width: horizontal ? 5 : 56, height: horizontal ? 56 : 5)
                .padding(8)
                .contentShape(Rectangle())
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            if dragStart == nil { dragStart = ratio }
                            let delta = horizontal ? value.translation.width : value.translation.height
                            ratio = min(maxRatio, max(minRatio, (dragStart ?? ratio) + delta / available))
                        }
                        .onEnded { _ in dragStart = nil }
                )

            Button { set(minRatio) } label: {
                Image(systemName: horizontal ? "chevron.left.2" : "chevron.up.2")
            }
        }
        .font(.footnote.weight(.semibold))
        .frame(width: horizontal ? handleSize : nil, height: horizontal ? nil : handleSize)
        .frame(maxWidth: horizontal ? nil : .infinity, maxHeight: horizontal ? .infinity : nil)
        .background(.bar)
    }

    private func set(_ value: CGFloat) {
        withAnimation(.easeInOut(duration: 0.2)) { ratio = value }
    }
}
