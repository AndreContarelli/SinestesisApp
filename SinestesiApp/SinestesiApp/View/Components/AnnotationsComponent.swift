//
//  AnnotationsComponent.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 10/04/26.
//

import MapKit
import Foundation
import CoreLocation

class AnnotationsComponent: MKPointAnnotation {
    
    let mapItem: MKMapItem
    let id = UUID()
    var isSelected: Bool = false

    init(mapItem: MKMapItem) {
        self.mapItem = mapItem
        super.init()
        self.coordinate =  mapItem.placemark.coordinate
    }
    
    
    var name:String {
        mapItem.name ?? ""
    }
    
    var location: CLLocation{
        mapItem.placemark.location ?? CLLocation.default
    }
    var address: String {
        "\(mapItem.placemark.thoroughfare ?? "") \(mapItem.placemark.locality ?? "") \(mapItem.placemark.countryCode ?? "")"
    }
    
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        if let annotation = view.annotation {
           
        }
    }

    
    
    
}

extension CLLocation {
    static var `default`: CLLocation {
        CLLocation(latitude: 0, longitude: 0)
    }
}
