
//
import CoreLocation
import Foundation
import CoreData
import Combine


class DataModel: ObservableObject {
    
    @Published var allSynesthesia: [Synesthesia] = []
    static let shared = DataModel()
    
    func getSynesthesia() {
        allSynesthesia = CoreDataController.shared.fetchAllSynesthesia()
    }
    
    
    func createSynesthesia(name:String, frequencyHigh: Float, frequencyMedium: Float, frequencyLow: Float, pcm: Float, latitude: Double, longitude: Double, luminosity: Float) {
        let result = CoreDataController.shared.createSynesthesia(title: name, frequencyHigh: frequencyHigh, frequencyMedium: frequencyMedium, frequencyLow: frequencyLow, pcm: pcm, latitude: latitude, longitude: longitude, luminosity: luminosity)
        self.allSynesthesia.append(result)
    }
    
    func deleteSynesthesia(_ todo: Synesthesia) {
        CoreDataController.shared.deleteSynesthesia(todo)
    }
    
    func updateView(_ synesthesia: Synesthesia, name:String, frequencyHigh: Float, frequencyMedium: Float, frequencyLow: Float, pcm: Float, latitude: Double, longitude: Double, luminosity: Float){
        synesthesia.name = name
        synesthesia.frequencyHigh = frequencyHigh
        synesthesia.frequencyMedium = frequencyMedium
        synesthesia.frequencyLow = frequencyLow
        synesthesia.pcm = pcm
        synesthesia.latitude = latitude
        synesthesia.longitude = longitude
        synesthesia.luminosity = luminosity
        CoreDataController.shared.saveContext()
        
        getSynesthesia()
    }
    

}
