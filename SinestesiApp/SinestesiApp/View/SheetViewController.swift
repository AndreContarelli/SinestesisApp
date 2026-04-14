//
//  ViewController.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 30/03/26.
//

import UIKit

class SheetViewController: UIViewController {
    
    let speechAVM: SpeechAudioViewModel = SpeechAudioViewModel()
    let audioButton = UIButton()
    var synesthesiaScene: Bool = false
    var timer: Timer?
    var segundos = 12
    var buttonClick: Bool = false
    var audioList: [Float] = [0,0,0,0,0] {
        didSet{
            if speechAVM.audioList != [0,0,0,0,0] {
                navigateToSecondScreen()
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupButton()
        iniciarTimer()
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        speechAVM.audioList = [0,0,0,0,0]
    }


    func iniciarTimer() {
        if buttonClick{
            timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) {
                [weak self] (timer) in
                guard let self = self else { return }
                
                if self.segundos > 0 {
                    self.segundos -= 1
                } else {
                    audioList = speechAVM.audioList
                    timer.invalidate()
                    segundos = 12
                }
            }
        }
        buttonClick = false
        
    }
    func setupButton() {
        view.addSubview(audioButton)
        let buttonAcao = UIAction { _ in
            self.speechAVM.buttonAction()
            self.buttonClick = true
            self.iniciarTimer()
        }
        audioButton.configuration = .filled()
        audioButton.configuration?.baseBackgroundColor = .red
        audioButton.configuration?.title = "Captar audio!"
//        audioButton.addTarget(self, action: #selector(speechAVM.buttonAction), for: .touchUpInside)
        audioButton.addAction(buttonAcao, for: .touchUpInside)
        
        
        audioButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            audioButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            audioButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -200),
            audioButton.widthAnchor.constraint(equalToConstant: 200),
            audioButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func navigateToSecondScreen() {
        let sinestesiaScene = SynesthesiaViewController(speechVM: speechAVM)
            navigationController?.pushViewController(sinestesiaScene, animated: true)
        }
    
    
}

//
//#Preview{
//    var view = SheetViewController()
//    view
//}
