//
//  SearchResults.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/25/21.
//

import SwiftUI

struct SearchResults: View {
	@Binding var search: String
	
	@State private var results = [ShowResult]()
	
    var body: some View {
		if (results.count == 0) {
			ProgressView()
				.scaleEffect(3)
				.frame(width: 75, height: 75)
				.onAppear {
					getResults(search)
				}
		} else {
			ScrollView {
				VStack(spacing: 5) {
					ForEach(results) { show in
						HStack {
							if show.image == nil {
								Image("defaultImage")
									.resizable()
									.frame(width: 42, height: 59)
							} else {
								AsyncImage(url: URL(string: show.image!.medium)) { image in
									image
										.resizable()
										.frame(width: 42, height: 59)
								} placeholder: {
									ProgressView()
								}
							}

							VStack(alignment: .leading) {
								Text(show.name)
									.font(.title)
									.lineLimit(1)

								HStack {
									Text(show.premiered)
									Text(String(show.averageRuntime))
								}
								.font(.subheadline)
								.foregroundColor(.secondary)
							}

							Spacer()

							Image(systemName: "plus.circle.fill")
								.foregroundColor(.green)
								.font(.largeTitle)
						}
					}
				}
			}
		}
    }
	
	func getResults(_ search: String) {
		guard let url = URL(string: "https://api.tvmaze.com/search/shows?q=\(search)") else {
			print("Invalid URL")
			return
		}
		
		let request = URLRequest(url: url)
		
		URLSession.shared.dataTask(with: request) { data, response, error in
			if let data = data {
				if let decodedResponse = try? JSONDecoder().decode([ShowSearchResult].self, from: data) {
					DispatchQueue.main.async {
						for showSearchResult in decodedResponse {
							self.results.append(showSearchResult.show)
						}
					}
					return
				}
			}
			
			print("Fetch failed: \(error?.localizedDescription ?? "Unknown error")")
		}
		.resume()
	}
}

struct SearchResults_Previews: PreviewProvider {
    static var previews: some View {
		SearchResults(search: .constant("girls"))
    }
}
