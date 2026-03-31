//
//  Scene.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 30/03/26.
//

import SpriteKit

class SynesthesiaScene: SKScene {
    
    var circle = SKShapeNode(circleOfRadius: 70)
    var square = SKShapeNode(rectOf: CGSize(width: 40, height: 40))
    var particle = SKEmitterNode(fileNamed: "SquareParticle")
    
    let PCM: Float = 10
    let frequencia: Float = 10
    let luminosidade: CGFloat = 10
    let temperatura: CGFloat = 10
    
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
        
        let (dx, dy) = randomDirection()
        
        let object = ObjectsModel(shape: square, shapeColor: .red, size: CGSize(width: 40, height: 40), initialPosition: CGPoint(x: size.width/2, y:size.height/2), isPulsing: false, isMoving: false, dx: dx, dy: dy)
        object.shape.fillColor = object.shapeColor
        object.position = object.initialPosition
        object.physicsBody?.affectedByGravity = false
        
        addOptionObjct(object: object)
        addSafeArea(object: object)
        // Adiciona limite de tela para a sprite não ir pra fora
        
        
        addChild(object)
    }
    
    func addSafeArea(object: ObjectsModel) {
        let safeFrame = self.frame
        
        let minX = safeFrame.minX + object.size.width / 2
        let maxX = safeFrame.maxX - object.size.width / 2
        let minY = safeFrame.minY + object.size.height / 2
        let maxY = safeFrame.maxY - object.size.height / 2
        
        // range da tela
        let rangeX = SKRange(lowerLimit: minX, upperLimit: maxX)
        let rangeY = SKRange(lowerLimit: minY, upperLimit: maxY)
        
        object.constraints = [SKConstraint.positionX(rangeX, y: rangeY)]
    }
    
    func addOptionObjct(object: ObjectsModel){
        
        addParticle(particle: particle!, object: object)
        
        linearMove(object: object, dx: CGFloat.random(in: 0...size.width), dy: CGFloat.random(in: 0...size.height), durationF: 2.0 ,durationB: 2.0)
        circlularMove(object: object, duration: 2.0)
        parabolicMove(object: object, duration: 2.0)
        
        if object.isPulsing{
            pulseObject(pulseUbject: object, duration: 1.0)
        }
    }
    
    func addParticle(particle: SKEmitterNode, object: ObjectsModel){
        particle.position = object.position
        addChild(particle)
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
        let circularMove = SKAction.follow(circle.cgPath, asOffset: false, orientToPath: true, duration: 5)
        object.run(SKAction.repeatForever(circularMove))
    }
}



