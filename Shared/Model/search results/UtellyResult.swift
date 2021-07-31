//
//  UtellyResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct UtellyResult: Codable {
	var collection: CollectionResult
}

struct CollectionResult: Codable {
	var locations: [LocationsResult]
}

struct LocationsResult: Codable {
	var display_name: String
	var url: String
}
