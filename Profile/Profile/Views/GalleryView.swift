
//  GalleryView.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-18.
//

import UIKit


class GalleryView: UIView {
    
    private var title: UILabel!
    
    private var gallery: UIStackView!
    
    private var pictures, upperPictures, lowerPictures: UIStackView!
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func commonInit() {
        addGalleryView()
        addTitle()
        addPictures()
    }
    
    private func addGalleryView() {
        gallery = UIStackView()
        gallery.translatesAutoresizingMaskIntoConstraints = false
        addSubview(gallery)
        
        NSLayoutConstraint.activate([
            gallery.centerXAnchor.constraint(equalTo: centerXAnchor),
            gallery.centerYAnchor.constraint(equalTo: centerYAnchor),
            gallery.widthAnchor.constraint(equalTo: widthAnchor),
            gallery.heightAnchor.constraint(equalTo: heightAnchor),
        ])
        
        gallery.distribution = .fill
        gallery.axis = .vertical
        gallery.spacing = 8.0
    }
    
    private func addTitle() {
        title = UILabel()
        title.heightAnchor.constraint(greaterThanOrEqualToConstant: 24.0).isActive = true
        gallery.addArrangedSubview(title)
    }
    
    private func addPictures() {
        pictures = UIStackView()
        pictures.axis = .vertical
        pictures.distribution = .fillEqually
        pictures.clipsToBounds = true
        pictures.spacing = 8.0
        
        pictures.layer.cornerRadius = 12.0
                
        gallery.addArrangedSubview(pictures)
        
        upperPictures = UIStackView()
        pictures.addArrangedSubview(upperPictures)
        upperPictures.spacing = 8.0
        upperPictures.distribution = .fillEqually
        
        lowerPictures = UIStackView()
        pictures.addArrangedSubview(lowerPictures)
        lowerPictures.spacing = 8.0
        lowerPictures.distribution = .fillEqually
    }
    
    func configure(images: [UIImage]) {
        for (i, image) in images.enumerated() {
            let pictureView = PictureView()
            pictureView.configure(image: image)
            pictureView.configure(isRound: false)

            if (i < images.count / 2) {
                upperPictures.addArrangedSubview(pictureView)
            } else {
                lowerPictures.addArrangedSubview(pictureView)
            }
        }
    }
    
    func configure(title: String) {
        self.title.text = title
    }
    
}
