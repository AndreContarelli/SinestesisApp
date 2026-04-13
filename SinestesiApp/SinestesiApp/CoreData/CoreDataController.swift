
import CoreLocation
import Foundation
import CoreData


class CoreDataController {
    

    static let shared = CoreDataController()
    

    let persistentContainer: NSPersistentContainer
    

    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }
    
    private init() {

        persistentContainer = NSPersistentContainer(name: "SynesthesiaCD")
        
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("Não foi possível carregar o CoreData: \(error.localizedDescription)")
            }
        }
    }
    
    func saveContext() {

        if viewContext.hasChanges {
            do {
                try viewContext.save()
            } catch {

                print("Erro ao salvar o contexto: \(error.localizedDescription)")
            }
        }
    }

    func createSynesthesia(title: String, frequencyHigh: Float, frequencyMedium: Float, frequencyLow: Float, pcm: Float, latitude: Double, longitude: Double, luminosity: Float) -> Synesthesia {

        let synesthesia = Synesthesia(context: viewContext)
        
        synesthesia.name = title
        synesthesia.frequencyHigh = frequencyHigh
        synesthesia.frequencyMedium = frequencyMedium
        synesthesia.frequencyLow = frequencyLow
        synesthesia.pcm = pcm
        synesthesia.latitude = latitude
        synesthesia.longitude = longitude
        synesthesia.luminosity = luminosity
 
        saveContext()
        print("Salvou no coreData:", synesthesia) 
        
        return synesthesia
        
    }
    
    func fetchAllSynesthesia() -> [Synesthesia] {
        let fetchRequest: NSFetchRequest<Synesthesia> = Synesthesia.fetchRequest()
           
           fetchRequest.sortDescriptors = [
               NSSortDescriptor(key: "name", ascending: true)
           ]
        
        do {
            let result = try viewContext.fetch(fetchRequest)
            return result
        } catch {
            print("Erro ao buscar as Experiencias: \(error.localizedDescription)")
            return []
        }
    }
    
    func deleteSynesthesia(_ synesthesia: Synesthesia){
        viewContext.delete(synesthesia)
        
        saveContext()
    }
}
