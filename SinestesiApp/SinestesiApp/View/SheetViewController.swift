//
//  ViewController.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 30/03/26.
//

import UIKit

class SheetViewController: UIViewController {
    let labelPressButton = LabelProgressButton()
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
    
    
    
    var circleOnSceneView = ProgressButton(){
        
        didSet {
            circleOnSceneView.frame = CGRect(x: view.bounds.midX, y: view.bounds.minY, width: 1000.0, height: 1000.0)
            circleOnSceneView.setProgressColor = UIColor(displayP3Red: 50.0/255.0, green: 168.0/255.0, blue: 82.0/255.0, alpha: 1.0)
            circleOnSceneView.setTrackColor = UIColor(displayP3Red: 205.0/255.0, green: 247.0/255.0, blue: 212.0/255.0, alpha: 1.0)
            //circleOnSceneView.setProgressWithAnimation(duration: 10.0)
        }
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupButton()
        iniciarTimer()
        textLabel()
        
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        speechAVM.audioList = [0,0,0,0,0]
    }
    
    
    func iniciarTimer() {
        timer?.invalidate()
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
    func textLabel(){
        
        view.addSubview(labelPressButton)
        
        labelPressButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            labelPressButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            labelPressButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            labelPressButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            labelPressButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
//            labelPressButton.widthAnchor.constraint(equalToConstant: 120),
//            labelPressButton.heightAnchor.constraint(equalToConstant: 120)
        ])
        
        
    }
    
    //
    func buttonManu(){
        
        view.addSubview(circleOnSceneView)
        
        //        circleOnSceneView.frame = CGRect(x: view.bounds.midX - 20.0, y: 700, width: 100.0, height: 100.0)
        let buttonAcao = UIAction { _ in
            self.speechAVM.buttonAction()
            self.buttonClick = true
            self.iniciarTimer()
        }
        
        audioButton.addTarget(self, action: #selector(speechAVM.buttonAction), for: .touchUpInside)
        audioButton.addAction(buttonAcao, for: .touchUpInside)

        
    }
    
    func setupButton(){
        view.addSubview(circleOnSceneView)
        
        circleOnSceneView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            circleOnSceneView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            circleOnSceneView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            circleOnSceneView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -50),
            circleOnSceneView.widthAnchor.constraint(equalToConstant: 120),
            circleOnSceneView.heightAnchor.constraint(equalToConstant: 120)
        ])
        
        circleOnSceneView.onTap = { [weak self] in
            guard let self = self else { return }
            
            self.speechAVM.buttonAction()
            self.buttonClick = true
            self.iniciarTimer()
        }
        
        circleOnSceneView.onTap2 = { [weak self] in
            guard let self = self else { return }
            
            self.speechAVM.stop()
            timer?.invalidate()
            self.timer = nil
            self.segundos = 12
            self.buttonClick = false
            print("dedo levantado")
        }
    }
    
    
    
    func navigateToSecondScreen() {
        let sinestesiaScene = SynesthesiaViewController(speechVM: speechAVM)
        navigationController?.pushViewController(sinestesiaScene, animated: true)
    }
    
    
}


