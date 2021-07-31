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
	var seasonIndex: Int
	
    var body: some View {
		VStack(spacing: 5) {
			ForEach(0..<show.episodeData[seasonIndex]) { episodeIndex in
				ZStack(alignment: .leading) {
					Button(action: {
						UIImpactFeedbackGenerator(style: .soft).impactOccurred()
						flipped[episodeIndex].toggle()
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
								Text("Episode \(episodeIndex + 1)")
									.font(.title)
								Spacer()
								Image(systemName: flipped[episodeIndex] ? "checkmark.circle.fill" : "circle")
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
			EpisodeList(show: ModelData().shows[0], seasonIndex: 0)
		}
    }
}
