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
        
        var audioList: [Float]
        var temperature: CGFloat = 0
        var color: [UIColor] = []
        var multiplicador: Int = 1
        
        let screenWidth = UIScreen.main.bounds.size.width
        let screenHeight = UIScreen.main.bounds.size.height

        init(audioList: [Float]) {
            self.audioList = audioList

        }
        

        func criarTriangulo(lado: CGFloat, cornerRadius: CGFloat) -> SKShapeNode {
            let path = CGMutablePath()
            
            // Altura do triângulo equilátero: lado * sqrt(3) / 2
            let altura = lado * sqrt(3) / 2
            
            // Pontos do triângulo equilátero centrados na origem (0,0)
            // O vértice superior é h * 2/3 acima da origem, e a base é h * 1/3 abaixo.
            let top = CGPoint(x: 0, y: altura * 2/3)
            let bottomLeft = CGPoint(x: -lado / 2, y: -altura * 1/3)
            let bottomRight = CGPoint(x: lado / 2, y: -altura * 1/3)
            
            // Começa próximo ao topo, mas abaixo devido ao cornerRadius
            path.move(to: CGPoint(x: 0, y: altura * 2/3 ))
            
            // Desenha as bordas com arcos (arredondamento)
            // Topo -> Bottom Right
            path.addArc(tangent1End: top, tangent2End: bottomRight, radius: 6)
            
            // Bottom Right -> Bottom Left
            path.addArc(tangent1End: bottomRight, tangent2End: bottomLeft, radius: 6)
            
            // Bottom Left -> Topo
            path.addArc(tangent1End: bottomLeft, tangent2End: top, radius: 6)
            
            path.closeSubpath()
            
            return SKShapeNode(path: path)
        }

        // Exemplo de uso:
        // let meuTriangulo = criarTrianguloEquilatero(lado: 100, cornerRadius: 10)
        // meuTriangulo.fillColor = .white
        // scene.addChild(meuTriangulo)

        // Exemplo de uso:
        // let meuTriangulo = criarTriangulo(tamanho: CGSize(width: 100, height: 100), cor: .blue)

        
        func createObjects() -> [ObjectsModel]{
            
            color = temperatureCase()
            pcmCase()
            
            let frequencyHigh = audioList[2]
            let frequencyMedium = audioList[1]
            let frequencyLow = audioList[0]
        
          
            var totalObjects = 0
            if pcm > 0.8 {
                totalObjects = 10
            } else if pcm > 0.5 {
                totalObjects = 14
            } else {
                totalObjects = 20
            }
            
            let sumFreq = frequencyHigh + frequencyMedium + frequencyLow

            let countHigh = Int((frequencyHigh / sumFreq) * Float(totalObjects))
            let countMid = Int((frequencyMedium / sumFreq) * Float(totalObjects))
            let countLow = totalObjects - countHigh - countMid
            
            let speed = CGFloat(pcm * 150)

            var list: [ObjectsModel] = []
            
            var j = 0
            
            let scale = CGFloat(1.5)

            let alpha = CGFloat(pcm * 0.8)
            
            
            var usedPositions: [CGPoint] = []
            
            let minDistance = max(40, CGFloat(80 * pcm))
            //FrequencyHigh
            for _ in 0..<Int(countHigh){
                if(j == Int(color.count)){
                    j = 0
                }
                
                let position = generatePosition(
                    usedPositions: &usedPositions,
                    minDistance: minDistance
                )
                
                //velocidade por objeto
                let dx = CGFloat.random(in: -speed...speed)
                let dy = CGFloat.random(in: -speed...speed)
                
                let triangulo = criarTriangulo(lado: CGFloat(20 * multiplicador), cornerRadius: 10)
                triangulo.lineWidth = 0

                let object = ObjectsModel(
                    shape: triangulo,
                    shapeColor: color[j],
                    sizeObj: CGSize(width: 40 * multiplicador, height: 40 * multiplicador),
                    initialPosition: position,
                    isPulsing: false,
                    dx: dx,
                    dy: dy,
                    frequencyValue: .frequencyHigh,
                    scale: scale,
                    opacity: alpha)
                
                list.append(object)
                
                j += 1
            }
            
            //Frequency Medium
            for _ in 0..<Int(countMid){
                if(j == Int(color.count)){
                    j = 0
                }
                
                let position = generatePosition(
                    usedPositions: &usedPositions,
                    minDistance: minDistance
                )
              
           
                let square = SKShapeNode(rectOf: CGSize(width: 20 * multiplicador, height: 20 * multiplicador), cornerRadius: 10)
                square.lineWidth = 0
                
                let object = ObjectsModel(
                    shape: square,
                    shapeColor: color[j],
                    sizeObj: CGSize(width: 20 * multiplicador, height: 20 * multiplicador),
                    initialPosition: position,
                    isPulsing: false,
                    dx: nil,
                    dy: nil,
                    frequencyValue: .frequencyMedium,
                    scale: scale,
                    opacity: alpha)
                
                list.append(object)
                
                j += 1
            }
            
            //Frequency Low
            for _ in 0..<Int(countLow){
                if(j == Int(color.count)){
                    j = 0
                }
                
                let position = generatePosition(
                    usedPositions: &usedPositions,
                    minDistance: minDistance
                )
                
         
                let circle = SKShapeNode(circleOfRadius: CGFloat(10 * multiplicador))
                circle.lineWidth = 0
                let object = ObjectsModel(
                    shape: circle,
                    shapeColor: color[j],
                    sizeObj: CGSize(width: 20 * multiplicador, height: 20 * multiplicador),
                    initialPosition: position,
                    isPulsing: true,
                    dx: nil,
                    dy: nil,
                    frequencyValue: .frequencyLow,
                    scale: scale,
                    opacity: alpha)
                
                list.append(object)
                
                j += 1
            }
            return list
        }
        

        
        //quanto maios a luminosidade, maior o brilho da particula
        func luminosityCase() {
            //muda o asset(uma particula)
            if audioList[4] > 1{
    //            particuleName = "SquareParticule"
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
            pcm = audioList[3]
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
        
        func isTooClose(newPoint: CGPoint, existing: [CGPoint], minDistance: CGFloat) -> Bool{
            for point in existing {
                let dx = newPoint.x - point.x
                let dy = newPoint.y - point.y
                let distance = sqrt(dx*dx + dy*dy)
                
                if distance < minDistance{
                    return true
                }
            }
            return false
        }
        
        func generatePosition(usedPositions: inout [CGPoint], minDistance: CGFloat) -> CGPoint {
            
            var attempts = 0
            
            var position = CGPoint(
                x: CGFloat.random(in: 0...screenWidth),
                y: CGFloat.random(in: 0...screenHeight)
            )
            
            while isTooClose(newPoint: position, existing: usedPositions, minDistance: minDistance) && attempts < 30 {
                
                position = CGPoint(
                    x: CGFloat.random(in: 0...screenWidth),
                    y: CGFloat.random(in: 0...screenHeight)
                )
                
                attempts += 1
            }
            
            usedPositions.append(position)
            return position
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



