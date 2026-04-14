//
//  Untitled.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 08/04/26.
//
import UIKit
class SurveyButton: UIButton {
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupButton()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupButton()
    }
    
    func setupButton() {
        setTitleColor(.white, for: .normal)
        backgroundColor = .cyan
        layer.cornerRadius = 10
    }
}
