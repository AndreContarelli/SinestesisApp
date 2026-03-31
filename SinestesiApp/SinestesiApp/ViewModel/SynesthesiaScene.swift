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
    
    var dx: CGFloat = 0
    var dy: CGFloat = 0
    
    
    override func didMove(to view: SKView) {
        addCircle(shapeColor: .white)
        addSquare(shapeColor: .blue)
        circle.run(SKAction.move(by: CGVector(dx: 20, dy: 20), duration: 5))
        
        dx = CGFloat.random(in: 0...size.width)
        dy = CGFloat.random(in: 0...size.height)
        
        let moveF = SKAction.move(by: CGVector(dx: dx, dy: dy), duration: 2.0)
        let moveB = SKAction.move(by: CGVector(dx: -dx, dy: -dy), duration: 2.0)
        let moveBF = SKAction.sequence([moveF, moveB])
        let repeatM = SKAction.repeatForever(moveBF)
        square.run(repeatM)
    }
    
    
    func addCircle(shapeColor: UIColor){
        
        circle.name = "circle"
        circle.fillColor = shapeColor
        circle.position = CGPoint(x: size.width/2, y:size.height/2)
        
        
        
        
        addChild(circle)
        
    }
    
    func move(){
        
    }
    
    func addSquare(shapeColor: UIColor){
        
        square.fillColor = shapeColor
        square.position = CGPoint(x: size.width/2, y:size.height/2)
        addChild(square)
        
    }
}



