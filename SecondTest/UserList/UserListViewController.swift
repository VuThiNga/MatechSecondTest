//
//  UserListViewController.swift
//  SecondTest
//
//  Created by NgaVT on 24/8/25.
//

import UIKit
import Combine

final class UserListViewController: UIViewController, StoryboardInstantiable {
    
    // MARK: Outlets
    @IBOutlet private weak var userTbv: UITableView!
    
    // MARK: Properties
    private var viewModel: UserListViewModel!
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: Init
    static func create(viewModel: UserListViewModel) -> UserListViewController {
        let view = UserListViewController.instantiateViewController()
        view.viewModel = viewModel
        return view
    }

    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        bind(viewModel: viewModel)
        
        self.viewModel.generateUsers()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
    }
    

    // MARK: - Private
    
    private func setupViews() {
        userTbv.estimatedRowHeight = 150
        userTbv.rowHeight = UITableView.automaticDimension
        userTbv.register(UINib(nibName: "UserCell", bundle: nil), forCellReuseIdentifier: "UserCell")
        userTbv.delegate = self
        userTbv.dataSource = self
    }
    
    private func bind(viewModel: UserListViewModel) {
        viewModel.$users
            .receive(on: DispatchQueue.main)
            .sink { [weak self] value in
                // reload table view
                self?.userTbv.reloadData()
            }
            .store(in: &cancellables)
    }
}

//// MARK: UITableViewDataSource
extension UserListViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "UserCell", for: indexPath) as? UserCell else {
            return UITableViewCell()
        }
        let user = viewModel.users[indexPath.row]
        cell.setupCell(user: user)
        cell.tappedTrigger
            .sink { [weak self] in
                self?.viewModel.users[indexPath.row].isActive.toggle()
            }
            .store(in: &cell.cancellables)
        return cell
    }
}
