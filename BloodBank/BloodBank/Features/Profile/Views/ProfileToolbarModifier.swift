//
//  ProfileToolbarModifier.swift
//  BloodBank
//
//  Created by Pratik Haridas Ghadge on 07/09/25.
//

import SwiftUI

struct ProfileToolbarModifier: ViewModifier {
    @EnvironmentObject var router: Router
    
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        router.push(.profile)
                    } label: {
                        Image(systemName: "person.crop.circle")
                            .resizable()
                            .frame(width: 28, height: 28)
                            .foregroundColor(.red)
                    }
                }
            }
    }
}

extension View {
    func withProfileButton() -> some View {
        self.modifier(ProfileToolbarModifier())
    }
}
