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
	var status: String
	var runtime: Int?
	
	var startYear: String?
	var endYear: String?
	var days: [String]?
	var time: String?
	
	var episodeData: [Int]
	var completions: Int
	var season: Int
	var episode: Int
	
	var _hours: Int
	var minutes: Int
	var seconds: Int
	
	var archived: Bool
	var starred: Bool
	
	var image: Image {
		Image(String(id))
	}
	
	var openSeasons: [Bool]
	
	
	static func < (lhs: Show, rhs: Show) -> Bool {
		return lhs.getStatus() < rhs.getStatus()
	}
	
	func isWatching() -> Bool {
		return self.episode != 1 || self.season != 1 || self.completions > 0
	}
	func isComplete() -> Bool {
		return self.season > self.episodeData.count
	}
	
	mutating func completeEpisode() -> Bool {
		if self.isComplete() {
			self.completions += 1
			self.season = 1
			self.episode = 1
			return true
		}
		
		let oldState = self.getState()
		
		self.episode += 1
		if self.episode > self.episodeData[self.season - 1] {
			self.episode -= self.episodeData[self.season - 1]
			self.season += 1
		}
		
		return oldState != self.getState()
	}
	
	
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
	
	func getStatus() -> String {
		return "\(self.getState()) \(self.title)" 
	}
}
