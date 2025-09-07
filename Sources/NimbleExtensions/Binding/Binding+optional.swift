//
//  Binding+optional.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension Binding {
	public func optional() -> Binding<Value?> {
		Binding<Value?>(
			get: { self.wrappedValue },
			set: { if let value = $0 { self.wrappedValue = value } }
		)
	}
}
