//
//  ShowSearchResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct ShowSearchResult: Codable, Identifiable {
	var id: Int
	var name: String
	var status: String
	var runtime: Int
	var averageRuntime: Int
	var premiered: String
	var summary: String
	var updated: Int
	
	var schedule: ScheduleResult
	var externals: ExternalsResult
	var image: ImageResult
}

struct ScheduleResult: Codable {
	var time: String
	var days: [String]
}

struct ExternalsResult: Codable {
	var imdb: String
}
