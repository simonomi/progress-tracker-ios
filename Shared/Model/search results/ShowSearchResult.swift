//
//  ShowSearchResult.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 7/31/21.
//

import Foundation

struct ShowSearchResult: Codable, Hashable {
	var show: ShowResult
	
//	func getShow() -> Show {
//		return Show(
//			id: show.id,
//			name: show.name,
//			status: show.status
//		)
//	}
}

struct ShowResult: Codable, Identifiable, Hashable {
	var id: Int
	var name: String
	var type: String
	var language: String
	var genres: [String]
	var status: String
	var runtime: Int?
	var averageRuntime: Int
	var premiered: String
	var summary: String?
	var updated: Int
	
	var schedule: ScheduleResult
	var externals: ExternalsResult
	var image: ImageResult?
}

struct ScheduleResult: Codable, Hashable {
	var time: String
	var days: [String]
}

struct ExternalsResult: Codable, Hashable {
	var imdb: String?
}
