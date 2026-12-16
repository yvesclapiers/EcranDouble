import SwiftUI
import WebKit

/// Une zone = un WKWebView créé une seule fois (la session et les connexions sont conservées).
final class PaneModel: ObservableObject {
    let webView: WKWebView
    let title: String
    let home: URL
    @Published var canGoBack = false
    private var observation: NSKeyValueObservation?

    init(title: String, home: URL) {
        self.title = title
        self.home = home

        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()          // cookies persistants
        config.allowsInlineMediaPlayback = true
        // Se présente comme Safari mobile (évite certains blocages de WebView)
        config.applicationNameForUserAgent = "Version/18.0 Mobile/15E148 Safari/604.1"

        let wv = WKWebView(frame: .zero, configuration: config)
        wv.allowsBackForwardNavigationGestures = true
        wv.scrollView.contentInsetAdjustmentBehavior = .automatic
        self.webView = wv

        observation = wv.observe(\.canGoBack) { [weak self] view, _ in
            DispatchQueue.main.async { self?.canGoBack = view.canGoBack }
        }
        wv.load(URLRequest(url: home))
    }
}

struct WebViewRepresentable: UIViewRepresentable {
    let webView: WKWebView
    func makeUIView(context: Context) -> WKWebView { webView }
    func updateUIView(_ uiView: WKWebView, context: Context) {}
}

struct PaneView: View {
    @ObservedObject var model: PaneModel

    var body: some View {
        VStack(spacing: 0) {
            HStack(spacing: 14) {
                Button { model.webView.goBack() } label: {
                    Image(systemName: "chevron.left")
                }
                .disabled(!model.canGoBack)

                Text(model.title)
                    .font(.footnote.weight(.semibold))
                Spacer()
                Button { model.webView.load(URLRequest(url: model.home)) } label: {
                    Image(systemName: "house")
                }
                Button { model.webView.reload() } label: {
                    Image(systemName: "arrow.clockwise")
                }
            }
            .padding(.horizontal, 12)
            .frame(height: 32)
            .background(.bar)

            WebViewRepresentable(webView: model.webView)
        }
        .clipped()
    }
}
