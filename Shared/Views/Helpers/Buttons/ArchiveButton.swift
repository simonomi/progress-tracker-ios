//
//  ArchiveButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct ArchiveButton: View {
	@EnvironmentObject var modelData: ModelData
	
	var show: Show
	var list: ScrollViewProxy?
	
	var showIndex: Int {
		modelData.shows.firstIndex(where: {$0.id == show.id})!
	}
	
    var body: some View {
		Button(action: {
			UIImpactFeedbackGenerator(style: .soft).impactOccurred()
			
			modelData.shows[showIndex].archived.toggle()
			
			if list != nil {
				DispatchQueue.main.asyncAfter(
					deadline: DispatchTime.now() + 0.01
				) {
					withAnimation(.easeInOut) {
						list!.scrollTo(
							show.id,
							anchor: .topTrailing
						)
					}
				}
			}
		}) {
			Image(
				systemName: show.archived ? "arrowshape.turn.up.left.circle.fill" : "archivebox.circle.fill"
			)
			.foregroundColor(.red)
		}
		.buttonStyle(PlainButtonStyle())
    }
}

struct ArchiveButton_Previews: PreviewProvider {
    static var previews: some View {
		ArchiveButton(show: ModelData().shows[0])
			.environmentObject(ModelData())
    }
}
