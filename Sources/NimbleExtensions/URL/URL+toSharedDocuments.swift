//
//  URL+toSharedDocuments.swift
//  Feather
//
//  of pxx917144686 for 2025.09.06.
//

import Foundation.NSURL

extension URL {
	/// Convert normal url to one that can be opened with files app
	public func toSharedDocumentsURL() -> URL? {
		let urlString = self.absoluteString
		
		guard urlString.hasPrefix("file://") else {
			return nil
		}
		
		let newURLString = "shareddocuments://" + urlString.dropFirst("file://".count)
		return URL(string: newURLString)
	}
}
