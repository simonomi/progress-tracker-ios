//
//  CompleteEpisodeButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct CompleteEpisodeButton: View {
	@EnvironmentObject var modelData: ModelData
	
	var show: Show
	var list: ScrollViewProxy?
	
	var showIndex: Int {
		modelData.shows.firstIndex(where: {$0.id == show.id})!
	}
	
    var body: some View {
		Button(action: {
			UIImpactFeedbackGenerator(style: .soft).impactOccurred()
			
//			if modelData.shows[showIndex].completeEpisode() {
//				DispatchQueue.main.asyncAfter(
//					deadline: DispatchTime.now() + 0.1
//				) {
//					withAnimation(.easeInOut) {
//						list!.scrollTo(
//							show.id,
//							anchor: .topTrailing
//						)
//					}
//				}
//			}
		}) {
			Image(systemName: show.isComplete() ? "arrow.counterclockwise.circle.fill" : "checkmark.circle.fill")
				.foregroundColor(.green)
		}
		.buttonStyle(PlainButtonStyle())
    }
}

struct CompleteEpisodeButton_Previews: PreviewProvider {
    static var previews: some View {
		CompleteEpisodeButton(show: ModelData().shows[0])
			.environmentObject(ModelData())
    }
}
