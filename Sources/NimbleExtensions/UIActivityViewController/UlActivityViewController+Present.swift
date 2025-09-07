//
//  UlActivityViewController+Present.swift
//  NimbleKit
//
//  of pxx917144686 for 2025.09.06.
//

import UIKit.UIActivityViewController

extension UIActivityViewController {
	static public func show(
		_ presenter: UIViewController = UIApplication.topViewController()!,
		activityItems: [Any],
		applicationActivities: [UIActivity]? = nil
	) {
		let controller = Self(
			activityItems: activityItems,
			applicationActivities: applicationActivities
		)
		presenter.present(controller, animated: true)
	}
}
