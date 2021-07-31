//
//  PosterItem.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI

struct PosterItem: View {
	var show: Show
	var selected: Bool
	let width = (UIScreen.main.bounds.size.width - 20) / 3
	
    var body: some View {
		show.image
			.resizable()
			.frame(width: width, height: (59 * width) / 42)
			.cornerRadius(selected ? 0 : 10)
			.shadow(radius: 3)
    }
}

struct PosterItem_Previews: PreviewProvider {
    static var previews: some View {
		PosterItem(show: ModelData().shows[0], selected: false)
    }
}
