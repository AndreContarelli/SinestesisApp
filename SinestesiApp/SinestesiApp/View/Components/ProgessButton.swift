//
//  ProgressButton.swift
//  SinestesiApp
//
//  Created by Emanuela Caetano on 10/04/26.
//

//será um botão com uma progressBar ao redor, que ao pressionar, irá realizar a animação e seguir o fluxo

import Foundation
import UIKit
import QuartzCore


class ProgressButton: UIView{
    @objc private var progressLayer = CAShapeLayer()
    private var tracklayer = CAShapeLayer()
    
    var onTap: (() -> Void)?
    var onTap2: (() -> Void)?
    
    let button = UIButton()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.configureProgressViewToBeCircular()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.configureProgressViewToBeCircular()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        let path = self.viewCGPath
        tracklayer.path = path
        progressLayer.path = path
        progressLayer.strokeEnd = 0.0
        
        button.center = CGPoint(x: bounds.midX, y: bounds.midY)
    }
    
    var setProgressColor: UIColor = UIColor.clear {
        didSet {
            progressLayer.strokeColor = setProgressColor.cgColor
        }
    }
    
    var setTrackColor: UIColor = UIColor.white {
        didSet {
            tracklayer.strokeColor = setTrackColor.cgColor
        }
    }
    
    //modificar o desenho
    private var viewCGPath: CGPath? {
        let path = UIBezierPath()
        
        let size: CGFloat = 65
        let midX = bounds.midX
        let midY = bounds.midY
        
        //let altura = bounds.width + 200
        //let cornerRadius: CGFloat = 10
        path.move(to: CGPoint(x: midX, y: midY - size))
        path.addLine(to: CGPoint(x: midX + size, y: midY))
        path.addLine(to: CGPoint(x: midX, y: midY + size))
        path.addLine(to: CGPoint(x: midX - size, y: midY))
        path.close()
        
        return path.cgPath
        
    }
//    private var viewCGPath: CGPath? {
//        let path = UIBezierPath()
//        let cornerRadius: CGFloat = 2
//        path.move(to: CGPoint(x: bounds.midX - 20, y: bounds.minY - 20))
//        path.addLine(to: CGPoint(x: bounds.maxX - cornerRadius , y: bounds.midY))
//        path.addLine(to: CGPoint(x: bounds.midX - 10, y: bounds.maxY - cornerRadius + 10))
//        path.addLine(to: CGPoint(x: bounds.minX + cornerRadius - 30, y: bounds.midY ))
//        path.close()
//
//        return path.cgPath
//
//    }
    
    
    // isso faz ela funcionar e o segundo endding precisa ser dinamico e animado
    private func configureProgressViewToBeCircular() {
        self.drawsView(using: tracklayer, startingPoint: 1.0, ending: 1.0)
        self.drawsView(using: progressLayer, startingPoint: 10.0, ending: 1.0)
        
        self.addButton()
    }
    
    private func drawsView(using shape: CAShapeLayer, startingPoint: CGFloat, ending: CGFloat) {
        self.backgroundColor = UIColor.clear
        self.layer.cornerRadius = self.frame.size.width/2.0
        
        shape.path = self.viewCGPath
        shape.fillColor = UIColor.clear.cgColor
        shape.strokeColor = setProgressColor.cgColor
        shape.lineWidth = startingPoint
        shape.strokeEnd = ending
        
        self.layer.addSublayer(shape)
    }
    
    func setProgressWithAnimation(duration: TimeInterval) {
        let animation = CABasicAnimation(keyPath: "strokeEnd")
        animation.duration = duration
        
        animation.fromValue = 0 //start animation at point 0
        animation.toValue = 1 //end animation at point specified
        animation.timingFunction = CAMediaTimingFunction(name: CAMediaTimingFunctionName.linear)
        //animation.strokeColor = UIColor.black.cgColor
        print("chegou aqui")
        progressLayer.strokeEnd = 0
        progressLayer.strokeColor = UIColor.yellowNeutro.cgColor
        progressLayer.add(animation, forKey: "animateCircle")
        
        
    }
    
    func stopAnimation() {
        progressLayer.removeAnimation(forKey: "animateCircle")
        progressLayer.strokeEnd = 0
    }
    
    @objc func teste(){
        print("é um botão")
    }
    
    @objc func didTap(){
        onTap?()
    }
    
    
    
    func addButton(){
        //let config = UIImage.SymbolConfiguration(pointSize: 60, weight: .bold, scale: .small)
        //let img = UIImage(systemName: "mic", withConfiguration: config)
        
        let buttonAcao = UIAction { _ in
            self.didTap()
        }
        
        //button.setImage(largeBoldDoc, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemPink
        //button.setImage(mic, for: .normal)
        //button.setTitle(String(mic), for: .normal)//mudar para sfSymbol
        button.backgroundColor = .clear
        button.titleLabel?.textAlignment = .center
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 14)
        //button.setImage(img, for: .normal)
        let micImage = UIImage(named: "mic")
        
        //micImage.frame = CGRect( width: 145, height: 145)
        button.setBackgroundImage(UIImage(named: "mic"), for: .normal)
        //button.contentMode = .scaleAspectFill
        button.tintColor = .white
        
        //let diamond = UIView()
        let diamond = UIView(frame: button.bounds)
        diamond.translatesAutoresizingMaskIntoConstraints = false
        diamond.isUserInteractionEnabled = false // button will handle touches
        // Handle it gracefully without force unwrapping
        button.insertSubview(diamond, at:0)
        
        if let imgTopo = button.imageView{
            button.bringSubviewToFront(imgTopo)
        }
        
        button.widthAnchor.constraint(equalToConstant: 100).isActive = true
        button.heightAnchor.constraint(equalToConstant: 100).isActive = true
        
        button.sendSubviewToBack(diamond)
        diamond.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi / 4))
        diamond.backgroundColor = .clear
        diamond.layer.cornerRadius = 23
        
        diamond.widthAnchor.constraint(equalTo: button.widthAnchor).isActive = true
        diamond.widthAnchor.constraint(equalTo: diamond.heightAnchor).isActive = true
        diamond.centerXAnchor.constraint(equalTo: button.centerXAnchor).isActive = true
        diamond.centerYAnchor.constraint(equalTo: button.centerYAnchor).isActive = true
        
        
        
        //button.addTarget(self, action: #selector(didTap), for: .touchDown)
        //didTap()
        //button.addAction(act, for: .touchUpInside)
        
//        button.addTarget(self, action: #selector(touchDownFunc), for: .touchDown)
//        button.addTarget(self, action: #selector(touchUp), for: [.touchUpInside, .touchUpOutside, .touchCancel])
        
        let press = UILongPressGestureRecognizer(target: self, action: #selector (pressFunc))
        press.minimumPressDuration = 0.1
        self.addGestureRecognizer(press)
        
        
        addSubview(button)
        
    }
    
    
    @objc func pressFunc(_ gesture: UILongPressGestureRecognizer){
        if gesture.state == .began{
            setProgressWithAnimation(duration: 10)
            onTap!()
        }else if gesture.state == .ended || gesture.state == .cancelled
        {
        stopAnimation()
        onTap2?()
        }
        
    }
    
    @objc func touchDownFunc() {
        
        //startAnimation()
        setProgressWithAnimation(duration: 10)
        didTap()
        onTap?()
    }
    @objc func touchUp() {
        stopAnimation()
        onTap2?()
    }
}

