//
//  SafariWebView.swift
//  NimbleKit
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI
import SafariServices

public struct SafariRepresentableView: UIViewControllerRepresentable {
	public let url: URL
	
	public init(url: URL) {
		self.url = url
	}
	
	public func makeUIViewController(context: Context) -> SFSafariViewController { return SFSafariViewController(url: url) }
	public func updateUIViewController(_ uiViewController: SFSafariViewController, context: Context) {}
}
