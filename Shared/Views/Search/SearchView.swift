//
//  SearchView.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/25/21.
//

import SwiftUI

struct SearchView: View {
	@State private var searchText = ""
	@FocusState private var isEditing: Bool
	
    var body: some View {
		VStack(spacing: 0) {
			HStack(spacing: 0) {
				TextField("Search", text: $searchText)
					.padding(7)
					.padding(.leading, 25)
					.background(Color(.systemGray6))
					.cornerRadius(8)
					.overlay(
						HStack {
							Image(systemName: "magnifyingglass")
								.foregroundColor(.gray)
								.frame(
									minWidth: 0,
									maxWidth: .infinity,
									alignment: .leading
								)
								.padding(.leading, 8)
							
							if isEditing && searchText.count > 0 {
								Button(action: {
									searchText = ""
								}) {
									Image(systemName: "multiply.circle.fill")
										.foregroundColor(.gray)
										.padding(.trailing, 8)
								}
							}
						}
					)
					.padding(.horizontal, 10)
					.focused($isEditing)
					.submitLabel(.search)
					.transition(.move(edge: .trailing))
					.animation(.default, value: isEditing)
				
				if isEditing {
					Button("Cancel") {
						searchText = ""
						isEditing = false
					}
					.padding(.trailing, 10)
					.transition(.move(edge: .trailing))
					.animation(.default, value: isEditing)
//					.animation(.default)
				}
			}
			
			Spacer()
			
			if !isEditing && searchText != "" {
				SearchResults(search: $searchText)
					.padding(.horizontal, 5)
			}
			
			Spacer()
			Spacer()
		}
    }
}

struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
		SearchView()
    }
}
