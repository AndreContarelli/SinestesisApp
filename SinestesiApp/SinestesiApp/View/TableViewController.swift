////
////  TableViewController.swift
////  SinestesiApp
////
////  Created by João Pedro Pioltini de Oliveira on 10/04/26.
////
//
//import UIKit
//import MapKit
// essa view será planos futuros
//class TableViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
//    
//    var tableView: UITableView = UITableView()
//    
//    let experiences: [ExperienceModel] = [
//        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do João"),
//        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do Gu"),
//        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Manu"),
//        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do André"),
//        ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Lina")
//    ]
//    
//    let padding: CGFloat = 20
//    let screenWidth = UIScreen.main.bounds.width
//    let screenHeight = UIScreen.main.bounds.height
//    
//    //    var tasks: [String] = ["Eat", "Workout"]
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        
//        view.addSubview(tableView)
//        tableView.translatesAutoresizingMaskIntoConstraints = false
//        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
//      
//        tableView.frame = CGRect(
//            x: padding,
//            y: 0,
//            width: screenWidth - (padding * 2) ,
//            height: screenHeight
//        )
//        tableView.delegate = self
//        tableView.dataSource = self
//        view.backgroundColor = .lightGray
//        
//    }
//    
//    
//    // MARK: BASIC SETTING FOR TABLEVIEW
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return experiences.count
//    }
//    
//    // MARK: BASIC SETTING FOR TABLEVIEW
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let task = experiences[indexPath.row]
//        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
//        tableView.backgroundColor = UIColor.clear
//        
//        
//        cell.textLabel?.text = task.name
// 
//        let stackView = UIStackView()
//        stackView.axis = .horizontal
//        stackView.spacing = 4
//        stackView.alignment = .center
//        
//        let verLabel = UILabel()
//        verLabel.text = "Ver"
//        verLabel.textColor = .gray
//        verLabel.font = .systemFont(ofSize: 15)
//        
//        let icon = UIImageView(image: UIImage(systemName: "chevron.right"))
//        icon.tintColor = .gray
//        icon.preferredSymbolConfiguration = .init(pointSize: 12, weight: .semibold)
//        
//        stackView.addArrangedSubview(verLabel)
//        stackView.addArrangedSubview(icon)
//        
//        stackView.frame = CGRect(x: 0, y: 0, width: 50, height: 30)
//        
//        cell.accessoryView = stackView
//        
//        if indexPath.row == 0 {
//            cell.layer.cornerRadius = 20
//            cell.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
//        }
//        if indexPath.row == tableView.numberOfRows(inSection: indexPath.section) - 1{
//            
//            cell.layer.cornerRadius = 20
//            cell.layer.maskedCorners = [.layerMinXMaxYCorner, .layerMaxXMaxYCorner]
//            
//        }
//        
//        return cell
//    }
//    
//}
