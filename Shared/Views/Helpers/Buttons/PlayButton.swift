//
//  PlayButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

struct PlayButton: View {
	@State private var playAlert: Bool = false
	
	var show: Show
	
    var body: some View {
		Button(action: {
			UIImpactFeedbackGenerator(style: .soft).impactOccurred()
			
			playAlert = true
		}) {
			Image(systemName: "play.circle.fill")
				.foregroundColor(.blue)
		}
		.alert(isPresented: $playAlert) {
			Alert(title: Text("play"), message: Text("play button"))
		}
		.buttonStyle(PlainButtonStyle())
    }
}

struct PlayButton_Previews: PreviewProvider {
    static var previews: some View {
		PlayButton(show: ModelData().shows[0])
    }
}
