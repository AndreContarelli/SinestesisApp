//
//  LoadingView.swift
//  SinestesiApp
//
//  Created by André Contarelli Lima on 14/04/26.
//

import UIKit
import Foundation

class LoadingView: UIViewController {
    let ball = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    let ball2 = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    let ball3 = {
       let ball = UIView()
        ball.layer.cornerRadius = ball.frame.width / 2
        ball.clipsToBounds = true
        return ball
    }()
    
    override func viewDidLoad() {
        setUpBalls()
    }
    
    func setUpBalls() {
        self.view.addSubview(ball)
        self.view.addSubview(ball2)
        self.view.addSubview(ball3)
        ball.backgroundColor = .yellowHot
        ball2.backgroundColor = .redHot
        ball3.backgroundColor = .blueHot
        
        ball.translatesAutoresizingMaskIntoConstraints = false
        ball2.translatesAutoresizingMaskIntoConstraints = false
        ball3.translatesAutoresizingMaskIntoConstraints = false
        
        ball.layer.cornerRadius = 5
        ball2.layer.cornerRadius = 5
        ball3.layer.cornerRadius = 5
        
        NSLayoutConstraint.activate([
            ball2.heightAnchor.constraint(equalToConstant: 10),
            ball2.widthAnchor.constraint(equalToConstant: 10),
            ball2.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            ball2.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            ball.heightAnchor.constraint(equalToConstant: 10),
            ball.widthAnchor.constraint(equalToConstant: 10),
            ball.centerXAnchor.constraint(equalTo: ball2.centerXAnchor, constant: -25),
            ball.centerYAnchor.constraint(equalTo:  view.centerYAnchor),
           
            ball3.heightAnchor.constraint(equalToConstant: 10),
            ball3.widthAnchor.constraint(equalToConstant: 10),
            ball3.centerXAnchor.constraint(equalTo: ball2.centerXAnchor, constant: 25),
            ball3.centerYAnchor.constraint(equalTo:  view.centerYAnchor),
        ])
        startPulsingAnimation(viewToPulse: [ball, ball2, ball3], duration: 0.5)
    }
    
    func startPulsingAnimation(viewToPulse: [UIView], duration: Double) {
        let singlePulseDuration = duration * 2
        let totalDuration = singlePulseDuration * Double(viewToPulse.count)
        
        for (index, forma) in viewToPulse.enumerated() {
            forma.transform = .identity

            let relativeStartTime = (Double(index) * singlePulseDuration) / totalDuration
            let relativePulseDuration = duration / totalDuration
            
            UIView.animateKeyframes(withDuration: totalDuration, delay: 0, options: [.repeat, .calculationModeLinear], animations: {
                UIView.addKeyframe(withRelativeStartTime: relativeStartTime,
                                   relativeDuration: relativePulseDuration) {
                    forma.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
                }
                UIView.addKeyframe(withRelativeStartTime: relativeStartTime + relativePulseDuration,
                                   relativeDuration: relativePulseDuration) {
                    forma.transform = .identity
                }
                
            }, completion: nil)
        }
    }

    

    
}

#Preview {
    let vc = LoadingView()
    vc
}
