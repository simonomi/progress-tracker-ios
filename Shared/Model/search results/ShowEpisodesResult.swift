//
//  ShowEpisodesResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct ShowEpisodesResult: Codable, Identifiable, Hashable {
	var id: Int
	var name: String
	var season: Int
	var number: Int
	var airdate: String
	var airtime: String
	var runtime: Int
	var summary: String
	
	var image: ImageResult
}
