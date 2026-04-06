//
//  SensorsViewModel.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 31/03/26.
//
import UIKit
import SpriteKit


class SensorsViewModel {
    var pcm: Float = 0
    var frequencyHigh: Float = 0.8
    var frequencyMedium: Float = 0.4
    var frequencyLow: Float = 0.2
    var luminosity: CGFloat = 0
    var temperature: CGFloat = 0
    var color: [UIColor] = []
    var multiplicador: Int = 1
    var particuleName: String = ""
    let shape: SKShapeNode = SKShapeNode(circleOfRadius: 70)
    var objectList: [ObjectsModel] = []
    
    var circle = SKShapeNode(circleOfRadius: 70)
    var square = SKShapeNode(rectOf: CGSize(width: 40, height: 40))
    
    
    let screenWidth = UIScreen.main.bounds.size.width
    let screenHeight = UIScreen.main.bounds.size.height

    
    //let speechSensor = SpeechSensor()
    // retorna:
    // FrequencyHigh, FrequencyMedium, FrequencyLow, Amplitude
    
    //Recebe o valor da frequencia e normaliza e retorna
    func normalizeFrequency(){
        frequencyHigh = (frequencyHigh * 10).rounded()
        frequencyMedium = (frequencyMedium * 10).rounded()
        frequencyLow = (frequencyLow * 10).rounded()
        print(frequencyHigh)
    }
    
    //Lógica que influencia na forma e velocidade
    //Para a proporcao de frequency high, formas vao ser mais pontiagudas.
    //Para a proporcao de frequency medium, formas vão ser mais quadradas
    //Para a proporcao da frequency low, formas vao ser mais circulares
    
    func criarTriangulo(tamanho: CGSize, cor: UIColor) -> SKShapeNode {
        let path = CGMutablePath()
        
        // Define os pontos do triângulo (começando do centro 0,0)
        // Exemplo: Triângulo Isósceles
        path.move(to: CGPoint(x: 0, y: tamanho.height / 2)) // Topo
        path.addLine(to: CGPoint(x: -tamanho.width / 2, y: -tamanho.height / 2)) // Inferior Esquerdo
        path.addLine(to: CGPoint(x: tamanho.width / 2, y: -tamanho.height / 2)) // Inferior Direito
        path.closeSubpath() // Fecha o triângulo ligando o último ponto ao primeiro
        
        let triangulo = SKShapeNode(path: path)
        triangulo.fillColor = cor
        triangulo.strokeColor = .clear // Remove a borda, se desejar
        
        return triangulo
    }
    
    func createObjects() -> [ObjectsModel]{
        normalizeFrequency()
        color = temperatureCase()
        pcmCase()
        var list: [ObjectsModel] = []
        print("frequency:", frequencyHigh)
        var j = 0
        
        for _ in 0..<Int(frequencyHigh){
            if(j == Int(color.count)){
                j = 0
            }
            //Tela fixa do iphone 12, trocar por algo responsivo futuramente
            let randomWidht = Int.random(in: 0...344)
            let randomHeight = Int.random(in: 0...844)
            let triangulo = criarTriangulo(tamanho: CGSize(width: 20 * multiplicador, height: 40 * multiplicador), cor: .brown)
            let object = ObjectsModel(shape: triangulo, shapeColor: color[j], sizeObj: CGSize(width: 40 * multiplicador, height: 40 * multiplicador), initialPosition: CGPoint(x: randomWidht, y: randomHeight), isPulsing: false, isMoving: false, dx: CGFloat.random(in: 0...screenWidth - 50), dy: CGFloat.random(in: 0...screenHeight - 100), frequencyHigh: true, frequencyMedium: false, frequencyLow: false)
            list.append(object)
            
            j += 1
        }
        for _ in 0..<Int(frequencyMedium){
            if(j == Int(color.count)){
                j = 0
            }
            //Tela fixa do iphone 12, trocar por algo responsivo futuramente
            let randomWidht = Int.random(in: 0...344)
            let randomHeight = Int.random(in: 0...844)
            let square = SKShapeNode(rectOf: CGSize(width: 20 * multiplicador, height: 20 * multiplicador))
            let object = ObjectsModel(shape: square, shapeColor: color[j], sizeObj: CGSize(width: 20 * multiplicador, height: 20 * multiplicador), initialPosition: CGPoint(x: randomWidht, y: randomHeight), isPulsing: false, isMoving: false, dx: nil, dy: nil, frequencyHigh: false, frequencyMedium: true, frequencyLow: false)
            list.append(object)
            
            j += 1
        }
        
        for _ in 0..<Int(frequencyLow){
            if(j == Int(color.count)){
                j = 0
            }
            //Tela fixa do iphone 12, trocar por algo responsivo futuramente
            let randomWidht = Int.random(in: 0...344)
            let randomHeight = Int.random(in: 0...844)
            let circle = SKShapeNode(circleOfRadius: CGFloat(10 * multiplicador))
            let object = ObjectsModel(shape: circle, shapeColor: color[j], sizeObj: CGSize(width: 20 * multiplicador, height: 20 * multiplicador), initialPosition: CGPoint(x: randomWidht, y: randomHeight), isPulsing: true, isMoving: false, dx: nil, dy: nil, frequencyHigh: false, frequencyMedium: false, frequencyLow: true)
            list.append(object)
            
            j += 1
        }
        return list
    }
    
    //quanto maios a luminosidade, maior o brilho da particula
    func luminosityCase() {
        //muda o asset(uma particula)
        if luminosity > 1{
            particuleName = "SquareParticule"
        }
    }
    
    //retorna um numero, se é maior a cor é mais fria
    func temperatureCase() -> [UIColor]{
        //if < tal numero{
        // lista = []
        if temperature > 4000{
            // cor quente
            color = [.red, .green, .yellow]
            return color
        }
        else if temperature > 2000{
            // cor media
            color = [.red, .blue, .white]
            return color
        }
        else{
            //cor fria
            color = [.red, .green, .yellow]
            return color
        }
    }
    
    //quanto maior for a amplitude, menor a quantidade e maior
    
    func pcmCase() {
        if pcm > 1{
            multiplicador = 3
        }
        else if pcm > 0.5{
            multiplicador = 2
        }
        else{
            multiplicador = 1
        }
    }
}


extension UIColor{
    static let primaryBlue = UIColor(
        red: 86/255,
        green: 139/255,
        blue: 223/255,
        alpha: 1
    )
    
    static let backgroundColor =  UIColor(
        red: 33/255,
        green: 36/255,
        blue: 57/255,
        alpha: 1
    )
    
    static let buttonColor = UIColor(
        red: 244/255,
        green: 234/255,
        blue: 220/255,
        alpha: 1
    )
    
    static let yellowColor = UIColor(
        red: 242/255,
        green: 201/255,
        blue: 76/255,
        alpha: 1
    )
    
    static let blueTimeColor = UIColor(
        red: 105/255,
        green: 197/255,
        blue: 250/255,
        alpha: 1
    )
    
    
}



