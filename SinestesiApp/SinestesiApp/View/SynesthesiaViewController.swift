//
//  SynesthesiaViewController.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 30/03/26.
//
import Foundation
import UIKit
import SpriteKit

class SynesthesiaViewController: UIViewController{

    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        let skView = SKView(frame: self.view.bounds)
        self.view.addSubview(skView)
        let scene = SynesthesiaScene(size: skView.bounds.size)
        scene.scaleMode = .resizeFill
        skView.presentScene(scene)
    
        
        
    }
    
}

#Preview{
    var view = SynesthesiaViewController()
    view
}

