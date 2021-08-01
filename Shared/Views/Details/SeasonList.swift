//
//  EpisodeList.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/15/21.
//

import SwiftUI

struct SeasonList: View {
	@State var show: Show
	
    var body: some View {
		VStack(spacing: 5) {
			ForEach(show.episodeData.indices) { index in
				VStack(spacing: 5) {
					Button(action: {
						UIImpactFeedbackGenerator(style: .soft).impactOccurred()
						withAnimation {
							show.episodeData[index].unfolded.toggle()
						}
					}) {
						ZStack {
							LinearGradient(
								gradient: Gradient(
									colors: [
										Color(
											hue: 0.96,
											saturation: 0.9,
											brightness: 0.87
										),
										Color(
											hue: 0.96,
											saturation: 0.7,
											brightness: 0.8
										)
									]
								),
								startPoint: .leading,
								endPoint: .trailing
							)
							
							HStack {
								Text("Season \(show.episodeData[index].number)")
									.font(.largeTitle)
								Spacer()
								Image(systemName: "control")
									.resizable()
									.frame(width: 30, height: 20)
									.rotationEffect(show.episodeData[index].unfolded ? .degrees(180) : .zero)
									.animation(.easeInOut, value: show.episodeData[index].unfolded)
							}
							.padding(15)
						}
					}
					.buttonStyle(PlainButtonStyle())
					.background(Color(.systemBackground))
					.cornerRadius(15)
					.zIndex(1)
					
					if show.episodeData[index].unfolded {
						EpisodeList(show: show, season: show.episodeData[index])
							.transition(.move(edge: .top))
							.zIndex(0)
					}
				}
				.cornerRadius(15)
				.clipped()
			}
		}
		.padding(.horizontal, 5)
		.shadow(radius: 5)
		.foregroundColor(.black)
    }
}

struct SeasonList_Previews: PreviewProvider {
    static var previews: some View {
		ScrollView {
			SeasonList(show: ModelData().shows[0])
		}
    }
}
