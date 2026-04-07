//
//  SpeechAudioViewController.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 07/04/26.
//



import UIKit

class SpeechAudioViewController: UIViewController {
    
    let audioAnalyser = FrequencyViewModel()
    //let audioWaveformMonitor = AudioWaveformMonitor()
    private var monitor = AmplitudeViewModel.shared
    let audioButton = UIButton()
    var stackView = UIStackView()
    
    var amplitude: [Float] = []
    
    var timer: Timer?
    var runCount = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupButton()
        configureStackView()
    }
    
    @objc func buttonAction(button: UIButton) {
       // print("botao pressionado")
        if monitor.isMonitoring {
            monitor.stopMonitoring()
            audioAnalyser.stopAnalyzing()
            timer?.invalidate()
        } else {
            audioAnalyser.startAnalyzing()
            timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(fireTimer), userInfo: nil, repeats: true)
            Task { await monitor.startMonitoring() }
            
        }
        
    }

    @objc func fireTimer() {
        print("Timer fired!")
        runCount += 1

        if runCount == 10{
            print("Stop!")
            amplitude = monitor.allfftMagnitudes
            monitor.stopMonitoring()
            audioAnalyser.stopAnalyzing()
            print(amplitude)
            //print(audioAnalyser.allFrequency)
            print("bass \(media(variaveis: audioAnalyser.allFrequency[0]))")
            print("medium \(media(variaveis: audioAnalyser.allFrequency[1]))")
            print("tremble \(media(variaveis: audioAnalyser.allFrequency[2]))")
            print(media(variaveis: amplitude))
            timer?.invalidate()
        }
    }
    
    func setupButton() {
        view.addSubview(audioButton)
        
        audioButton.configuration = .filled()
        audioButton.configuration?.baseBackgroundColor = .red
        audioButton.configuration?.title = "Captar audio!"
        audioButton.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
        
        audioButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            audioButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            audioButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -200),
            audioButton.widthAnchor.constraint(equalToConstant: 200),
            audioButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func configureStackView() {
        view.addSubview(stackView)
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.spacing = 20
        
        addRectangleToStackView()
        setStackViewConstraints()
        
    }
    func media(variaveis: [Float]) -> Float{
        let somaVariavel = variaveis.reduce(0, { x, y in
            x + y
        })
        return somaVariavel/Float(variaveis.count)
    }
    
    func addRectangleToStackView() {
        let numberOfRectangle = 3
        
        for i in 1...numberOfRectangle {
            let rectangle = SurveyButton()
            rectangle.setTitle("\(i)", for: .normal)
            stackView.addArrangedSubview(rectangle)
        }
    }
    
    func setStackViewConstraints() {
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20).isActive = true
        stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 50).isActive = true
        stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -50).isActive = true
        stackView.bottomAnchor.constraint(equalTo: audioButton.topAnchor, constant: -30).isActive = true
    }
    
}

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

@available(iOS 17, *)
#Preview {
    UINavigationController(rootViewController: SpeechAudioViewController())
}
