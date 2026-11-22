//
//  ProfileVIew.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-08.
//

import UIKit

class ProfileView: UIView {
    
    private var profilePicture: PictureView!
    
    private var profileInfo: UIStackView!
    
    private var profileDescription: Description!
    
    private var profileContact: UIStackView!
        
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        addProfilePicture()
        addProfileInfo()
        addDescription()
        addContact()
    }
    
    private func addProfilePicture() {
        profilePicture = PictureView()
        
        addSubview(profilePicture)
        
        profilePicture.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            profilePicture.centerXAnchor.constraint(equalTo: centerXAnchor),
            profilePicture.centerYAnchor.constraint(equalTo: topAnchor),
            profilePicture.widthAnchor.constraint(equalTo: profilePicture.heightAnchor),
            profilePicture.widthAnchor.constraint(lessThanOrEqualTo: widthAnchor, multiplier: 0.25),
            profilePicture.widthAnchor.constraint(lessThanOrEqualTo: heightAnchor, multiplier: 0.64),
        ])

        var profilePictureConstraint: NSLayoutConstraint
        
        profilePictureConstraint = profilePicture.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.25)
        profilePictureConstraint.priority = .defaultLow
        profilePictureConstraint.isActive = true

        profilePictureConstraint = profilePicture.widthAnchor.constraint(equalTo: heightAnchor, multiplier: 0.64)
        profilePictureConstraint.priority = .defaultLow
        profilePictureConstraint.isActive = true
        
        profilePicture.configure(borderColor: UIColor.white.cgColor)
    }
    
    private func addProfileInfo() {
        profileInfo = UIStackView()
        
        profileInfo.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(profileInfo)
        
        NSLayoutConstraint.activate([
            profileInfo.topAnchor.constraint(equalTo: profilePicture.bottomAnchor, constant: 0.0),
            profileInfo.centerXAnchor.constraint(equalTo: centerXAnchor),
            profileInfo.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.90),
            profileInfo.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.62),
        ])
        
        profileInfo.axis = .vertical
        profileInfo.distribution = .fill
    }
    
    private func addDescription() {
        profileDescription = Description()
        
        profileDescription.translatesAutoresizingMaskIntoConstraints = false
        
        profileInfo.addArrangedSubview(profileDescription)
        
        NSLayoutConstraint.activate([
            profileDescription.heightAnchor.constraint(equalTo: heightAnchor, multiplier: 0.25)
        ])
    }
    
    private func addContact() {
        profileInfo.addArrangedSubview(UIView())

        profileContact = UIStackView()
        profileInfo.addArrangedSubview(profileContact)
        
        let followButton = RoundButton()
        followButton.translatesAutoresizingMaskIntoConstraints = false
        profileContact.addArrangedSubview(followButton)
        followButton.heightAnchor.constraint(equalTo: profileInfo.heightAnchor, multiplier: 0.36).isActive = true
        followButton.configure(backgroundColor: .systemBlue)
        followButton.configure(title: "Follow")
        
        let messageButton = RoundButton()
        messageButton.translatesAutoresizingMaskIntoConstraints = false
        profileContact.addArrangedSubview(messageButton)
        messageButton.widthAnchor.constraint(equalTo: messageButton.heightAnchor).isActive = true
        messageButton.configure(backgroundColor: .systemGray6)
        messageButton.configure(image: UIImage(systemName: "paperplane")!)
        messageButton.setContentHuggingPriority(.defaultHigh, for: .horizontal)

        profileContact.axis = .horizontal
        profileContact.alignment = .fill
        profileContact.spacing = 8.0
    }

    func configure(image: UIImage) {
        profilePicture.configure(image: image)
    }
    
    func configure(username: String) {
        profileDescription.configure(primaryText: username)
    }
    
    func configure(bio: String) {
        profileDescription.configure(secondaryText: bio)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        layer.cornerRadius = min(frame.width, frame.height) * 0.12
        
        profilePicture.configure(borderWidth: profilePicture.frame.height * 0.04)
    }

    
}
