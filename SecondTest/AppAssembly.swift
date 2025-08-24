//
//  AppAssembly.swift
//  SecondTest
//
//  Created by NgaVT on 24/8/25.
//

import Foundation

class AppAssembly {
    static func makeUserList() -> UserListViewController {
        let vm = UserListViewModel()
        return UserListViewController.create(viewModel: vm)
    }
}
