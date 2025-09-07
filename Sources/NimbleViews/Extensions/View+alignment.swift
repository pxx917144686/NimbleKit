//
//  View+alignment.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension View {
	@ViewBuilder
	public func alignment(for alignment: NBToolbarAlignment) -> some View {
		switch alignment {
		case .leading:
			self.padding(.leading, -9)
		case .trailing:
			self.padding(.trailing, -9)
		case .none:
			self
		}
	}
}
