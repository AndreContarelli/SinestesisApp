//
//  SpeechAudioViewController.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 07/04/26.
//



import UIKit


class SpeechAudioViewModel {
    
    let audioAnalyser = FrequencyViewModel()
    private var monitor = AmplitudeViewModel.shared
    var amplitude: [Float] = []
    var audioList: [Float] = [0,0,0,0]
  
    var timer: Timer?
    var runCount = 0
    
   
    
    @objc func buttonAction() {
       // print("botao pressionado")
        print("chamou")

        
        if monitor.isMonitoring {
            monitor.stopMonitoring()
            audioAnalyser.stopAnalyzing()
            timer?.invalidate()
        } else {
            audioAnalyser.startAnalyzing()
            timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(fireTimer), userInfo: nil, repeats: true)
            Task { await monitor.startMonitoring() }
        }
        
    }
   

    @objc func fireTimer() -> [Float] {
        print("Timer fired!")
        runCount += 1

        if runCount == 10{

           
            
            print("Stop!")
            amplitude = monitor.allfftMagnitudes
            monitor.stopMonitoring()
            audioAnalyser.stopAnalyzing()
            
            print("amplitude: \(amplitude)")

            
            //amplitude = [3]
            audioList[3] = media(variaveis: amplitude)
            
            //frequencyHigh = [2]
            audioList[2] = audioAnalyser.bassLevel/10
            //frequencyMedium = [1]
            audioList[1] = audioAnalyser.midLevel/10
            //frequencyLow = [0]
            audioList[0] = audioAnalyser.trebleLevel/10
            
            timer?.invalidate()
            print("amplitude: \(audioList[3])")
            print("frequencia baixa: \(audioList[2])")
            print("frequencia media: \(audioList[1])")
            print("frequencia alta: \(audioList[0])")
        }
        print("audioList SpeechAudioViewModel", audioList)
        return audioList
    }
    
    func media(variaveis: [Float]) -> Float{
        let somaVariavel = variaveis.reduce(0, { x, y in
            x + y
        })
        
        let media = somaVariavel/Float(variaveis.count)
        let mediaNormalize = (media * 10)
        
      
        return mediaNormalize
    }
    
   
   
    
}
