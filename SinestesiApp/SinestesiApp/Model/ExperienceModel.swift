//
//  SceneModel.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 09/04/26.
//

import MapKit

class ExperienceModel{
    let frequencyHigh: Float
    let frequencyMedium: Float
    let frequencyLow: Float
    let pcm: Float
    let luminosity: Float
    let latitude: Double
    let longitude: Double
    let name: String
    
    init(frequencyHigh: Float, frequencyMedium: Float, frequencyLow: Float, pcm: Float, luminosity: Float, latitude: Double, longitude: Double, name: String) {
        self.frequencyHigh = frequencyHigh
        self.frequencyMedium = frequencyMedium
        self.frequencyLow = frequencyLow
        self.pcm = pcm
        self.luminosity = luminosity
        self.latitude = latitude
        self.longitude = longitude
        self.name = name
    }

}
