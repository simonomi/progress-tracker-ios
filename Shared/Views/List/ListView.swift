//
//  ListView.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/10/21.
//

import SwiftUI

struct ListView: View {
	@EnvironmentObject var modelData: ModelData
	
	private let categories = [
		"1watching",
		"2to watch",
		"3complete",
		"4archived"
	]
	
    var body: some View {
		NavigationView {
			VStack(spacing: 0) {
				Rectangle()
					.edgesIgnoringSafeArea(.top)
					.frame(height: 1)
					.foregroundColor(Color(.systemBackground))
				
				ScrollViewReader { list in
					List {
						ForEach(categories, id: \.self) { category in
							if modelData.shows.filter{$0.getState() == category}.count > 0 {
								Section(header: CustomHeader(category: category)) {
									ForEach(modelData.shows.filter{$0.getState() == category}.sorted()) { show in
										NavigationLink(
											destination: DetailsView(show: show)
												.navigationBarTitle("", displayMode: .inline)
										) {
											ListRow(show: show, list: list)
										}
									}
								}
							}
						}
						.listRowInsets(EdgeInsets())
						.padding(.trailing, 5)
					}
					.listStyle(PlainListStyle())
				}
			}
			.navigationBarHidden(true)
		}
    }
}

struct ListView_Previews: PreviewProvider {
    static var previews: some View {
		ListView()
//			.preferredColorScheme(.dark)
			.environmentObject(ModelData())
    }
}
