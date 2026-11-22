//
//  PictureView.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-08.
//


import UIKit

class PictureView: UIView {
    
    private var imageView: UIImageView!
    
    private var isRound: Bool = true
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        addImageView()
        clipsToBounds = true
    }
    
    private func addImageView() {
        imageView = UIImageView()
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(imageView)

        NSLayoutConstraint.activate([
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.bottomAnchor.constraint(equalTo: bottomAnchor),
        ])
        
        imageView.contentMode = .scaleAspectFill
    }

    func configure(image: UIImage) {
        imageView.image = image
    }
    
    func configure(borderWidth: CGFloat) {
        layer.borderWidth = borderWidth
    }
    
    func configure(borderColor: CGColor) {
        layer.borderColor = borderColor
    }
    
    func configure(isRound: Bool) {
        self.isRound = isRound
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        if (isRound) {
            layer.cornerRadius = min(frame.width, frame.height) / 2.0
        }
    }
    
}

