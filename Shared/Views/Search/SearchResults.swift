//
//  SearchResults.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/25/21.
//

import SwiftUI

struct SearchResults: View {
	@Binding var search: String
	
//	@State private var results = [String]()
	
    var body: some View {
//		if (results.count == 0) {
			ProgressView()
				.scaleEffect(3)
				.frame(width: 75, height: 75)
//				.onAppear {
//					getResults(search)
//				}
//		} else {
//			ForEach(results, id: \.self) { show in
//				HStack {
//					Image("6")
//						.resizable()
//						.frame(width: 42, height: 59)
////					AsyncImage(url: URL(string: show.show.image.medium)) { image in
////						image.resizable()
////					} placeholder: {
////						ProgressView()
////					}
//
//					VStack(alignment: .leading) {
////						Text(show.title)
////							.font(.title)
////							.lineLimit(1)
//						Text("search result")
//
//						HStack {
//							Text("1970 - 2021")
//							Text("5 Seasons")
//						}
//						.font(.subheadline)
//						.foregroundColor(.secondary)
//					}
//
//					Spacer()
//
//					Image(systemName: "plus.circle.fill")
//						.foregroundColor(.green)
//						.font(.largeTitle)
//				}
//			}
//		}
    }
}

struct SearchResults_Previews: PreviewProvider {
    static var previews: some View {
		SearchResults(search: .constant("girls"))
    }
}
