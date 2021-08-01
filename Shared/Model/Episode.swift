//
//  Episode.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct Episode: Hashable, Codable, Identifiable, Comparable {
	var id: Int
	var name: String
	var season: Int
	var number: Int
//	var airDate: String
//	var airTime: String
	var runtime: Int
	var summary: String
	var completions: Int
//	var time:
	var archived: Bool
	var starred: Bool
	
	//	var image: Image
	
	
	static func < (lhs: Episode, rhs: Episode) -> Bool {
		if lhs.season == rhs.season {
			return lhs.number < rhs.number
		}
		return lhs.season < rhs.season
	}
}
