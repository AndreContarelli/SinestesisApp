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
    
    let textField: UITextField = {
        let text = UITextField()
        text.frame = CGRect(x: 0, y: 0, width: 335, height: 48)
        text.text
        return text
    }()
    
    var locationManager: CLLocationManager? = CLLocationManager()
    
    let closeButton = IconButtonView(
        symbolName: "xmark",
        backgroundColor: .lightGray
    )

    let confirmButton = IconButtonView(
        symbolName: "checkmark",
        backgroundColor: UIColor.systemTeal
    )
    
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
        label.text = "Dê um nome para sua\nexperiência"
        label.font = UIFont.systemFont(ofSize: 22, weight: .bold)
        label.textColor = .yellowNeutro
        label.textAlignment = .left
        label.numberOfLines = 2
        label.lineBreakMode = .byWordWrapping
        return label
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
        setupButtons()
        setupLabel()
        setupTextField()
        
        navigationItem.hidesBackButton = true
        navigationController?.navigationBar.isHidden = true
        
    }
//    
//    override func viewWillAppear(_ animated: Bool) {
//        navigationController?.navigationBar.isHidden = false
//    }
  
    func setupButtons(){
        closeButton.onTap = {
            let alerta = UIAlertController(title: "Deseja descartar essa experiência?", message: "", preferredStyle: .alert)
            let actionCancelar = UIAlertAction(title: "Sim", style: .default){ _ in
                self.navigationController?.popToRootViewController(animated: true)
            }
            // 2. Adicionar botões (Ações)
            alerta.addAction(actionCancelar)
            alerta.addAction(UIAlertAction(title: "Não", style: .destructive))
//            alerta.addAction(UIAlertAction(title: "teste", style: .default))

            self.present(alerta, animated: true, completion: nil)

            
        }

        confirmButton.onTap = {
            self.salvar()
        }
        
        view.addSubview(closeButton)
        view.addSubview(confirmButton)

        closeButton.translatesAutoresizingMaskIntoConstraints = false
        confirmButton.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            
            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            closeButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            closeButton.widthAnchor.constraint(equalToConstant: 50),
            closeButton.heightAnchor.constraint(equalToConstant: 50),
            
            confirmButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            confirmButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            confirmButton.widthAnchor.constraint(equalToConstant: 50),
            confirmButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func salvar() {
        guard let locationManager = self.locationManager,
              let location = locationManager.location else { return }
        
        guard let nome = textField.text, !nome.isEmpty else {
               print("Nome vazio")
               return
           }
        
        dataModel.createSynesthesia(
            name: nome,
            frequencyHigh: frequencyHigh,
            frequencyMedium: frequencyMedium,
            frequencyLow: frequencyLow,
            pcm: pcm,
            latitude: location.coordinate.latitude,
            longitude: location.coordinate.longitude,
            luminosity: luminosity
        )
        
        navigationController?.popToRootViewController(animated: true)
    }
    func setupTextField(){

        
        self.view.addSubview(textField)
        textField.placeholder = "Digite seu texto aqui"

        textField.borderStyle = .roundedRect
        textField.autocorrectionType = .no
        textField.keyboardType = .default
        textField.returnKeyType = .done
        textField.font = UIFont.systemFont(ofSize: 17)
        
        textField.layer.cornerRadius = 12
        textField.clipsToBounds = true
        
        textField.textColor = .blueNeutro
        textField.backgroundColor = .textBackground
        textField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            textField.leadingAnchor.constraint(equalTo: label.leadingAnchor),
            textField.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 40),
            textField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -20),
            textField.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func setupLabel() {
        view.addSubview(label)
        
        label.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: closeButton.topAnchor, constant: 80),
            label.leadingAnchor.constraint(equalTo: closeButton.leadingAnchor, constant: 10),
        ])
    }
    
    
}


    
