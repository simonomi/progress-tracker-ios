//
//  CustomHeader.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/13/21.
//

import SwiftUI

struct CustomHeader: View {
	@Environment(\.colorScheme) var colorScheme
	var category: String
	
    var body: some View {
		ZStack(alignment: .leading) {
			Rectangle()
				.foregroundColor(
					Color(colorScheme == .light ? .white : .black)
				)
				.frame(width: UIScreen.main.bounds.size.width)
			Text(category.suffix(category.count - 1).capitalized)
				.padding(.leading, 5)
		}
    }
}

struct CustomHeader_Previews: PreviewProvider {
    static var previews: some View {
		CustomHeader(category: "1watching")
			.previewLayout(.fixed(width: 370, height: 25))
    }
}
