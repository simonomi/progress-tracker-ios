//
//  SettingsView.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/25/21.
//

import SwiftUI

struct SettingsView: View {
	@State private var switchOn = true
	
    var body: some View {
		ScrollView {
			VStack {
				Toggle(isOn: $switchOn) {
					Text("Setting option")
				}
				.padding(.horizontal)
			}
		}
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
