//
//  PosterView.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI

//struct PosterView: View {
//	@EnvironmentObject var modelData: ModelData
//	@State private var selectedId: Int?
//	@State private var openSettings: Bool?
//	
////	private let categoryColors = [
////		"1watching": Color(.orange),
////		"2to watch": Color(.label),
////		"3complete": Color(hue: 0.4, saturation: 1, brightness: 0.7),
////		"4archived": Color(.red)
////	]
//	
//    var body: some View {
//		NavigationView {
//			ScrollViewReader { list in
//				ScrollView(.vertical) {
//					VStack(alignment: .leading, spacing: 5) {
//						ForEach(modelData.categories.keys.sorted(), id: \.self) { key in
//							HStack {
//								Text(key.suffix(key.count - 1).capitalized)
//									.font(.largeTitle)
//	//								.foregroundColor(categoryColors[key])
//								
//								Spacer()
//								
//								if (key.prefix(1) == "1") {
//									NavigationLink (
//										destination: SettingsView()
//											.navigationBarTitle(
//												"Settings",
//												displayMode: .inline
//											),
//										tag: true,
//										selection: $openSettings
//									) {}
//									
//									Button(action: {
//										openSettings = true
//									}) {
//										Image(systemName: "gearshape")
//											.font(.title)
//											.foregroundColor(.primary)
//									}
//								}
//							}
//							
//							PosterCategory(
//								shows: modelData.categories[key]!.sorted(),
//								selectedId: $selectedId,
//								list: list
//							)
//						}
//					}
//				}
//				.padding(.horizontal, 5)
//				.frame(width: UIScreen.main.bounds.size.width)
//			}
//			.navigationBarHidden(true)
//		}
//    }
//}
//
//struct PosterView_Previews: PreviewProvider {
//    static var previews: some View {
//		PosterView()
//			.environmentObject(ModelData())
//    }
//}
