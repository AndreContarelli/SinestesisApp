//
//  SceneModel.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 09/04/26.
//

import MapKit

class ExperienceModel{
    let objects: [ObjectsModel]
    let localização: CLLocationCoordinate2D
    let name: String
    
    init(objects: [ObjectsModel], localização: CLLocationCoordinate2D, name: String) {
        self.objects = objects
        self.localização = localização
        self.name = name
    }

}
