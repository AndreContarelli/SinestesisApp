//
//  HomeViewController.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 08/04/26.
//

import MapKit
import UIKit

class HomeViewController: UIViewController {
    let audioButtonNewSynesthesi = UIButton()
    let audioButtonSearchSynesthesi = UIButton()
    var locationManager: CLLocationManager?
    let dataModel = DataModel.shared
    var location: CLLocation = CLLocation(latitude: 0, longitude: 0)
    private var monitor = AmplitudeViewModel.shared
    private let lightVM = LightViewModel()
    var timer: Timer?
    var runCount = 0
    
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
        searchTextField.backgroundColor = UIColor.white
        searchTextField.placeholder = "Search"
        searchTextField.leftView = UIView(frame: CGRect(x: 0,y: 0, width: 10, height: 0))
        searchTextField.leftViewMode = .always
        return searchTextField
        
        
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        //mapView.delegate = self
        setMapConstants()
        locationManager = CLLocationManager()
        locationManager?.delegate = self
        locationManager?.requestWhenInUseAuthorization()
        locationManager?.requestLocation()
        
        setupButtonNewSynesthesi()
        //        setupButtonSearchSynesthesi()
        startPermission()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        fetchCoreData()
    }
    
    func startPermission(){
        lightVM.startCamera()
        timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(fireTimer), userInfo: nil, repeats: true)
        Task { await monitor.startMonitoring() }
        
    }
    @objc func fireTimer(){
        runCount += 1
        print(runCount)
        if runCount == 1{
            print("Stop!")
            monitor.stopMonitoring()
            timer?.invalidate()
            
        }
    }
    func fetchCoreData(){
        self.dataModel.getSynesthesia()
        
        let array = dataModel.allSynesthesia
        print("Fetch chamado")
        for exp in array{
            addPins(longitude: exp.longitude, latitude: exp.latitude)
            print("addPin", exp.longitude, exp.latitude)
            
        }
        
    }
    @objc func buttonActionNewSynesthesi(button: UIButton) {
        //guard let newLocation = userLocation.location else { return }
        //mapView.addAnnotation()
        //        guard let vc = getTopViewController() else { return }
        
        //        let saveVC = SheetViewController()
        //
        //
        //        saveVC.modalPresentationStyle = .pageSheet
        //
        //        if let sheet = saveVC.sheetPresentationController {
        //            sheet.detents = [.medium(), .large()]
        //            sheet.selectedDetentIdentifier = .large
        //            sheet.prefersGrabberVisible = true
        //        }
        //
        //        present(saveVC, animated: true)
        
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
        
        searchTextField.topAnchor.constraint(equalTo: self.view.topAnchor, constant: 60).isActive = true
        searchTextField.leadingAnchor.constraint(equalTo: self.view.leadingAnchor, constant: 20).isActive = true
        searchTextField.widthAnchor.constraint(equalToConstant: view.bounds.size.width/1.4).isActive = true
        searchTextField.heightAnchor.constraint(equalToConstant: view.bounds.size.height/16).isActive = true
        searchTextField.topAnchor.constraint(equalTo: view.topAnchor, constant: 60).isActive = true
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
    private func findNearbyPlaces(by query: String){
        
        self.dataModel.getSynesthesia()
        
        let synesthesiaV = dataModel.allSynesthesia
        
        synesthesiaV.forEach { synesthesia in
            print("\(synesthesia.name ?? "") and \(query.lowercased())")
            if synesthesia.name == query.lowercased(){
                mapView.setCenter(CLLocationCoordinate2D(latitude: synesthesia.latitude, longitude: synesthesia.longitude), animated: true)
            }
        }
        
    }
    func addPins(longitude: Double, latitude: Double) {
        let synesthesiaPin = MKPointAnnotation()
        synesthesiaPin.title = "Synesthesia"
        synesthesiaPin.coordinate = CLLocationCoordinate2D(
            latitude: latitude,
            longitude: longitude
        )
        mapView.addAnnotation(synesthesiaPin)
        //mapView(mapView, viewFor: synesthesiaPin)
        
    }
    func setupButtonNewSynesthesi() {
        view.addSubview(audioButtonNewSynesthesi)
        if #available(iOS 26.0, *) {
            audioButtonNewSynesthesi.cornerConfiguration = .capsule()
            audioButtonNewSynesthesi.configuration = .clearGlass()
        }else{
            audioButtonNewSynesthesi.configuration = .filled()
        }
        
        audioButtonNewSynesthesi.configuration?.baseBackgroundColor = .black
        audioButtonNewSynesthesi.configuration?.image = UIImage(systemName: "plus")
        audioButtonNewSynesthesi.addTarget(self, action: #selector(buttonActionNewSynesthesi), for: .touchUpInside)
        
        audioButtonNewSynesthesi.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            audioButtonNewSynesthesi.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            audioButtonNewSynesthesi.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -60),
            audioButtonNewSynesthesi.widthAnchor.constraint(equalToConstant: 50),
            audioButtonNewSynesthesi.heightAnchor.constraint(equalToConstant: 50)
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
            findNearbyPlaces(by: text)
        }
        return true
    }
}

//extension HomeViewController: MKMapViewDelegate {
//
//    internal func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
//        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "Synesthesia")
//        if annotationView == nil {
//            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier:  "Synesthesia")
//        }
//        else{
//            annotationView?.annotation = annotation
//        }
//
//        if annotation.title == "Synesthesia" {
//            annotationView?.image = UIImage(named: "test")
//        }
//        return annotationView
//    }
//}
