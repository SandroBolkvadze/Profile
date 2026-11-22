//
//  Description.swift
//  Profile
//
//  Created by Sandro Bolkvadze on 2026-11-17.
//

import UIKit

class Description: UIView {
    
    private var descriptions: UIStackView!
    
    private var primaryLabel: UILabel!
    
    private var secondaryLabel: UILabel!
            
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func commonInit() {
        descriptions = UIStackView()
        
        descriptions.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(descriptions)
        
        NSLayoutConstraint.activate([
            descriptions.widthAnchor.constraint(equalTo: widthAnchor),
            descriptions.heightAnchor.constraint(equalTo: heightAnchor),
            descriptions.topAnchor.constraint(equalTo: topAnchor),
            descriptions.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
        
        primaryLabel = UILabel()
        primaryLabel.textColor = .black
        descriptions.addArrangedSubview(primaryLabel)

        
        secondaryLabel = UILabel()
        secondaryLabel.textColor = .secondaryLabel
        descriptions.addArrangedSubview(secondaryLabel)

        descriptions.axis = .vertical
        descriptions.alignment = .center
        descriptions.distribution = .fill
        
        descriptions.spacing = 8.0
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        
        primaryLabel.font = .systemFont(
            ofSize: frame.height * 0.44,
            weight: .bold
        )
        
        secondaryLabel.font = .systemFont(
            ofSize: frame.height * 0.26,
            weight: .light
        )
    }
    
    func configure(primaryText: String) {
        primaryLabel.text = primaryText
    }
    
    func configure(secondaryText: String) {
        secondaryLabel.text = secondaryText
    }
}
