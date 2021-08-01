//
//  Season.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct Season: Hashable, Codable, Identifiable, Comparable {
	var id: Int
	var name: String
	var number: Int
	var summary: String
	var archived: Bool
	var starred: Bool
	var unfolded: Bool
	var episodes: [Episode]
	
//	var image: Image
	
	
	static func < (lhs: Season, rhs: Season) -> Bool {
		return lhs.number < rhs.number
	}
}
