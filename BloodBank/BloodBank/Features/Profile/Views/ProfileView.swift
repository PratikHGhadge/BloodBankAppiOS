//
//  ProfileView.swift
//  BloodBank
//
//  Created by Pratik Haridas Ghadge on 07/09/25.
//

import SwiftUI

struct ProfileView: View {
    @StateObject private var vm: ProfileViewModel
    @EnvironmentObject var router: Router
    
    init(authViewModel: AuthViewModel) {
        _vm = StateObject(wrappedValue: ProfileViewModel(authViewModel: authViewModel))
    }
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Profile picture
            ZStack {
                Circle()
                    .fill(Color.red.opacity(0.2))
                    .frame(width: 120, height: 120)
                
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundColor(.red)
            }
            .padding(.top, 40)
            
            // Name + Role
            if let user = vm.user {
                Text(vm.getUserName())
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(user.role.capitalized)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                
                Divider()
                
                VStack(alignment: .leading, spacing: 12) {
                    InfoRow(label: "Email", value: user.email)
                    InfoRow(label: "Phone", value: user.phone)
                    if !user.organisationName.isEmpty {
                        InfoRow(label: "Organisation", value: user.organisationName)
                    }
                    if !user.hospitalName.isEmpty {
                        InfoRow(label: "Hospital", value: user.hospitalName)
                    }
                    InfoRow(label: "Address", value: user.address)
                }
                .padding()
            }
            
            Spacer()
            
            // Logout button
            Button(action: {
                vm.logout(router: router)
            }) {
                Text("Log Out")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label + ":")
                .fontWeight(.semibold)
            Spacer()
            Text(value)
                .foregroundColor(.gray)
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView(authViewModel: AuthViewModel())
    }
}
