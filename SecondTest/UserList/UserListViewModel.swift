//
//  UserListViewModel.swift
//  SecondTest
//
//  Created by NgaVT on 24/8/25.
//

import Foundation
import Combine

final class UserListViewModel: ObservableObject {
    @Published var users: [User] = []
    
    /// dummmy 30 user
    func generateUsers() {
        var newUsers: [User] = []
        for i in 1...30 {
            let user = User(
                name: "User \(i)",
                age: Int.random(in: 10...60),
                gender: Bool.random() ? "Male" : "Female",
                introduce: String(repeating: "Introduce ", count: 20),
                isActive: Bool.random()
            )
            newUsers.append(user)
        }
        users = newUsers
    }
}
