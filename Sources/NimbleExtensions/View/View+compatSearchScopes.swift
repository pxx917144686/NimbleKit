//
//  View+compatSearchScopes.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension View {

	@ViewBuilder
	public func compatSearchScopes<T: Hashable, Content: View>(
		_ selection: Binding<T>,
		@ViewBuilder content: @escaping () -> Content
	) -> some View {
		if #available(iOS 16.4, *) {
			self.searchScopes(selection, activation: .onSearchPresentation, content)
		} else {
			self.searchScopes(selection, scopes: content)
		}
	}
}
