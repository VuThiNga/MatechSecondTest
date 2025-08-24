//
//  UserCell.swift
//  SecondTest
//
//  Created by NgaVT on 24/8/25.
//

import UIKit
import Combine

class UserCell: UITableViewCell {

    @IBOutlet weak var borderView: UIView!
    @IBOutlet private weak var userNameLb: UILabel!
    @IBOutlet private weak var ageLb: UILabel!
    @IBOutlet private weak var genderLb: UILabel!
    @IBOutlet private weak var descriptionLb: UILabel!
    @IBOutlet private weak var changeStatusBtn: UIButton!
    
    // PassthroughSubject when tap changeStatus button
    let tappedTrigger = PassthroughSubject<Void, Never>()
    var cancellables = Set<AnyCancellable>()
    private var user: User?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        borderView.layer.borderWidth = 1
        borderView.layer.borderColor = UIColor.lightGray.cgColor
        borderView.layer.cornerRadius = 10
        borderView.layer.masksToBounds = true
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        // remove cancellables
        cancellables.removeAll()
    }
    
    @IBAction private func tappedChangeStatus(_ sender: UIButton) {
        tappedTrigger.send()
    }
    
    
    func setupCell(user: User) {
        self.user = user
        userNameLb.text = user.name
        ageLb.text = "Age: \(user.age)"
        genderLb.text = "Gender: \(user.gender)"
        descriptionLb.text = user.introduce
        updateStatus(user.isActive)
        self.user?.$isActive
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isActive in
                self?.updateStatus(isActive)
            }
            .store(in: &cancellables)
    }
    
    private func updateStatus(_ isActive: Bool) {
        changeStatusBtn.backgroundColor = isActive ? .systemBlue : .systemGray
    }
}
