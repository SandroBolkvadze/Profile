//
//  UsersView.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-17.
//

import UIKit


class UsersView: UIView {
    
    private var title: UILabel!
    
    private var users: UIStackView!
        
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        let usersView = UIStackView()
        usersView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(usersView)

        NSLayoutConstraint.activate([
            usersView.centerXAnchor.constraint(equalTo: centerXAnchor),
            usersView.centerYAnchor.constraint(equalTo: centerYAnchor),
            usersView.widthAnchor.constraint(equalTo: widthAnchor),
            usersView.heightAnchor.constraint(equalTo: heightAnchor),
        ])
        
        title = UILabel()
        usersView.addArrangedSubview(title)
        
        users = UIStackView()
        users.axis = .horizontal
        users.distribution = .fillEqually
        users.alignment = .center
        users.spacing = 20.0
        usersView.addArrangedSubview(users)
        
        usersView.axis = .vertical
        usersView.alignment = .leading
        usersView.distribution = .fill
    }
    
    func configure(title: String) {
        self.title.text = title
    }
    
    func configure(profiles: [PictureView]) {
        for profile in profiles {
            users.addArrangedSubview(profile)
        }
    }
}
