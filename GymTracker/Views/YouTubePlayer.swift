import SwiftUI
import WebKit

/// YouTube's embedded player in an iframe, so form videos play without leaving the app.
struct YouTubePlayer: UIViewRepresentable {
    let videoID: String

    /// YouTube refuses to play embeds that don't say who is embedding them.
    /// For apps it asks for the bundle ID as an https origin.
    private static let origin = "https://com.gymtracker.app"

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.isScrollEnabled = false
        webView.isOpaque = false
        webView.backgroundColor = .black
        webView.loadHTMLString(html, baseURL: URL(string: Self.origin))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    private var html: String {
        """
        <!doctype html>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <style>html, body { margin: 0; height: 100%; background: #000 } iframe { width: 100%; height: 100%; border: 0 }</style>
        <iframe src="https://www.youtube.com/embed/\(videoID)?playsinline=1&rel=0&origin=\(Self.origin)"
                referrerpolicy="strict-origin-when-cross-origin"
                allow="autoplay; encrypted-media; picture-in-picture; fullscreen" allowfullscreen></iframe>
        """
    }
}
