//
//  PosterCategory.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/12/21.
//

import SwiftUI

struct PosterCategory: View {
	var shows: [Show]
	@Binding var selectedId: Int?
	var list: ScrollViewProxy?
	
    var body: some View {
		VStack(alignment: .leading, spacing: 5) {
			ForEach(shows.indices) { index in
				if index % 3 == 0 {
					PosterRow(
						shows: shows[min(index, shows.count)..<min(index + 3, shows.count)],
						selectedId: $selectedId,
						list: list
					)
				}
			}
		}
    }
}

struct PosterCategory_Previews: PreviewProvider {
    static var previews: some View {
		ScrollView {
			PosterCategory(
				shows: Array(ModelData().shows[0..<5]),
				selectedId: .constant(184)
			)
			.environmentObject(ModelData())
		}
    }
}
