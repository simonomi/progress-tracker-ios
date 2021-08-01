//
//  Buttons.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/12/21.
//

import SwiftUI
import CoreHaptics

struct Buttons: View {
	@EnvironmentObject var modelData: ModelData
	
	var show: Show
	var detailsButton: Bool = false
	var list: ScrollViewProxy?
	
    var body: some View {
		HStack(alignment: .center) {
			PlayButton(show: show)
//			Spacer()
//			TimeButton(show: show)
			Spacer()
			ArchiveButton(show: show, list: list)
			Spacer()
			CompleteEpisodeButton(show: show, list: list)
			
			if detailsButton {
				Spacer()
				OtherButton(show: show)
			}
		}
		.font(.system(size: 40))
		.shadow(radius: 5)
    }
}

struct Buttons_Previews: PreviewProvider {
    static var previews: some View {
		NavigationView {
			Buttons(
				show: ModelData().shows[0],
				detailsButton: true
			)
			.environmentObject(ModelData())
			.navigationBarHidden(true)
		}
    }
}
