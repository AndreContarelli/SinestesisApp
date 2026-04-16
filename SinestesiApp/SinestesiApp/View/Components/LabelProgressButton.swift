//
//  LabelProgressButton.swift
//  SinestesiApp
//
//  Created by Emanuela Caetano on 15/04/26.
//

import UIKit
import Foundation

class LabelProgressButton: UIView{
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        textPressButton()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func textPressButton(){
        
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Aperte o botão para gravar o som ambiente e começar a registrar suas experiencias."
        label.textAlignment = .left
        label.textColor = .yellowNeutro
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        //label.sizeToFit()
        //label.font = UIFont.systemFont(ofSize: 18)
        //label.textColor = .yellow
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineHeightMultiple = 1.07
        // Line height: 28 pt
        label.attributedText = NSMutableAttributedString(string: "Aperte o botão para gravar o som ambiente e começar a registrar suas experiencias.", attributes: [NSAttributedString.Key.kern: -0.26, NSAttributedString.Key.paragraphStyle: paragraphStyle])
        
        addSubview(label)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            label.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 40),
            label.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
//            labelPressButton.widthAnchor.constraint(equalToConstant: 120),
//            labelPressButton.heightAnchor.constraint(equalToConstant: 120)
        ])
      
    }
    
}
