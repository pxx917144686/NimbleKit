//
//  UIApplication+exitAndSuspend.swift
//  Loader
//
//  of pxx917144686 for 2025.09.06.
//

import UIKit.UIApplication

extension UIApplication {
	/// Exit the application after an operation is complete
	public func suspend() {
		CFPreferencesAppSynchronize(kCFPreferencesCurrentApplication)
		self.perform(#selector(NSXPCConnection.suspend))
		DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
			exit(0)
		}
	}
    /// Exit the application and reopens
    public func suspendAndReopen() {
            suspend()
            UIApplication.openApp(with: Bundle.main.bundleIdentifier!)
        }
}
