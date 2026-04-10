//
//  DetailedViewController.swift
//  POC_UIKIT_101
//
//  Created by André Contarelli Lima on 25/03/26.
//

import Foundation
import UIKit

class DetailedViewController: UIViewController {
    var experiences: ExperienceModel!
    
    let nameLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .systemBackground
        setup()
        setupData()
        setupConstraints()
    }
    
    func setup() {
        
        nameLabel.font = .systemFont(ofSize: 28, weight: .bold)
        nameLabel.textAlignment = .center
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(nameLabel)
    }
    
    func setupData() {
        nameLabel.text = experiences.name
        
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: view.bottomAnchor, constant: 20),
            nameLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
    }
    
}
