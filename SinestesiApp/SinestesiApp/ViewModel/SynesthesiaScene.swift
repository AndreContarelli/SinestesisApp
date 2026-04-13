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
    var audioList: [Float]
   
    var sensorsVM: SensorsViewModel
    var closeButton: SKShapeNode!
    
    init(size: CGSize, audioList: [Float]) {
        self.audioList = audioList
        print("audioList na SynestheseScene", audioList)
        self.sensorsVM = SensorsViewModel(audioList: audioList)
        super.init(size: size)
    }

    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func didMove(to view: SKView) {
        print("Nova cena criada")
        backgroundColor = UIColor(
            red: 0.1 + CGFloat(audioList[3]) * 0.2,
            green: 0.1 + CGFloat(audioList[3]) * 0.2,
            blue: 0.2 + CGFloat(audioList[3]) * 0.2,
            alpha: 1
        )
       
        createShape()
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        
        let location = touch.location(in: self)
        
        let distance = hypot(
            location.x - closeButton.position.x,
            location.y - closeButton.position.y
        )
        
        if distance <= 35 {
            openSaveSheet()
        }
    }
    
    func pulseObject(pulseUbject: SKNode, duration: Double ){
        
        let pulseUp = SKAction.scale(to: 5.0, duration: duration)
        let pulseDown = SKAction.scale(to: 2.0, duration: duration)
        let pulse = SKAction.sequence([pulseUp, pulseDown])
        let repeatPulse = SKAction.repeatForever(pulse)
        pulseUbject.run(repeatPulse)
    }
    
    func createShape() {
        removeAllChildren()
        setupCloseButton()
        let listObjs = sensorsVM.createObjects()
        for i in 0..<listObjs.count {
            
            listObjs[i].position = listObjs[i].initialPosition
            listObjs[i].shape.fillColor = listObjs[i].shapeColor
            listObjs[i].setScale(listObjs[i].scale)
            listObjs[i].alpha = listObjs[i].opacity
            addOptionObjct(object: listObjs[i])
            addSafeArea(object: listObjs[i])
            addChild(listObjs[i])
            
        }
//        print(listObjs[0])
        
    }
    
    func addSafeArea(object: ObjectsModel) {
        let safeFrame = self.frame
        
        // considerar o maior scale possível
        let maxScale: CGFloat = object.isPulsing ? 5.0 : object.scale
        
        let scaledWidth = (object.sizeObj.width * maxScale) / 2
        let scaledHeight = (object.sizeObj.height * maxScale) / 2

        let minX = safeFrame.minX + scaledWidth
        let maxX = safeFrame.maxX - scaledWidth
        let minY = safeFrame.minY + scaledHeight
        let maxY = safeFrame.maxY - scaledHeight
        
        // range da tela
        let rangeX = SKRange(lowerLimit: minX, upperLimit: maxX)
        let rangeY = SKRange(lowerLimit: minY, upperLimit: maxY)
        
        object.constraints = [SKConstraint.positionX(rangeX, y: rangeY)]
    }
    
    func addOptionObjct(object: ObjectsModel){
        
//        addParticle(particle: particle!, object: object)
        if object.frequencyValue == .frequencyHigh {
            linearMove(object: object, dx: object.dx ?? 0, dy: object.dy ?? 0, durationF: Double.random(in: 2.5...3.5) ,durationB: Double.random(in: 2.5...3.5))
            object.zPosition = 2
            object.shape.glowWidth = 5
            addParticle(object)
        }
        if object.frequencyValue == .frequencyMedium {
            circlularMove(object: object, duration: 2.0)
            object.shape.glowWidth = 5
            object.zPosition = 1
        }
        
        if object.frequencyValue == .frequencyLow {
            object.shape.glowWidth = 5
            object.zPosition = 0
        }
//        parabolicMove(object: object, duration: 2.0)
        
        if object.isPulsing{
            pulseObject(pulseUbject: object, duration: 1.0)
        }
    }
    
    func addParticle(_ object: ObjectsModel){
        if let particle = SKEmitterNode(fileNamed: "SquareParticle") {
            particle.position = .zero
            object.addChild(particle)
        }
    }
//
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
    
    func setupCloseButton() {
        closeButton = SKShapeNode(circleOfRadius: 35)
        closeButton.fillColor = .black
        closeButton.alpha = 0.5
        closeButton.zPosition = 10000

        closeButton.position = CGPoint(
            x: size.width - 50,
            y: size.height - 100
        )

        let label = SKLabelNode(text: "X")
        label.fontSize = 24
        label.verticalAlignmentMode = .center
        label.horizontalAlignmentMode = .center

        closeButton.addChild(label)

        addChild(closeButton)
    }
    
    func openSaveSheet() {
        guard let vc = getTopViewController() else { return }
        
        let saveVC = SaveSheetViewController(
            nameExp: "nome",
            frequencyHigh: audioList[2],
            frequencyMedium: audioList[1],
            frequencyLow: audioList[0],
            pcm: audioList[3],
            luminosity: audioList[4])
        
        
        saveVC.modalPresentationStyle = .pageSheet
        
        if let sheet = saveVC.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.selectedDetentIdentifier = .large
            sheet.prefersGrabberVisible = true
        }
        
        vc.present(saveVC, animated: true)
    }
    
    func getTopViewController() -> UIViewController? {
        guard let window = self.view?.window else { return nil }
        
        var top = window.rootViewController
        
        while let presented = top?.presentedViewController {
            top = presented
        }
        
        return top
    }
}
