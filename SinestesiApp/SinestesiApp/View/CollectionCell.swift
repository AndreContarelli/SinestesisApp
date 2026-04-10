//
//  CollectionCell.swift
//  POC_UIKIT_101
//
//  Created by André Contarelli Lima on 25/03/26.
//

import Foundation
import UIKit

class CollectionCell: UICollectionViewCell {

    let nameLabel = UILabel()
    
    let backgroundList: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .cyan
        view.layer.borderColor = UIColor.black.cgColor
        view.layer.borderWidth = 6.0
        view.layer.zPosition = -1
        
        return view
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
        setupConstraints()
        rectangleBackgroundList()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
    
    func setup() {
        nameLabel.font = UIFont.systemFont(ofSize: 16, weight: .bold)
        nameLabel.textAlignment = .left
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        
        contentView.addSubview(nameLabel)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            
            nameLabel.topAnchor.constraint(equalTo: contentView.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 28),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor)
            
        ])
    }
    
    func rectangleBackgroundList(){
        contentView.addSubview(backgroundList)
        NSLayoutConstraint.activate([
            backgroundList.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor, constant: 30),
            backgroundList.trailingAnchor.constraint(equalTo: nameLabel.trailingAnchor, constant: -30),
            backgroundList.topAnchor.constraint(equalTo: nameLabel.topAnchor, constant: 100),
            backgroundList.bottomAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: -100)
            
        ])
        
    }
}


