//
//  PlayIcon.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/14/21.
//

import SwiftUI

struct PlayIcon: View {
	var body: some View {
		ZStack {
		Image(systemName: "play.fill")
			.resizable()
			.frame(width: 70, height: 70)
			.foregroundColor(
				Color(
					hue: 0,
					saturation: 0,
					brightness: 1,
					opacity: 0.25
				)
			)
		
			ZStack {
				RadialGradient(
					gradient: Gradient(
						colors: [
							//Color.white,
							Color(hue: 0, saturation: 0, brightness: 0.8),
							Color.clear
						]
					),
					center: .center,
					startRadius: 00,
					endRadius: 145
				)
				.frame(width: 210, height: 290)
	
				Image(systemName: "play.fill")
					.resizable()
					.frame(width: 70, height: 70)
					.foregroundColor(.black)
			}
			.compositingGroup()
			.luminanceToAlpha()
		}
	}
}

struct PlayIcon_Previews: PreviewProvider {
	static var previews: some View {
		ForEach(0..<2) { index in
			ZStack {
				ModelData().shows[index].image
					.frame(width: 210, height: 290)
				PlayIcon()
			}
			.previewLayout(.fixed(width: 210, height: 290))
		}
	}
}
