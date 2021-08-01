//
//  EpisodeList.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct EpisodeList: View {
	@State private var flipped: [Bool] = [true, true, true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false]
	
	var show: Show
	var season: Season
	
    var body: some View {
		VStack(spacing: 5) {
			ForEach(season.episodes.indices) { index in
				ZStack(alignment: .leading) {
					Button(action: {
						UIImpactFeedbackGenerator(style: .soft).impactOccurred()
//						season.episodes[index].completions += 1
					}) {
						ZStack {
							LinearGradient(
								gradient: Gradient(
									colors: [
										Color(
											hue: 0.4,
											saturation: 1,
											brightness: 0.75
										),
										Color(
											hue: 0.4,
											saturation: 1,
											brightness: 0.55
										)
									]
								),
								startPoint: .leading,
								endPoint: .trailing
							)
							
							HStack {
								Text("Episode \(season.episodes[index].number + 1)")
									.font(.title)
								Spacer()
								Image(systemName: season.episodes[index].completions > 0 ? "checkmark.circle.fill" : "circle")
									.resizable()
									.frame(width: 30, height: 30)
							}
							.padding(10)
						}
					}
					.buttonStyle(PlainButtonStyle())
					.background(Color(.systemBackground))
					.cornerRadius(15)
					.padding(.horizontal, 5)
				}
			}
		}
		.foregroundColor(.black)
    }
}

struct EpisodeList_Previews: PreviewProvider {
    static var previews: some View {
		ScrollView {
			EpisodeList(show: ModelData().shows[0], season: ModelData().shows[0].episodeData[0])
		}
    }
}
