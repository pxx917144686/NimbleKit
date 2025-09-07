//
//  String+localized.swift
//  NimbleKit
//
//  of pxx917144686 for 2025.09.06.
//

import Foundation.NSString
import SwiftUICore

// MARK: - 字符串本地化扩展
extension String {
	// 来源: https://github.com/NSAntoine/Antoine/blob/main/Antoine/Backend/Extensions/Foundation.swift#L43-L55
	// 已获得使用许可 - 感谢 Serena!
	
	/// 根据键名获取本地化字符串
	/// - Parameter name: 本地化键名
	/// - Returns: 本地化后的字符串
	static public func localized(_ name: String) -> String {
		return NSLocalizedString(name, comment: "")
	}
	
	/// 根据键名和参数获取格式化的本地化字符串
	/// - Parameters:
	///   - name: 本地化键名
	///   - arguments: 格式化参数
	/// - Returns: 格式化后的本地化字符串
	static public func localized(_ name: String, arguments: CVarArg...) -> String {
		return String(format: NSLocalizedString(name, comment: ""), arguments: arguments)
	}
	
	/// 将当前字符串作为键名进行本地化
	/// - Returns: 本地化后的字符串
	public func localized() -> String {
		return String.localized(self)
	}
}

// MARK: - 本地化字符串键扩展
extension LocalizedStringKey {
	static public func localized(_ key: String) -> LocalizedStringKey {
		return LocalizedStringKey(key)
	}
}
