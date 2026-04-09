//
//  Scene.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 30/03/26.
//

import SpriteKit

class SynesthesiaScene: SKScene {
//    
    var circle = SKShapeNode(circleOfRadius: 70)
    var square = SKShapeNode(rectOf: CGSize(width: 40, height: 40))
    var particle = SKEmitterNode(fileNamed: "SquareParticle")
    
    let PCM: Float = 10
    let frequencia: Float = 10
    let luminosidade: CGFloat = 10
    let temperatura: CGFloat = 10
    var sensorsVM: SensorsViewModel = SensorsViewModel()
    
    
    override func didMove(to view: SKView) {
        createShape()
        
    }
    
    func pulseObject(pulseUbject: SKNode, duration: Double ){
        
        let pulseUp = SKAction.scale(to: 5.0, duration: duration)
        let pulseDown = SKAction.scale(to: 2.0, duration: duration)
        let pulse = SKAction.sequence([pulseUp, pulseDown])
        let repeatPulse = SKAction.repeatForever(pulse)
        pulseUbject.run(repeatPulse)
    }
    
    func createShape() {
        let listObjs = sensorsVM.createObjects()
        for i in 0..<listObjs.count {
            
            listObjs[i].position = listObjs[i].initialPosition
            listObjs[i].shape.fillColor = listObjs[i].shapeColor
            listObjs[i].setScale(CGFloat(sensorsVM.multiplicador))
            addOptionObjct(object: listObjs[i])
            addSafeArea(object: listObjs[i])
            addChild(listObjs[i])
        }
        print(listObjs[0])
        
    }
    
    func addSafeArea(object: ObjectsModel) {
        let safeFrame = self.frame
        
        let minX = safeFrame.minX + object.sizeObj.width
        let maxX = safeFrame.maxX - object.sizeObj.width
        let minY = safeFrame.minY + object.sizeObj.height
        let maxY = safeFrame.maxY - object.sizeObj.height
        
        // range da tela
        let rangeX = SKRange(lowerLimit: minX, upperLimit: maxX)
        let rangeY = SKRange(lowerLimit: minY, upperLimit: maxY)
        
        object.constraints = [SKConstraint.positionX(rangeX, y: rangeY)]
    }
    
    func addOptionObjct(object: ObjectsModel){
        
        addParticle(particle: particle!, object: object)
        if object.frequencyValue == .frequencyHigh {
            linearMove(object: object, dx: CGFloat.random(in: 0...size.width - 50), dy: CGFloat.random(in: 0...size.height - 100), durationF: Double.random(in: 2.5...3.5) ,durationB: Double.random(in: 2.5...3.5))
        }
        if object.frequencyValue == .frequencyMedium {
            circlularMove(object: object, duration: 2.0)
        }
//        parabolicMove(object: object, duration: 2.0)
        
        if object.isPulsing{
            pulseObject(pulseUbject: object, duration: 1.0)
        }
    }
    
    func addParticle(particle: SKEmitterNode, object: ObjectsModel){
        particle.position = object.position
        //addChild(particle)
    }
    
    //MARK: - Moviment Functions
    
    func linearMove(object: SKNode, dx: CGFloat, dy: CGFloat, durationF: Double, durationB: Double){
        
        let moveF = SKAction.move(by: CGVector(dx: dx, dy: dy), duration: durationF)
        let moveB = SKAction.move(by: CGVector(dx: -dx, dy: -dy), duration: durationB)
        let moveBF = SKAction.sequence([moveF, moveB])
        let repeatM = SKAction.repeatForever(moveBF)
        object.run(repeatM)
    }
    
    func randomDirection() -> (CGFloat, CGFloat) {
        
        let dx = CGFloat.random(in: 0...size.width)
        let dy = CGFloat.random(in: 0...size.width)
        
        return (dx, dy)
    }
    
    func circlularMove(object: SKNode, duration: Double) {
        let spin = SKAction.rotate(byAngle: CGFloat.pi * 2, duration: duration)
        let loop = SKAction.repeatForever(spin)
        
        object.run(loop)
        
    }
    
    func parabolicMove(object: SKNode, duration: Double) {
        let circle = UIBezierPath(roundedRect: CGRectMake((self.frame.width/2), CGRectGetMidY(self.frame), 120, 120), cornerRadius: 200)
        let circularMove = SKAction.follow(circle.cgPath, asOffset: false, orientToPath: false, duration: 5)
        object.run(SKAction.repeatForever(circularMove))
    }
}




