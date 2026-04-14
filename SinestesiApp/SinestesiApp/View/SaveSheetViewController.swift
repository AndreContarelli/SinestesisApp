//
//  SaveViewController.swift
//  SinestesiApp
//
//  Created by João Pedro Pioltini de Oliveira on 13/04/26.
//

import UIKit
import CoreLocation

class SaveSheetViewController: UIViewController{
    
    let audioButton = UIButton()
    
    let dataModel = DataModel.shared
    
    var locationManager: CLLocationManager? = CLLocationManager()
    
    var nameExp: String
    var frequencyHigh: Float
    var frequencyMedium: Float
    var frequencyLow: Float
    var pcm: Float
    var luminosity: Float
    var latitude: Double
    var longitude: Double
    
    init(nameExp: String, frequencyHigh: Float, frequencyMedium: Float, frequencyLow: Float, pcm: Float, luminosity: Float, latitude: Double, longitude: Double) {
        self.nameExp = nameExp
        self.frequencyHigh = frequencyHigh
        self.frequencyMedium = frequencyMedium
        self.frequencyLow = frequencyLow
        self.pcm = pcm
        self.luminosity = luminosity
        self.latitude = latitude
        self.longitude = longitude
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    let label: UILabel = {
        let label = UILabel()
        label.text = "Sheet"
        label.textAlignment = .center
        return label
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        setupButton()
        setupLabel()
        
    }
    
    func setupLabel() {
        view.addSubview(label)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    func setupButton() {
        view.addSubview(audioButton)
        let buttonAcao = UIAction { _ in
            guard let locationManager = self.locationManager,
                  let location = locationManager.location else { return }
            
            self.dataModel.createSynesthesia(
                    name: self.nameExp,
                    frequencyHigh: self.frequencyHigh,
                    frequencyMedium: self.frequencyMedium,
                    frequencyLow: self.frequencyLow,
                    pcm: self.pcm,
                    latitude: location.coordinate.latitude,
                    longitude: location.coordinate.longitude,
                    luminosity: self.luminosity
                )
//            self.dismiss(animated: true)
            self.navigationController?.popToRootViewController(animated: true)
            
        }
        audioButton.configuration = .filled()
        audioButton.configuration?.baseBackgroundColor = .red
        audioButton.configuration?.title = "Salvar coreData"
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
    
}


