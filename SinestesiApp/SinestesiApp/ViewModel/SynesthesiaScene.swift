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
        let object = ObjectsModel(shape: square, color: .red, size: CGSize(width: 40, height: 40), initialPosition: CGPoint(x: size.width/2, y:size.height/2), isPulsing: false, isMoving: false, dx: dx, dy: dy)
        object.name = "1"
        object.position = object.initialPosition
        addParticle(particle: particle!, object: object)
        addChild(object)
        
//        move(object: object.shape, dx: object.dx!, dy: object.dy!, durationF: 2.0, durationB: 2.0)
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
}



