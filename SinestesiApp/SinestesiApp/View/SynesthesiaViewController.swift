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
    
    var speechVM: SpeechAudioViewModel?
    var experience: ExperienceModel?
    
    let dataModel = DataModel.shared
    var array: [Synesthesia] = []
    
    
    var isCoreData: Bool = false
    init(speechVM: SpeechAudioViewModel) {
        self.speechVM = speechVM
        super.init(nibName: nil, bundle: nil)
        
    }
    
    init(experience: ExperienceModel) {
        self.experience = experience
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.dataModel.getSynesthesia()
        array = dataModel.allSynesthesia
        
        let exp: ExperienceModel
        
        if let experience = self.experience{
            exp = experience
            isCoreData = true
            navigationController?.navigationBar.isHidden = false
        } else if let speechVM = self.speechVM {
            exp = ExperienceModel(
                frequencyHigh: speechVM.audioList[2],
                frequencyMedium: speechVM.audioList[1],
                frequencyLow: speechVM.audioList[0],
                pcm: speechVM.audioList[3],
                luminosity: speechVM.audioList[4],
                latitude: 0,
                longitude: 0,
                name: "Experiencia Atual"
            )
            
            navigationController?.navigationBar.isHidden = true
            
        } else {
            return
        }
        
        let skView = SKView(frame: self.view.bounds)
        self.view.addSubview(skView)
        let scene = SynesthesiaScene(size: skView.bounds.size, experience: exp, isCoreData: isCoreData)
        scene.scaleMode = .aspectFill
        skView.presentScene(scene)
        

    }
}


//#Preview{
//    var view = SynesthesiaViewController()
//    view
//}

