//
//  UIApplication+open.swift
//  NimbleKit
//
//  of pxx917144686 for 2025.09.06.
//

import UIKit.UIApplication

extension UIApplication {
	static public func open(_ url: URL) {
		Self.shared.open(url, options: [:])
	}
	
	static public func open(_ urlString: String) {
		Self.shared.open(URL(string: urlString)!, options: [:])
	}
}
