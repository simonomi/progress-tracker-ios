//
//  ModelData.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/8/21.
//

import Foundation

final class ModelData: ObservableObject {
	@Published var shows: [Show] = load("show output.json")
	
	var categories: [String: [Show]] {
		Dictionary(
			grouping: shows,
			by: { $0.getState() }
		)
	}
	
	func sort() {
		self.shows = self.shows.sorted()
	}
}

func load<T: Decodable>(_ filename: String) -> T {
	let data: Data
	
	guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
	else {
		fatalError("Couldn't find \(filename) in main bundle.")
	}
	
	do {
		data = try Data(contentsOf: file)
	} catch {
		fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
	}
	
	do {
		return try JSONDecoder().decode(T.self, from: data)
	} catch {
		fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
	}
}
