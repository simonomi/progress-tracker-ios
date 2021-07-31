//
//  UtellyResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct UtellyResult: Codable, Hashable {
	var collection: CollectionResult
}

struct CollectionResult: Codable, Hashable {
	var locations: [LocationsResult]
}

struct LocationsResult: Codable, Hashable {
	var display_name: String
	var url: String
}
