//
//  ShowSeasonsResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct ShowSeasonsResult: Codable, Identifiable, Hashable {
	var id: Int
	var number: Int
	var name: String
	
	// ?
	var premierDate: String
	var endDate: String
	
	var summary: String
	
	var image: ImageResult
}
