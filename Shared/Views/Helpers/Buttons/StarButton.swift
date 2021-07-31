//
//  StarButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct StarButton: View {
	@EnvironmentObject var modelData: ModelData
	
	var show: Show
	
	var showIndex: Int {
		modelData.shows.firstIndex(where: {$0.id == show.id})!
	}
	
    var body: some View {
		Button(action: {
			UIImpactFeedbackGenerator(style: .soft).impactOccurred()
			modelData.shows[showIndex].starred.toggle()
		}) {
			ZStack {
				Image(systemName: "star.fill")
					.foregroundColor(show.starred ? .yellow : Color(.systemBackground))
				Image(systemName: "star")
					.foregroundColor(.gray)
			}
		}
	}
}

struct StarButton_Previews: PreviewProvider {
    static var previews: some View {
		StarButton(show: ModelData().shows[0])
			.environmentObject(ModelData())
    }
}
