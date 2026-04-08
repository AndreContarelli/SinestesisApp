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
    
    let speechVM: SpeechAudioViewModel
    
    init(speechVM: SpeechAudioViewModel) {
        self.speechVM = speechVM
        super.init(nibName: nil, bundle: nil)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let skView = SKView(frame: self.view.bounds)
        self.view.addSubview(skView)
        let scene = SynesthesiaScene(size: skView.bounds.size, audioList: speechVM.audioList)
        print("audioList na SynesthesiaViewController", speechVM.audioList)
        scene.scaleMode = .resizeFill
        skView.presentScene(scene)
    
    }
}

//#Preview{
//    var view = SynesthesiaViewController()
//    view
//}

