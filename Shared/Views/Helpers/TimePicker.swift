//
//  TimePicker.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI

//struct TimePicker: View {
//	@Binding var hours: Int
//	@Binding var minutes: Int
//	@Binding var seconds: Int
//
//    var body: some View {
//		HStack(alignment: .center, spacing: 0) {
//			Picker("hour", selection: $hours) {
//				ForEach(0..<100) { number in
//					Text((number < 10 ? "0" : "") + String(number))
//				}
//			}
//			.frame(width:30, height: 30)
//			.contentShape(Rectangle())
//			.clipped()
//			.cornerRadius(7)
//
//			Text(":")
//				.font(.title)
//				.bold()
//
//			Picker("minute", selection: $minutes) {
//				ForEach(0..<60) { number in
//					Text((number < 10 ? "0" : "") + String(number))
//				}
//			}
//			.frame(width:30, height: 30)
//			.contentShape(Rectangle())
//			.clipped()
//			.cornerRadius(7)
//
//			Text(":")
//				.font(.title)
//				.bold()
//
//			Picker("second", selection: $seconds) {
//				ForEach(0..<60) { number in
//					Text((number < 10 ? "0" : "") + String(number))
//				}
//			}
//			.frame(width:30, height: 30)
//			.contentShape(Rectangle())
//			.clipped()
//			.cornerRadius(7)
//		}
//    }
//}
//
//struct TimePicker_Previews: PreviewProvider {
//	@State static var modelData = ModelData()
//
//    static var previews: some View {
//		TimePicker(
//			hours: $modelData.shows[0]._hours,
//			minutes: $modelData.shows[0].minutes,
//			seconds: $modelData.shows[0].seconds
//		)
//			.previewLayout(.fixed(width:110, height: 60))
//    }
//}
