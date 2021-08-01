//
//  PosterDropDown.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI
import CoreHaptics

struct PosterDropDown: View {
	@EnvironmentObject var modelData: ModelData
	
	var showId: Int
	var position: Int = 1
	var list: ScrollViewProxy?
	
	let screenWidth = UIScreen.main.bounds.size.width
	var height = CGFloat(75)
	
	var show: Show {
		modelData.shows.first(where: {$0.id == showId})!
	}
	
	
    var body: some View {
		ZStack(alignment: .bottomLeading) {
			show.image
				.resizable()
				.scaledToFill()
				.blur(radius: 5)
				.frame(width: screenWidth - 10, height: height + 55, alignment: .bottom)
				.background(
					show.image
						.resizable()
						.scaledToFill()
						.frame(width: screenWidth - 10, height: height + 55, alignment: .bottom)
						.contentShape(Rectangle())
						.clipped()
				)
				.contentShape(Rectangle())
				.clipped()
				.mask(DropDownMask(position: position, height: height))
				.allowsHitTesting(false)
				.shadow(radius: 3)
			
			HStack(spacing: 0) {
				Text(show.title)
					.offset(x: 5)
					.padding(.trailing, 5)
					.truncationMode(.tail)
				
				Spacer(minLength: 5)
				if !show.isComplete() {
//					let rewatches = show.completions > 0 ? "Rewatch \(show.completions), " : ""
//					let season = show.episodeData.count > 1 ? "Season \(show.season) / \(show.episodeData.count) , " : ""
//					let episode = "Episode \(show.episode) / \(show.episodeData[show.season - 1])"
//
//					Text(rewatches + season + episode)
//						.offset(x: -5)
//						.padding(.leading, 5)
//						.fixedSize(horizontal: true, vertical: false)
					
					Text("TK progress here")
						.offset(x: -5)
						.padding(.leading, 5)
						.fixedSize(horizontal: true, vertical: false)
				}
			}
			.foregroundColor(.white)
			.shadow(color: .black, radius: 5)
			.offset(y: -50)
			.lineLimit(1)
			
			Buttons(
				show: show,
				detailsButton: true,
				list: list
			)
			.padding(3)
		}
		.frame(width: screenWidth - 10, height: height + 55)
    }
}

struct PosterDropDown_Previews: PreviewProvider {
    static var previews: some View {
		Group {
			PosterDropDown(showId: 184)
			PosterDropDown(showId: 169)
			PosterDropDown(showId: 14459)
			PosterDropDown(showId: 23554)
		}
		.environmentObject(ModelData())
		.previewLayout(.fixed(width: 425, height: 140))
    }
}
