//
//  OtherButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct OtherButton: View {
	@State private var buttonPressed: Bool? = false
	
	var show: Show
	
    var body: some View {
		ZStack {
			NavigationLink (
				destination: DetailsView(show: show)
					.navigationBarTitle("", displayMode: .inline),
				tag: true,
				selection: $buttonPressed
			) {}
			
			Button(action: {
				UIImpactFeedbackGenerator(style: .soft).impactOccurred()
				
				buttonPressed = true
			}) {
				Image(systemName: "ellipsis.circle.fill")
					.foregroundColor(.gray)
			}
			.buttonStyle(PlainButtonStyle())
		}
    }
}

struct OtherButton_Previews: PreviewProvider {
    static var previews: some View {
		OtherButton(show: ModelData().shows[0])
			.environmentObject(ModelData())
	}
}
