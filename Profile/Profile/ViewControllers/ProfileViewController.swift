//
//  ProfileViewController.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-08.
//

import UIKit

class ProfileViewController: UIViewController {
    
    private var profileView: ProfileView!
    
    private var dashboardView: DashboardView!
    
    private var friendsView: UsersView!
    
    private var galleryView: GalleryView!

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGray6
        addBackground()
        addProfileView()
        addProfileDashboard()
        addFriends()
        addGallery()
    }
    
    private func addBackground() {
        let background = UIImageView(
            image: UIImage(named: "background")!
        )
        
        background.translatesAutoresizingMaskIntoConstraints = false
    
        view.addSubview(background)
        
        NSLayoutConstraint.activate([
            background.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            background.widthAnchor.constraint(equalTo: view.widthAnchor),
            background.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.3),
            background.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor)
        ])
    }
    
    private func addProfileView() {
        profileView = ProfileView()
        profileView.translatesAutoresizingMaskIntoConstraints = false
        profileView.backgroundColor = .white
        view.addSubview(profileView)

        NSLayoutConstraint.activate([
            profileView.widthAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.widthAnchor,
                multiplier: 0.92
            ),
            profileView.centerXAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.centerXAnchor
            ),
            profileView.topAnchor.constraint(
                equalToSystemSpacingBelow: view.safeAreaLayoutGuide.topAnchor,
                multiplier: 12.0
            ),
            profileView.heightAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.heightAnchor,
                multiplier: 0.24
            ),
        ])

        profileView.configure(image: UIImage(named: "man")!)
        profileView.configure(username: "Sandro")
        profileView.configure(bio: "Hi, i am Sandro. I love IOS.")
    }
    
    private func addProfileDashboard() {
        dashboardView = DashboardView()
        dashboardView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(dashboardView)
        
        NSLayoutConstraint.activate([
            dashboardView.leadingAnchor.constraint(equalTo: profileView.leadingAnchor),
            dashboardView.topAnchor.constraint(equalTo: profileView.bottomAnchor, constant: 24.0),
            dashboardView.widthAnchor.constraint(equalTo: profileView.widthAnchor, multiplier: 0.28),
            dashboardView.heightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.heightAnchor, multiplier: 0.50),
        ])
        
        dashboardView.configure(likes: "10k")
        dashboardView.configure(following: "528")
        dashboardView.configure(followers: "1.2k")
        
        dashboardView.configure(backgroundColor: .systemGray5)
    }
    
    private func addFriends() {
        friendsView = UsersView()
        friendsView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(friendsView)
        
        NSLayoutConstraint.activate([
            friendsView.leadingAnchor.constraint(equalTo: dashboardView.trailingAnchor, constant: 24.0),
            friendsView.topAnchor.constraint(equalTo: dashboardView.topAnchor),
            friendsView.trailingAnchor.constraint(equalTo: profileView.trailingAnchor),
            friendsView.heightAnchor.constraint(equalTo: dashboardView.heightAnchor, multiplier: 0.3),
        ])
        
        friendsView.configure(title: "Friends")
        
        let i = PictureView()
        i.translatesAutoresizingMaskIntoConstraints = false
        i.widthAnchor.constraint(equalTo: i.heightAnchor).isActive = true
        i.configure(image: UIImage(named: "I")!)
       
        let o = PictureView()
        o.translatesAutoresizingMaskIntoConstraints = false
        o.widthAnchor.constraint(equalTo: o.heightAnchor).isActive = true
        o.configure(image: UIImage(named: "O")!)
       
        let s = PictureView()
        s.translatesAutoresizingMaskIntoConstraints = false
        s.widthAnchor.constraint(equalTo: s.heightAnchor).isActive = true
        s.configure(image: UIImage(named: "S")!)
        
        let heart = PictureView()
        heart.translatesAutoresizingMaskIntoConstraints = false
        heart.widthAnchor.constraint(equalTo: heart.heightAnchor).isActive = true
        heart.configure(image: UIImage(named: "heart")!)
        
        friendsView.configure(profiles: [i, o, s, heart])
    }
    
    private func addGallery() {
        galleryView = GalleryView()
        galleryView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(galleryView)
        
        NSLayoutConstraint.activate([
            galleryView.leadingAnchor.constraint(equalTo: friendsView.leadingAnchor),
            galleryView.bottomAnchor.constraint(equalTo: dashboardView.bottomAnchor),
            galleryView.topAnchor.constraint(equalTo: friendsView.bottomAnchor),
            galleryView.trailingAnchor.constraint(equalTo: friendsView.trailingAnchor),
        ])
        
        galleryView.configure(title: "Gallery")
        galleryView.configure(images: [
            UIImage(named: "hope")!,
            UIImage(named: "fog")!,
            UIImage(named: "field")!,
            UIImage(named: "water")!]
        )        
    }
}

