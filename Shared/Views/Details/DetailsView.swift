//
//  DetailsView.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/13/21.
//

import SwiftUI

struct DetailsView: View {
	@EnvironmentObject var modelData: ModelData
	var show: Show
	
	@State private var playAlert: Bool = false
	@State private var pickingTime: Bool = false
	@State private var detailsAlert: Bool = false
	
	let detailHeight = CGFloat(60)
	
	var showIndex: Int {
		modelData.shows.firstIndex(where: {$0.id == show.id})!
	}
	
	var body: some View {
		ScrollView {
			VStack(alignment: .leading, spacing: 0) {
				HStack {
					Text(show.title)
						.font(.largeTitle)
					Spacer()
					StarButton(show: show)
						.font(.largeTitle)
						.shadow(radius: 3)
				}
				.padding(.horizontal)
				
				HStack(alignment: .top) {
					Button(action: {
						UIImpactFeedbackGenerator(style: .soft).impactOccurred()
						playAlert = true
					}) {
						ZStack {
							show.image
								.cornerRadius(25)
								.shadow(radius: 5)
							
							PlayIcon()
						}
					}
					.alert(isPresented: $playAlert) {
						Alert(title: Text("play"), message: Text("play button"))
					}
					
					Spacer()
					
					VStack(spacing: 0) {
						VStack(alignment: .leading, spacing: 5) {
							if show.startYear != nil {
								HStack(spacing: 5) {
									Image(systemName: "clock.arrow.circlepath")
										.resizable()
										.frame(width: 54, height: 50)
										.padding(.horizontal, 3)
									
									switch show.status {
										case "Running":
											Text("\(show.startYear!) - Now")
												.font(.title2)
										default:
											if show.endYear != nil {
												Text("\(show.startYear!) - \(show.endYear!)\(show.status == "Ended" ? "" : "?")")
													.font(.title2)
											}
									}
								}
								.frame(height: detailHeight)
							}
							
							if show.status == "Running" && show.days != nil && show.time != nil {
								HStack(spacing: 5) {
									Image(systemName: "calendar")
										.resizable()
										.frame(width: 54, height: 50)
										.padding(.horizontal, 3)
									
									VStack(alignment: .leading) {
										Text(scheduleOf(show))
										Text(show.time!)
									}
									.font(.title2)
								}
								.frame(height: detailHeight)
							}
							
							if show.runtime != nil {
								HStack(spacing: 5) {
									Image(systemName: "hourglass")
										.resizable()
										.frame(width: 33, height: 50)
										.padding(.horizontal, 13.5)
									
									Text("\(show.runtime!)min")
										.font(.title2)
								}
								.frame(height: detailHeight)
							}
						}
						.foregroundColor(.secondary)
						
						Spacer()
						
//						HStack {
//							Spacer()
							ArchiveButton(show: show)
								.font(.system(size: 50))
								.shadow(radius: 5)
//							Spacer()
//						}
						
						Spacer()
					}
					Spacer()
				}
				.padding(.horizontal, 5)
				.padding(.vertical, 10)
				
				SeasonList(show: show)
			}
			.padding(.top, 5)
		}
		.toolbar {
			EditButton()
		}
	}
	
	func scheduleOf(_ show: Show) -> String {
		var days = show.days!
		
		if days.count < 3 {
			return days.joined(separator: " and ")
		} else {
			days[days.count - 1] = "and " + days[days.count - 1]
			return days.joined(separator: ", ")
		}
	}
}

struct DetailsView_Previews: PreviewProvider {
	static var modelData = ModelData()
	
	static var previews: some View {
//		running
		DetailsView(show: modelData.shows[3])
			.environmentObject(modelData)
//		ended
//		DetailsView(show: modelData.shows[0])
//			.environmentObject(modelData)
//		TBD
//		DetailsView(show: modelData.shows[54])
//			.environmentObject(modelData)
//		long title (ended)
//		DetailsView(show: modelData.shows[36])
//			.environmentObject(modelData)
	}
}
