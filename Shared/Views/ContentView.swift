//
//  ContentView.swift
//  Shared
//
//  Created by Simon Pellerin on 6/8/21.
//

import SwiftUI

struct ContentView: View {
	@State private var selection: Tab = .list
	
	enum Tab {
		case poster
		case list
		case search
		case settings
	}
	
    var body: some View {
		TabView {
//			PosterView()
//				.tabItem {
//					Label("Poster", systemImage: "square.grid.2x2")
//				}
//				.tag(Tab.poster)
			
			SearchView()
				.tabItem {
					Label("Search", systemImage: "magnifyingglass")
				}
				.tag(Tab.search)
			
			ListView()
				.tabItem {
					Label("List", systemImage: "list.bullet")
				}
				.tag(Tab.list)
		}
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
		ContentView()
//			.preferredColorScheme(.dark)
			.environmentObject(ModelData())
    }
}
