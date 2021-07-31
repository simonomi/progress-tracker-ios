//
//  DropDownMask.swift
//  progress tracker (iOS)
//
//  Created by Simon Pellerin on 6/12/21.
//

import SwiftUI

struct DropDownMask: View {
	var position: Int
	var height: CGFloat
	
	let animationDuration = 0.4
	
    var body: some View {
		VStack(spacing: 0) {
			HStack(spacing: 0) {
				if position == 1 || position == 2 {
					Color.black
						.mask(
							ZStack(alignment: .bottomTrailing) {
								Color.white.frame(width: 20, height: 20)
								Color.black.cornerRadius(15)
							}
							.compositingGroup()
							.luminanceToAlpha()
						)
						.transition(AnyTransition.asymmetric(
							insertion: AnyTransition.opacity.animation(
								.easeInOut(duration: animationDuration).delay(0.1)
							),
							removal: AnyTransition.opacity.animation(
								.easeInOut(duration: animationDuration - 0.3)
							)
						))
				}
				
				VStack(spacing: 0) {
					LinearGradient(
						gradient: Gradient(
							colors: [Color.clear, Color.black]),
						startPoint: .top,
						endPoint: .bottom
					)
					Color.black.frame(height: 5)
				}
				.frame(width: (UIScreen.main.bounds.size.width - 20) / 3)
				
				if position == 0 || position == 1 {
					Color.black
						.mask(
							ZStack(alignment: .bottomLeading) {
								Color.white.frame(width: 20, height: 20)
								Color.black.cornerRadius(15)
							}
							.compositingGroup()
							.luminanceToAlpha()
						)
						.transition(AnyTransition.asymmetric(
							insertion: AnyTransition.opacity.animation(
								.easeInOut(duration: animationDuration).delay(0.1)
							),
							removal: AnyTransition.opacity.animation(
								.easeInOut(duration: animationDuration - 0.3)
							)
						))
				}
			}
			
			ZStack(alignment: .top) {
				if position == 0 {
					HStack(spacing: 0) {
						Color.black.frame(width: 20)
						Color.clear
					}
					.frame(height: 20)
					.transition(
						AnyTransition.opacity.animation(
							.easeInOut(duration: animationDuration)
						)
					)
				}
				
				Color.black
					.frame(height: height)
					.cornerRadius(15)
				
				if position == 2 {
					HStack(spacing: 0) {
						Color.clear
						Color.black.frame(width: 20)
					}
					.frame(height: 20)
					.transition(
						AnyTransition.opacity.animation(
							.easeInOut(duration: animationDuration)
						)
					)
				}
			}
		}
		.frame(height: height + 55)
    }
}

struct DropDownMask_Previews: PreviewProvider {
    static var previews: some View {
		DropDownMask(position: 1, height: 50)
    }
}
