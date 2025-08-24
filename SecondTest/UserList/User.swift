//
//  User.swift
//  SecondTest
//
//  Created by NgaVT on 24/8/25.
//

import Foundation
import Combine

class User: ObservableObject {
    let name: String
    let age: Int
    let gender: String
    let introduce: String
    
    @Published var isActive: Bool
    
    init(name: String, age: Int, gender: String, introduce: String, isActive: Bool) {
        self.name = name
        self.age = age
        self.gender = gender
        self.introduce = introduce
        self.isActive = isActive
    }
}
