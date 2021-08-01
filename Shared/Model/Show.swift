//
//  Show.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/8/21.
//

import Foundation
import SwiftUI

struct Show: Hashable, Codable, Identifiable, Comparable {
	var id: Int
	var title: String
	var imdbId: String
	
	var status: String
	var summary: String
	
	var runtime: Int?
	var averageRuntime: Int
	
	var startDate: String = ""
	var endDate: String = ""
	
	var archived: Bool
	var starred: Bool
	
//	var schedule: Schedule
	var links: [Link]
	var episodeData: [Season]
	
//	var image: Image
	var image: Image {
		Image(String(id))
	}
	
	
	static func < (lhs: Show, rhs: Show) -> Bool {
		return  lhs.id < rhs.id
//		return lhs.getStatus() < rhs.getStatus()
	}
//
	func isWatching() -> Bool {
		return false
//		return self.episode != 1 || self.season != 1 || self.completions > 0
	}
//
	func isComplete() -> Bool {
		return false
//		return self.season > self.episodeData.count
	}
//
//	mutating func completeEpisode() -> Bool {
//		if self.isComplete() {
//			self.completions += 1
//			self.season = 1
//			self.episode = 1
//			return true
//		}
//
//		let oldState = self.getState()
//
//		self.episode += 1
//		if self.episode > self.episodeData[self.season - 1] {
//			self.episode -= self.episodeData[self.season - 1]
//			self.season += 1
//		}
//
//		return oldState != self.getState()
//	}
//
	func getState() -> String {
		if self.isComplete() {
			return "3complete"
		} else if self.archived {
			return "4archived"
		} else if self.isWatching() {
			return "1watching"
		} else {
			return "2to watch"
		}
	}
//
//	func getStatus() -> String {
//		return "\(self.getState()) \(self.title)"
//	}
}
