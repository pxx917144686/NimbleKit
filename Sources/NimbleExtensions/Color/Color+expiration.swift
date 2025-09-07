//
//  UIColor+expiration.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import SwiftUI

extension Color {
	static public func expiration(days: Int) -> Color {
		switch days {
		case ..<14:
			return .red
		case 14..<30:
			return .orange
		case 30..<60:
			return .yellow
		default:
			return .green
		}
	}
}
