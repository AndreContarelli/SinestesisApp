//
//  ObjectsModel.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 31/03/26.
//

import SpriteKit

class ObjectsModel: SKNode {
    
    let shape: SKShapeNode
    let shapeColor: UIColor
    let sizeObj: CGSize
    let initialPosition: CGPoint
    let isPulsing: Bool
    let isMoving: Bool
    let dx: CGFloat?
    let dy: CGFloat?
    let frequencyHigh: Bool
    let frequencyMedium: Bool
    let frequencyLow: Bool
    
    init(shape: SKShapeNode, shapeColor: UIColor, sizeObj: CGSize, initialPosition: CGPoint, isPulsing: Bool, isMoving: Bool, dx: CGFloat?, dy: CGFloat?, frequencyHigh: Bool, frequencyMedium: Bool, frequencyLow: Bool) {
        self.shape = shape
        self.shapeColor = shapeColor
        self.sizeObj = sizeObj
        self.initialPosition = initialPosition
        self.isPulsing = isPulsing
        self.isMoving = isMoving
        self.dx = dx
        self.dy = dy
        self.frequencyHigh = frequencyHigh
        self.frequencyMedium = frequencyMedium
        self.frequencyLow = frequencyLow
        super.init()
        setup()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
//    
    private func setup() {
        self.addChild(shape)
    }
    
}
