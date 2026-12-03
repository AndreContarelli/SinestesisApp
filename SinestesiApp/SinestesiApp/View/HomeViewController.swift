//
//  HomeViewController.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 08/04/26.
//

import MapKit
import UIKit
import AVFoundation

class HomeViewController: UIViewController{
    let audioButtonNewSynesthesi = UIButton()
    let audioButtonSearchSynesthesi = UIButton()
    var locationManager: CLLocationManager?
    let dataModel = DataModel.shared
    var location: CLLocation = CLLocation(latitude: 0, longitude: 0)
    let tableView = UITableView()
    var array: [Synesthesia] = []
    var filteredArray: [Synesthesia] = []
    
    lazy var mapView: MKMapView = {
        let map = MKMapView()
        map.showsUserLocation = true
        map.overrideUserInterfaceStyle = .dark
        return map
    }()
    
    lazy var searchTextField: UITextField = {
        let searchTextField = UITextField()
        searchTextField.layer.cornerRadius = 20
        searchTextField.delegate = self
        searchTextField.clipsToBounds = true
        searchTextField.textColor = .black
        searchTextField.backgroundColor = UIColor.blueNeutro
        
        searchTextField.attributedPlaceholder = NSAttributedString(
            string: "Search",
            attributes: [
                .foregroundColor: UIColor.black,
                .font: UIFont.systemFont(ofSize: 20, weight: .regular),
            ]
        )
        
        let icon = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        icon.tintColor = .black
        icon.contentMode = .scaleAspectFit

        let leftView = UIView(frame: CGRect(x: 0, y: 0, width: 45, height: 20))

        icon.frame = CGRect(x: 10, y: 0, width: 35, height: 20)
        leftView.addSubview(icon)

        searchTextField.leftView = leftView
        searchTextField.leftViewMode = .always
        
        return searchTextField
    }()
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        requestPermissions()
        mapView.delegate = self
        searchTextField.delegate = self
        tableView.delegate = self
        tableView.dataSource = self
        setMapConstants()
        locationManager = CLLocationManager()
        locationManager?.delegate = self
        locationManager?.requestWhenInUseAuthorization()
        locationManager?.requestLocation()
        
        setupButtonNewSynesthesi()
        setupTableView()
        
        
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
        searchTextField.addTarget(self, action: #selector(textDidChange), for: .editingChanged)
        
    }

    
    override func viewDidAppear(_ animated: Bool) {
        self.dataModel.getSynesthesia()
        array = dataModel.allSynesthesia
        
        mapView.removeAnnotations(mapView.annotations)
        fetchCoreData()
    }
    
    @objc func textDidChange() {
        let text = searchTextField.text?.lowercased() ?? ""
        
        if text.isEmpty {
            tableView.isHidden = true
            return
        }
        
        filteredArray = array.filter {
            $0.name?.lowercased().contains(text) ?? false
        }
        
        tableView.reloadData()
        tableView.isHidden = filteredArray.isEmpty
    }
    
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func setupTableView(){
        tableView.backgroundColor = .blueNeutro
        tableView.layer.cornerRadius = 20
        
        view.addSubview(tableView)

        tableView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 10),
            tableView.leadingAnchor.constraint(equalTo: searchTextField.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: searchTextField.trailingAnchor),
            tableView.heightAnchor.constraint(equalToConstant: 200)
        ])
        
    
        tableView.isHidden = true
        view.bringSubviewToFront(tableView)
        view.bringSubviewToFront(searchTextField)
    }
    
    
    func fetchCoreData(){
        for exp in array{
            addPins(exp: exp)
            
            print("addPin", exp.longitude, exp.latitude)
        }
    }
    @objc func buttonActionNewSynesthesi(button: UIButton) {
        
        let sinestesiaScene = SheetViewController()
        navigationController?.pushViewController(sinestesiaScene, animated: true)
        
    }
    @objc func buttonActionSearchSynesthesi(button: UIButton) {
        
        
    }
    
    func setMapConstants(){
        view.addSubview(searchTextField)
        view.addSubview(mapView)
        
        view.bringSubviewToFront(searchTextField)
        searchTextField.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
        searchTextField.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 60),
        searchTextField.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 40),
        searchTextField.trailingAnchor.constraint(equalTo: self.view.trailingAnchor, constant: -40),
//        searchTextField.widthAnchor.constraint(equalToConstant: view.bounds.size.width/1.4),
        searchTextField.heightAnchor.constraint(equalToConstant: view.bounds.size.height/16),
        searchTextField.topAnchor.constraint(equalTo: view.topAnchor, constant: 60),
        ])
        searchTextField.returnKeyType = .go
        
        mapView.translatesAutoresizingMaskIntoConstraints = false
        mapView.topAnchor.constraint(equalTo: self.view.topAnchor).isActive = true
        mapView.bottomAnchor.constraint(equalTo: self.view.bottomAnchor).isActive = true
        mapView.leadingAnchor.constraint(equalTo: self.view.leadingAnchor).isActive = true
        mapView.trailingAnchor.constraint(equalTo: self.view.trailingAnchor).isActive = true
        
    }
    private func checkLocationAuthorization()  {
        guard let locationManager = locationManager,
              let location = locationManager.location else { return }
        
        switch locationManager.authorizationStatus{
        case .authorizedWhenInUse, .authorizedAlways:
            let region = MKCoordinateRegion(center: location.coordinate, latitudinalMeters: 1000, longitudinalMeters: 1000)
            mapView.setRegion(region, animated: true)
            
        case .denied:
            print("Localização negada")
        case .notDetermined, .restricted:
            print("Localização não pode ser determinada / restrita")
        @unknown default:
            print("ERRO")
        }
        
    }
    private func findNearbyPlaces(by query: String, name: String){
        
        array.forEach { synesthesia in
            print("\(synesthesia.name ?? "") and \(query)")
            if synesthesia.name?.trimmingCharacters(in: .whitespaces) == query.trimmingCharacters(in: .whitespaces){
                mapView.setCenter(CLLocationCoordinate2D(latitude: synesthesia.latitude, longitude: synesthesia.longitude), animated: true)
            }
        }
        
    }
    
    
    func addPins(exp: Synesthesia) {
        let synesthesiaPin = SynesthesiaAnnotation()
        synesthesiaPin.title = exp.name
        synesthesiaPin.coordinate = CLLocationCoordinate2D(
            latitude: exp.latitude,
            longitude: exp.longitude
        )
        synesthesiaPin.experience = exp
        mapView.addAnnotation(synesthesiaPin)
    }
    
    
    
    func setupButtonNewSynesthesi() {
        view.addSubview(audioButtonNewSynesthesi)
        if #available(iOS 26.0, *) {
//            audioButtonNewSynesthesi.cornerConfiguration = .capsule()
            audioButtonNewSynesthesi.configuration = .clearGlass()
        }else{
            audioButtonNewSynesthesi.configuration = .filled()
        }
    
        var config = UIButton.Configuration.filled()
        
       
        config.baseBackgroundColor = .blueNeutro
        config.baseForegroundColor = .black
    
        let configImage = UIImage.SymbolConfiguration(weight: .bold)
        let symbol = UIImage(systemName: "xmark", withConfiguration: configImage)
    


        if let symbol = symbol, let cgImage = symbol.cgImage {
            let rotatedImage = UIImage(cgImage: cgImage, scale: symbol.scale, orientation: .leftMirrored)
            config.image = rotatedImage
        
        }
        
        audioButtonNewSynesthesi.configuration = config
        
        audioButtonNewSynesthesi.layer.cornerRadius = 10
        let angulo = CGFloat.pi / 1.35
        audioButtonNewSynesthesi.transform = CGAffineTransform(rotationAngle: angulo)
        audioButtonNewSynesthesi.addTarget(self, action: #selector(buttonActionNewSynesthesi), for: .touchUpInside)
        
        audioButtonNewSynesthesi.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            audioButtonNewSynesthesi.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            audioButtonNewSynesthesi.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60),
            audioButtonNewSynesthesi.widthAnchor.constraint(equalToConstant: 60),
            audioButtonNewSynesthesi.heightAnchor.constraint(equalToConstant: 60)
        ])
    }
    
    func setupButtonSearchSynesthesi() {
        view.addSubview(audioButtonSearchSynesthesi)
        if #available(iOS 26.0, *) {
            audioButtonSearchSynesthesi.configuration = .clearGlass()
            audioButtonSearchSynesthesi.cornerConfiguration = .capsule()
        }else{
            audioButtonSearchSynesthesi.configuration = .filled()
        }
        audioButtonSearchSynesthesi.configuration?.baseBackgroundColor = .black
        audioButtonSearchSynesthesi.configuration?.image = UIImage(systemName: "list.bullet")
        audioButtonSearchSynesthesi.addTarget(self, action: #selector(buttonActionSearchSynesthesi), for: .touchUpInside)
        
        audioButtonSearchSynesthesi.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            audioButtonSearchSynesthesi.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            audioButtonSearchSynesthesi.topAnchor.constraint(equalTo: view.topAnchor, constant: +60),
            audioButtonSearchSynesthesi.widthAnchor.constraint(equalToConstant: 50),
            audioButtonSearchSynesthesi.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    func requestLocation() {
        locationManager = CLLocationManager()
        locationManager?.requestWhenInUseAuthorization()
    }
    
    func requestMicrophone() {
        AVAudioSession.sharedInstance().requestRecordPermission { granted in
        }
    }
    
    func requestCamera() {
        AVCaptureDevice.requestAccess(for: .video) { granted in
        }
    }
    
    func requestPermissions() {
        requestLocation()
        requestMicrophone()
        requestCamera()
    }
}

extension HomeViewController: CLLocationManagerDelegate{
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
    }
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        checkLocationAuthorization()
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print(error)
    }
}


extension HomeViewController: UITextFieldDelegate{
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        let text = textField.text ?? ""
        if !text.isEmpty {
            textField.resignFirstResponder()
            print(text)
            findNearbyPlaces(by: text, name: "")
        }
        return true
    }
}

extension HomeViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filteredArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = UITableViewCell()
        let exp = filteredArray[indexPath.row]
        
        
        cell.textLabel?.text = exp.name
        cell.textLabel?.textColor = .black
        cell.backgroundColor = .clear
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
            
            let exp = filteredArray[indexPath.row]
            
            guard let name = exp.name else { return }
            
            findNearbyPlaces(by: name, name: "")
            
            tableView.isHidden = true
            searchTextField.resignFirstResponder()
        }
}

extension HomeViewController: MKMapViewDelegate {

    internal func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        if annotation is MKUserLocation {
            return nil
        }

        
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "Synesthesia")
      
        if annotationView == nil {
            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier:  "Synesthesia")
        }
        else{
            annotationView?.annotation = annotation
        }
        let randomN = Int.random(in: 0...2)
        annotationView?.image = UIImage(named: "pin\(randomN)")
        
        return annotationView
    }
}

extension HomeViewController {
    
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        
        guard let annotation = view.annotation as? SynesthesiaAnnotation else { return }
        guard let exp = annotation.experience else { return }
        
        let experience = ExperienceModel(
            frequencyHigh: exp.frequencyHigh,
            frequencyMedium: exp.frequencyMedium,
            frequencyLow: exp.frequencyLow,
            pcm: exp.pcm,
            luminosity: exp.luminosity,
            latitude: exp.latitude,
            longitude: exp.longitude,
            name: exp.name ?? ""
        )
        
        let sinestesiaScene = SynesthesiaViewController(experience: experience)
        navigationController?.pushViewController(sinestesiaScene, animated: true)
        
        mapView.deselectAnnotation(annotation, animated: true)
    }
}



