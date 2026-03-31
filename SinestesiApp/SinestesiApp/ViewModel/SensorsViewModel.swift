//
//  SensorsViewModel.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 31/03/26.
//
import UIKit
import SpriteKit

class SensorsViewModel {
    
    let pcm: Float
    let frequency: Float
    let luminosity: CGFloat
    let temperature: CGFloat
    let color: UIColor
    let size: CGSize
    let particuleName: String
    let shape: SKSpriteNode
    
    private(set) var frequencyState: frequencyEnum = .mid
    private(set) var luminosityState: luminosityEnum = .medium
    private(set) var temperatureState: temperatureEnum = .neutral
    private(set) var pcmState: pcmEnum = .medium
    
    
    init(pcm: Float, frequency: Float, luminosity: CGFloat, temperature: CGFloat, color: UIColor, size: CGSize, particuleName: String, shape: SKSpriteNode) {
        self.pcm = pcm
        self.frequency = frequency
        self.luminosity = luminosity
        self.temperature = temperature
        self.color = color
        self.size = size
        self.particuleName = particuleName
        self.shape = shape
    }
    
    func frequencyCase() {
        if frequency > 10 {
            frequencyState = .treble
        } else if frequency > 5 {
            frequencyState = .mid
        } else {
            frequencyState = .bass
        }
    }
    
    func luminosityCase() {
        if luminosity > 10 {
            luminosityState = .high
        } else if luminosity > 5 {
            luminosityState = .medium
        } else {
            luminosityState = .low
        }
    }
    
    func temperatureCase() {
        if temperature > 10 {
            temperatureState = .hot
        } else if temperature > 5 {
            temperatureState = .neutral
        } else {
            temperatureState = .cold
        }
    }
    
    func pcmCase() {
        if pcm > 10 {
            pcmState = .high
        } else if pcm > 5 {
            pcmState = .medium
        } else {
            pcmState = .low
        }
    }
    
    func setup(){
        switch(pcmState, temperatureState, luminosityState, frequencyState) {
        case (.high,.hot,.high,.treble):
            
        case (.high, .hot, .high, .mid):
            <#code#>
        case (.high, .hot, .high, .bass):
            <#code#>
        default:
            print("fim")
        }
        
    }
}

enum frequencyEnum {
    case treble // agudo
    case mid // neutro
    case bass // grave
}

enum luminosityEnum {
    case high
    case medium
    case low
}

enum temperatureEnum {
    case hot
    case neutral
    case cold
}

enum pcmEnum {
    case high
    case medium
    case low
}
