//
//  ListViewController.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 09/04/26.
//

import UIKit
import SpriteKit
import MapKit

class ListViewController: UIViewController {
    
    let experiences: [ExperienceModel] = [ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do João"), ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do Gu"), ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Manu"), ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa do André"), ExperienceModel(objects: [], localização: CLLocationCoordinate2D(latitude: 20, longitude: 20), name: "Casa da Lina")]
    var collectionView: UICollectionView!
    
    let backgroundList: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        view.backgroundColor = .cyan
        view.layer.borderColor = UIColor.black.cgColor
        view.layer.borderWidth = 6.0
        view.layer.zPosition = -1
        
        return view
    }()
    
    override func viewDidLoad(){
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupListItem()

        
        
    }
    
    func setupListItem(){
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: view.frame.width, height: view.frame.height / 10)
    
        layout.scrollDirection = .vertical
        
        collectionView = UICollectionView(frame: view.frame, collectionViewLayout: layout)
        collectionView.register(CollectionCell.self, forCellWithReuseIdentifier: "CollectionCell")
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.backgroundColor = .clear
        collectionView.isPagingEnabled = true
        
        view.addSubview(collectionView)
    }
   
    
    
}
    


extension ListViewController: UICollectionViewDataSource, UICollectionViewDelegate {
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return experiences.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CollectionCell", for: indexPath) as! CollectionCell
        
        let experienceItem = experiences[indexPath.item]
        cell.nameLabel.text = experienceItem.name
    
        
        return cell
    }
    
    // Essa funcao faz com que cada item da lista seja clicavel e navegue pra uma outra tela.
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        let selectedFish = experiences[indexPath.item]
//        let detailedVC = DetailedViewController()
//        detailedVC.experienceItem = selectedFish
//        
//        navigationController?.pushViewController(detailedVC, animated: true)
//    }
    
}

#Preview {
    let vc = ListViewController()
    vc
}
