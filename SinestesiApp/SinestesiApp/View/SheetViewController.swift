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
    
    let ball = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    let ball2 = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    let ball3 = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    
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
                
                if self.segundos > 3 {
                    print("self.segundos", self.segundos)
                    self.segundos -= 1
                }
                else if self.segundos > 0 && self.segundos <= 3 {
                    labelPressButton.isHidden = true
                    circleOnSceneView.isHidden = true
                    self.segundos -= 1
                    setUpBalls()
                    print("self.segundos", self.segundos)
                }
                
                else {
                    print("Entrou na navegação")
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
            
            if(self.segundos > 3){
                self.speechAVM.stop()
                timer?.invalidate()
                self.timer = nil
                self.segundos = 12
                self.buttonClick = false
                print("dedo levantado")
            }
        }
    }
    
    
    
    func navigateToSecondScreen() {
        let sinestesiaScene = SynesthesiaViewController(speechVM: speechAVM)
        navigationController?.pushViewController(sinestesiaScene, animated: true)
    }
    
    
    func setUpBalls() {
        self.view.addSubview(ball)
        self.view.addSubview(ball2)
        self.view.addSubview(ball3)
        ball.backgroundColor = .yellowHot
        ball2.backgroundColor = .redHot
        ball3.backgroundColor = .blueHot
        
        ball.translatesAutoresizingMaskIntoConstraints = false
        ball2.translatesAutoresizingMaskIntoConstraints = false
        ball3.translatesAutoresizingMaskIntoConstraints = false
        
        ball.layer.cornerRadius = 5
        ball2.layer.cornerRadius = 5
        ball3.layer.cornerRadius = 5
        
        NSLayoutConstraint.activate([
            ball2.heightAnchor.constraint(equalToConstant: 10),
            ball2.widthAnchor.constraint(equalToConstant: 10),
            ball2.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            ball2.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            ball.heightAnchor.constraint(equalToConstant: 10),
            ball.widthAnchor.constraint(equalToConstant: 10),
            ball.centerXAnchor.constraint(equalTo: ball2.centerXAnchor, constant: -25),
            ball.centerYAnchor.constraint(equalTo:  view.centerYAnchor),
           
            ball3.heightAnchor.constraint(equalToConstant: 10),
            ball3.widthAnchor.constraint(equalToConstant: 10),
            ball3.centerXAnchor.constraint(equalTo: ball2.centerXAnchor, constant: 25),
            ball3.centerYAnchor.constraint(equalTo:  view.centerYAnchor),
        ])
        startPulsingAnimation(viewToPulse: [ball, ball2, ball3], duration: 0.5)
    }
    
    func startPulsingAnimation(viewToPulse: [UIView], duration: Double) {
        let singlePulseDuration = duration * 2
        let totalDuration = singlePulseDuration * Double(viewToPulse.count)
        
        for (index, forma) in viewToPulse.enumerated() {
            forma.transform = .identity

            let relativeStartTime = (Double(index) * singlePulseDuration) / totalDuration
            let relativePulseDuration = duration / totalDuration
            
            UIView.animateKeyframes(withDuration: totalDuration, delay: 0, options: [.repeat, .calculationModeLinear], animations: {
                UIView.addKeyframe(withRelativeStartTime: relativeStartTime,
                                   relativeDuration: relativePulseDuration) {
                    forma.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
                }
                UIView.addKeyframe(withRelativeStartTime: relativeStartTime + relativePulseDuration,
                                   relativeDuration: relativePulseDuration) {
                    forma.transform = .identity
                }
                
            }, completion: nil)
        }
    }
    
}


