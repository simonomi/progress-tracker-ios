//
//  ListRow.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI

struct ListRow: View {
	var show: Show
	var list: ScrollViewProxy?
	
//	var titleColor: Color {
//		switch show.getState() {
//		case "1watching":
//			return Color(.orange)
//		case "3complete":
//			return Color(hue: 0.4, saturation: 1, brightness: 0.7)
//		case "4archived":
//			return Color(.red)
//		default:
//			return Color(.label)
//		}
//	}
	
	
    var body: some View {
		HStack(alignment: .top, spacing: 5) {
			show.image
				.resizable()
				.frame(width: 84, height: 118)
			VStack(alignment: .leading) {
				Text(show.title)
					.font(.title)
//					.foregroundColor(titleColor)
				
				if !show.isComplete() {
//					let rewatches = show.completions > 0 ? "Rewatch \(show.completions), " : ""
//					let season = show.episodeData.count > 1 ? "Season \(show.season) / \(show.episodeData.count), " : ""
//					let episode = "Episode \(show.episode) / \(show.episodeData[show.season - 1])"
//
//					Text(rewatches + season + episode)
//						.foregroundColor(.secondary)
					Text("TK progress here")
				}
				
				Spacer()
				Buttons(show: show, list: list)
				Spacer()
			}
			.frame(height: 118)
		}
	}
}

struct ListRow_Previews: PreviewProvider {
	static var modelData = ModelData()
	
    static var previews: some View {
		Group {
			ListRow(
				show: modelData.shows[1]
			)
			ListRow(
				show: modelData.shows[10]
			)
			ListRow(
				show: modelData.shows[modelData.shows.count - 10]
			)
			ListRow(
				show: modelData.shows[modelData.shows.count - 1]
			)
		}
		.environmentObject(modelData)
		.previewLayout(.fixed(width: 450, height: 118))
//		.preferredColorScheme(.dark)
    }
}
