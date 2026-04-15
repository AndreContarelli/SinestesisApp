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
    
    var sensorsVM: SensorsViewModel
    var closeButton: SKShapeNode!
    var experience: ExperienceModel
    
    init(size: CGSize, experience: ExperienceModel){
        self.experience = experience
        self.sensorsVM = SensorsViewModel(audioList: [
            experience.frequencyLow,
            experience.frequencyMedium,
            experience.frequencyHigh,
            experience.pcm,
            experience.luminosity
        ])
        super.init(size: size)
    }
    
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    override func didMove(to view: SKView) {
        print("Nova cena criada")
        backgroundColor = UIColor(
            red: CGFloat(experience.pcm) * 0.2,
            green: CGFloat(experience.pcm) * 0.2,
            blue: CGFloat(experience.pcm) * 0.2,
            alpha: 1
        )
        
        
        createShape()
        addParticles()
        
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
        
        let glow = CGFloat(audioList[4])
        object.shape.glowWidth = glow / 2
        
        if object.frequencyValue == .frequencyHigh {
            
            linearMove(
                object: object,
                dx: object.dx ?? CGFloat.random(in: -80...80),
                dy: object.dy ?? CGFloat.random(in: -80...80),
                durationF: Double.random(in: 2.0...3.5),
                durationB: Double.random(in: 2.0...3.5)
            )
            
            object.zPosition = 2
            object.shape.glowWidth = CGFloat(experience.luminosity) * 20
            
            //            addParticle(object)
        }
        
        if object.frequencyValue == .frequencyMedium {
            circlularMove(object: object, duration: 2.0)
            object.zPosition = 1
            object.shape.glowWidth = glow / 5
        }
        
        if object.frequencyValue == .frequencyLow {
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
        
        moveF.timingMode = .easeInEaseOut
        moveB.timingMode = .easeInEaseOut
        
        let wait = SKAction.wait(forDuration: Double.random(in: 0.1...0.4))
        
        let sequence = SKAction.sequence([moveF, wait, moveB, wait])
        
        object.run(SKAction.repeatForever(sequence))
    }
    //
    
    
    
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
    
    
    func addParticles() {
        guard let particle = SKEmitterNode(fileNamed: "SquareParticle") else { return }
        
        particle.position = CGPoint(x: size.width / 2, y: size.height / 2)
        particle.particlePositionRange = CGVector(dx: size.width, dy: size.height)
        
        particle.particleBirthRate = CGFloat(experience.pcm) * 8
        
        particle.particleAlpha = 0.05 + CGFloat(experience.luminosity) * 0.1
        
        particle.particleScale = 0.15
        particle.particleScaleRange = 0.05
        
        particle.particleSpeed = 10
        particle.particleSpeedRange = 5
        
        particle.particleBlendMode = .alpha
        
        particle.zPosition = -10
        
        addChild(particle)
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
        //        guard let vc = getTopViewController() else { return }
        //
        //        let saveVC = SaveSheetViewController(
        //            nameExp: "nome",
        //            frequencyHigh: audioList[2],
        //            frequencyMedium: audioList[1],
        //            frequencyLow: audioList[0],
        //            pcm: audioList[3],
        //            luminosity: audioList[4])
        //
        if let nav = self.view?.window?.rootViewController as? UINavigationController {
            let nextVC = SaveSheetViewController(
                nameExp: experience.name,
                frequencyHigh: experience.frequencyHigh,
                frequencyMedium: experience.frequencyMedium,
                frequencyLow: experience.frequencyLow,
                pcm: experience.pcm,
                luminosity: experience.luminosity,
                latitude: experience.latitude,
                longitude: experience.longitude
            )
            
            nav.pushViewController(nextVC, animated: true) // 👈 FALTAVA ISSO
        }
        
        //        if let viewController = self.view?.window?.rootViewController {
        //            let saveSheet = SaveSheetViewController(nameExp: "nome",
        //                                                    frequencyHigh: audioList[2],
        //                                                    frequencyMedium: audioList[1],
        //                                                    frequencyLow: audioList[0],
        //                                                    pcm: audioList[3],
        //                                                    luminosity: audioList[4])
        ////            viewController.present(saveSheet, animated: true, completion: nil)
        //
        //
        //                navigationController?.pushViewController(sinestesiaScene, animated: true)
        //
        //        }
        
        
        //        saveVC.modalPresentationStyle = .pageSheet
        //
        //        if let sheet = saveVC.sheetPresentationController {
        //            sheet.detents = [.medium(), v.large()]
        //            sheet.selectedDetentIdentifier = .large
        //            sheet.prefersGrabberVisible = true
        //        }
        //
        //        vc.present(saveVC, animated: true)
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
