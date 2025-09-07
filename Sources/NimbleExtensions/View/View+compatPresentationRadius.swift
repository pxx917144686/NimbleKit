//
//  View+compatPresentationRadius.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension View {
	@ViewBuilder
	public func compatPresentationRadius(_ cornerRadius: CGFloat?) -> some View {
		if #available(iOS 16.4, *) {
			self.presentationCornerRadius(cornerRadius)
		} else {
			self
		}
	}
}
