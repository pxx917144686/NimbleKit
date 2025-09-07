//
//  UIColor+disabled.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension Color {
	/// Disabled color
	/// - Parameter color: Color
	/// - Returns: "Disabled" version of specified color
	static public func disabled() -> Color {
		.secondary.opacity(0.8)
	}
}
