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
    
    override func didMove(to view: SKView) {
        //        addCircle(shapeColor: .white)
        //        addSquare(shapeColor: .blue)
        createShape()
        if let objectName = scene?.childNode(withName:"1"){

            move(object: objectName, dx: CGFloat.random(in: 0...size.width), dy: CGFloat.random(in: 0...size.height), durationF: 2.0 ,durationB: 2.0, particle: particle!)

            linearMove(object: objectName, dx: CGFloat.random(in: 0...size.width), dy: CGFloat.random(in: 0...size.height), durationF: 2.0 ,durationB: 2.0)
            circlularMove(object: objectName, duration: 2.0)

        }
    }
    
    
    func addCircle(shapeColor: UIColor){
        
        circle.name = "circle"
        circle.fillColor = shapeColor
        circle.position = CGPoint(x: size.width/2, y:size.height/2)
        addChild(circle)
    }
    

    func move(object: SKNode, dx: CGFloat, dy: CGFloat, durationF: Double, durationB: Double, particle: SKEmitterNode){
        
        let moveF = SKAction.move(by: CGVector(dx: dx, dy: dy), duration: durationF)
        let moveB = SKAction.move(by: CGVector(dx: -dx, dy: -dy), duration: durationB)
        let moveBF = SKAction.sequence([moveF, moveB])
        let repeatM = SKAction.repeatForever(moveBF)
        object.run(repeatM)
        particle.run(repeatM)
    }
    


    func addSquare(shapeColor: UIColor){
        
        square.fillColor = shapeColor
        square.position = CGPoint(x: size.width/2, y:size.height/2)
        addChild(square)
        
    }
    
    func createShape() {
        let (dx, dy) = randomDirection()
        let object = ObjectsModel(shape: square, shapeColor: .red, size: CGSize(width: 40, height: 40), initialPosition: CGPoint(x: size.width/2, y:size.height/2), isPulsing: false, isMoving: false, dx: dx, dy: dy)
        object.name = "1"
        object.shape.fillColor = object.shapeColor
        object.position = object.initialPosition

        addParticle(particle: particle!, object: object)

        
        // Adiciona limite de tela para a sprite não ir pra fora
        let safeFrame = self.frame
        
        let minX = safeFrame.minX + object.size.width / 2
        let maxX = safeFrame.maxX - object.size.width / 2
        let minY = safeFrame.minY + object.size.height / 2
        let maxY = safeFrame.maxY - object.size.height / 2
        
        // range da tela
        let rangeX = SKRange(lowerLimit: minX, upperLimit: maxX)
        let rangeY = SKRange(lowerLimit: minY, upperLimit: maxY)
        
        object.constraints = [SKConstraint.positionX(rangeX, y: rangeY)]
        

        addChild(object)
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
    

    func addParticle(particle: SKEmitterNode, object: ObjectsModel){
        particle.position = object.position
        addChild(particle)
    }
    func circlularMove(object: SKNode, duration: Double) {
        let spin = SKAction.rotate(byAngle: CGFloat.pi * 2, duration: duration)
        let loop = SKAction.repeatForever(spin)
        
        object.run(loop)

    }
}



