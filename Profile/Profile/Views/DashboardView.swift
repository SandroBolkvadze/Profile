//
//  DashboardView.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-17.
//

import UIKit


class DashboardView: UIView {
    
    private var dashboard: UIStackView!
    
    private var likes, following, followers: Description!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        backgroundColor = .systemGray6
        addDashboard()
    }
    
    private func addDashboard() {
        dashboard = UIStackView()
        dashboard.translatesAutoresizingMaskIntoConstraints = false
        addSubview(dashboard)
        
        NSLayoutConstraint.activate([
            dashboard.centerXAnchor.constraint(equalTo: centerXAnchor),
            dashboard.centerYAnchor.constraint(equalTo: centerYAnchor),
            dashboard.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.65),
            dashboard.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.9),
        ])
        
        likes = Description()
        likes.translatesAutoresizingMaskIntoConstraints = false
        likes.configure(secondaryText: "Likes")
        dashboard.addArrangedSubview(likes)
        
        let firstLine = UIView()
        firstLine.translatesAutoresizingMaskIntoConstraints = false
        firstLine.backgroundColor = .systemGray3
        dashboard.addArrangedSubview(firstLine)
        
        following = Description()
        following.translatesAutoresizingMaskIntoConstraints = false
        following.configure(secondaryText: "Following")
        dashboard.addArrangedSubview(following)
        
        let secondLine = UIView()
        secondLine.translatesAutoresizingMaskIntoConstraints = false
        secondLine.backgroundColor = .systemGray3
        dashboard.addArrangedSubview(secondLine)
        
        followers = Description()
        followers.translatesAutoresizingMaskIntoConstraints = false
        followers.configure(secondaryText: "Followers")
        dashboard.addArrangedSubview(followers)
        
        NSLayoutConstraint.activate([
            likes.widthAnchor.constraint(equalTo: dashboard.widthAnchor),
            following.widthAnchor.constraint(equalTo: dashboard.widthAnchor),
            followers.widthAnchor.constraint(equalTo: dashboard.widthAnchor),
        ])
        
        NSLayoutConstraint.activate([
            firstLine.widthAnchor.constraint(equalTo: dashboard.widthAnchor),
            firstLine.heightAnchor.constraint(equalToConstant: 1.0),
            secondLine.widthAnchor.constraint(equalTo: dashboard.widthAnchor),
            secondLine.heightAnchor.constraint(equalToConstant: 1.0),
        ])
        
        dashboard.axis = .vertical
        dashboard.distribution = .equalCentering
        dashboard.alignment = .center        
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = min(frame.width, frame.height) * 0.2
    }
    
    func configure(likes: String) {
        self.likes.configure(primaryText: likes)
    }
    
    func configure(following: String) {
        self.following.configure(primaryText: following)
    }
    
    func configure(followers: String) {
        self.followers.configure(primaryText: followers)
    }
    
    func configure(backgroundColor: UIColor) {
        self.backgroundColor = backgroundColor
    }
}
