//
//  CapsuleButton.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-17.
//

import UIKit


class RoundButton: UIButton {
        
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(backgroundColor: UIColor) {
        self.backgroundColor = backgroundColor
    }
    
    func configure(title: String) {
        self.setTitle(title, for: .normal)
    }
    
    func configure(image: UIImage) {
        self.setImage(image, for: .normal)
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        layer.cornerRadius = min(frame.width, frame.height) / 3.0
        titleLabel?.font = .systemFont(ofSize: frame.height * 0.5, weight: .bold)
    }
}
