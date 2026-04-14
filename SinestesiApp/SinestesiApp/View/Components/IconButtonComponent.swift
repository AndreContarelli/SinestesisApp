//
//  IconButtonComponent.swift
//  SinestesiApp
//
//  Created by João Pedro Pioltini de Oliveira on 14/04/26.
//
import UIKit

class IconButtonView: UIView {

    private let button = UIButton()
    
    var onTap: (() -> Void)?

    init(symbolName: String, backgroundColor: UIColor) {
        super.init(frame: .zero)
        setup(symbolName: symbolName, backgroundColor: backgroundColor)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup(symbolName: String, backgroundColor: UIColor) {
        

        self.backgroundColor = backgroundColor
        self.layer.cornerRadius = 25
        self.clipsToBounds = true
        
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .bold)
        let image = UIImage(systemName: symbolName, withConfiguration: config)
        
        button.setImage(image, for: .normal)
        button.tintColor = .black
        
        button.translatesAutoresizingMaskIntoConstraints = false
        addSubview(button)
        
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: centerXAnchor),
            button.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
        
        button.addTarget(self, action: #selector(didTap), for: .touchUpInside)
    }

    @objc private func didTap() {
        onTap?()
    }
}
