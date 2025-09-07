//
//  View+compatTransition.swift
//  NimbleKit
//
//  of pxx917144686 for 2025.09.06
//

import SwiftUI

// MARK: - 视图兼容性过渡扩展
extension View {
	@ViewBuilder
	/// 提供兼容性过渡动画效果
	/// - Returns: 根据iOS版本返回适当的过渡动画
	public func compatTransition() -> some View {
		if #available(iOS 17.0, *) {
			// iOS 17及以上使用模糊替换过渡
			self.transition(.blurReplace)
		} else {
			// 较低版本使用组合过渡效果（透明度+缩放+透明度）
			self.transition(AnyTransition.opacity.combined(with: .scale).combined(with: .opacity))
		}
	}
}
