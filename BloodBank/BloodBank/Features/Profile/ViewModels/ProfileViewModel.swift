//
//  ProfileViewModel.swift
//  BloodBank
//
//  Created by Pratik Haridas Ghadge on 07/09/25.
//

import Foundation
import SwiftUI

final class ProfileViewModel: ObservableObject {
    @Published var user: User?
    @Published var role: Role?
    
    
    private let authViewModel: AuthViewModel
    private let appState = AppState.shared
    
    init(authViewModel: AuthViewModel) {
        self.authViewModel = authViewModel
        self.user = appState.currentUser
        self.role = authViewModel.role
    }
    
    func logout(router: Router) {
        authViewModel.logOut(router: router)
    }
    
    func getUserName() -> String {
        guard let user = self.user else {
            return ""
        }
        var name: String = ""
        if !user.organisationName.isEmpty {
            name = user.organisationName
        } else if !user.hospitalName.isEmpty {
            name = user.hospitalName
        } else {
            name = user.name
        }
        return name
    }
}
