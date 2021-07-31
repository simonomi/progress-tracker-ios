//
//  progress_trackerApp.swift
//  Shared
//
//  Created by Simon Pellerin on 6/8/21.
//

import SwiftUI

@main
struct progress_trackerApp: App {
    var body: some Scene {
        WindowGroup {
			ContentView()
				.environmentObject(ModelData())
        }
    }
}
