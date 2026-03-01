//
//  WebMapView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI
import WebKit

struct WebMapView: UIViewRepresentable {
    @Binding var isLoading: Bool
    
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        let webView = WKWebView(frame: .zero, configuration: config)
        
        webView.navigationDelegate = context.coordinator
        webView.scrollView.isScrollEnabled = false
        webView.isOpaque = false
        webView.backgroundColor = .clear
        
        // Start hidden to avoid the flash of the full website
        webView.alpha = 0
        
        if let url = URL(string: "https://chiblockbuilder.com/city-owned-lots/") {
            webView.load(URLRequest(url: url))
        }
        return webView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate {
        var parent: WebMapView
        init(_ parent: WebMapView) { self.parent = parent }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            let js = """
            (function() {
                var style = document.createElement('style');
                style.innerHTML = `
                    /* 1. Nuke everything that isn't the map */
                    nav, footer, .navbar, .alert, hr, .bg-dark-blue { 
                        display: none !important; 
                    }

                    /* 2. Force the root containers to have ZERO padding/margin at the top */
                    html, body, #main-body, .container-fluid, .row {
                        margin-top: 0 !important;
                        padding-top: 0 !important;
                        top: 0 !important;
                        position: relative !important;
                    }

                    /* 3. Pull the Map container to the absolute top-left */
                    #SalesHistoryMap {
                        position: fixed !important;
                        top: 0 !important;
                        left: 0 !important;
                        width: 100vw !important;
                        height: 100vh !important;
                        z-index: 99999 !important;
                        margin: 0 !important;
                    }

                    /* 4. Ensure nested map elements fill the screen */
                    .map-viewer, .maplibregl-map, canvas.maplibregl-canvas {
                        width: 100vw !important;
                        height: 100vh !important;
                        top: 0 !important;
                    }

                    /* Hide the filter row inside the map container if it exists */
                    #SalesHistoryMap > .row:first-child {
                        display: none !important;
                    }
                `;
                document.head.appendChild(style);

                // Force map resize
                setTimeout(function() {
                    window.dispatchEvent(new Event('resize'));
                }, 300);
            })();
            """
            
            webView.evaluateJavaScript(js) { _, _ in
                // Small delay to ensure the map has resized before showing
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                    withAnimation(.easeIn(duration: 0.4)) {
                        self.parent.isLoading = false
                        webView.alpha = 1
                    }
                }
            }
        }
    }
}
