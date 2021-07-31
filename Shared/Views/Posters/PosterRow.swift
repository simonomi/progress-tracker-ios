//
//  PosterRow.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/8/21.
//

import SwiftUI

struct PosterRow: View {
	var shows: ArraySlice<Show>
	@Binding var selectedId: Int?
	var list: ScrollViewProxy?
	
    var body: some View {
		VStack(alignment: .leading, spacing: 0) {
			HStack(spacing: 5) {
				ForEach(shows) { show in
					ZStack {
						Button(action:{
							UIImpactFeedbackGenerator(style: .light).impactOccurred()
							
							withAnimation {
								if selectedId == show.id {
									selectedId = nil
								} else {
									selectedId = show.id
								}
							}
						}) {
							PosterItem(
								show: show,
								selected: selectedId == show.id
							)
						}
					}
				}
			}
			
			if selectedId != nil && shows.filter{$0.id == selectedId}.count > 0 {
				PosterDropDown(
					showId: selectedId!,
					position: shows.firstIndex(where: {$0.id == selectedId})! % 3,
					list: list
				)
				.offset(y: -50)
				.padding(.bottom, -50)
			}
		}
    }
}

struct PosterRow_Previews: PreviewProvider {
    static var previews: some View {
		PosterRow(
			shows: ModelData().shows[0..<3],
			selectedId: .constant(184)
		)
		.environmentObject(ModelData())
    }
}
