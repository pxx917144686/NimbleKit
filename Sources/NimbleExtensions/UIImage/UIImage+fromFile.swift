//
//  UIImage+url.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import UIKit.UIImage

extension UIImage {
	static public func fromFile(_ url: URL?) -> UIImage? {
		guard let url = url else {
			return nil
		}
		
		return UIImage(contentsOfFile: url.path)
	}
}

