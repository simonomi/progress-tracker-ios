//
//  TimeButton.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/23/21.
//

import SwiftUI

//struct TimeButton: View {
//	@EnvironmentObject var modelData: ModelData
//	@State private var pickingTime: Bool = false
//	var show: Show
//	
//	var showIndex: Int {
//		modelData.shows.firstIndex(where: {$0.id == show.id})!
//	}
//	
//    var body: some View {
//		ZStack {
//			if (!pickingTime) {
//				Button(action: {
//					UIImpactFeedbackGenerator(style: .soft).impactOccurred()
//					
//					withAnimation {
//						pickingTime = true
//					}
//				}) {
//					Image(systemName: "clock.fill")
//						.foregroundColor(.yellow)
//				}
//				.buttonStyle(PlainButtonStyle())
//				.zIndex(1)
//			}
//			
//			if pickingTime {
//				HStack(alignment: .center, spacing: 5) {
//					TimePicker(
//						hours: $modelData.shows[showIndex]._hours,
//						minutes: $modelData.shows[showIndex].minutes,
//						seconds: $modelData.shows[showIndex].seconds
//					)
//					Button(action: {
//						UIImpactFeedbackGenerator(style: .soft).impactOccurred()
//						
//						withAnimation {
//							pickingTime = false
//						}
//					}) {
//						Image(systemName: "lessthan")
//							.resizable()
//							.frame(width: 9, height: 16)
//							.foregroundColor(Color(.label))
//							.padding(.trailing, 5)
//					}
//					.buttonStyle(PlainButtonStyle())
//				}
//				.padding(5)
//				.background(Color(.systemBackground))
//				.cornerRadius(10)
//				.transition(AnyTransition.opacity.animation(.easeInOut(duration: 0.2)))
//				.zIndex(2)
//			}
//		}
//    }
//}
//
//struct TimeButton_Previews: PreviewProvider {
//    static var previews: some View {
//		TimeButton(show: ModelData().shows[0])
//			.environmentObject(ModelData())
//    }
//}
