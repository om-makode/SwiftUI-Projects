//
//  SecondView.swift
//  Simple Navigation Project
//
//  Created by next on 25/09/25.
//


import WebKit
import SwiftUI

struct SecondView: View {
    var body: some View {
        WebView(urlString: "https://www.google.com")
            .navigationTitle("Google")
            .navigationBarTitleDisplayMode(.inline)
    }
}

// UIKit WebView wrapped for SwiftUI
struct WebView: UIViewRepresentable {
    let urlString: String
    func makeUIView(context: Context) -> WKWebView { WKWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let url = URL(string: urlString) {
            uiView.load(URLRequest(url: url))
        }
    }
}


struct SecondView_Previews: PreviewProvider {
    static var previews: some View {
        SecondView()
    }
}
