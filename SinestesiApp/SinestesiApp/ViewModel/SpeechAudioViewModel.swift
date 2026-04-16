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
    let lightVM = LightViewModel()
    
    
    var amplitude: [Float] = []
    var audioList: [Float] = [0,0,0,0,0]
  
    var timer: Timer?
    var runCount = 0
    var cancelaTask: Task<Void,Never>?
    
    func stop(){
        cancelaTask?.cancel()
        timer?.invalidate()
        runCount = 0
        monitor.stopMonitoring()
        audioAnalyser.stopAnalyzing()
        
        
        
        print("pediu pra parar, parou!")
    }
    
        @objc func buttonAction() {
    
                stop()
                audioAnalyser.startAnalyzing()
                lightVM.startCamera()
                timer = Timer.scheduledTimer(timeInterval: 1.0, target: self, selector: #selector(fireTimer), userInfo: nil, repeats: true)
            self.cancelaTask = Task { await monitor.startMonitoring() }
            
    
        }
    
    
    @objc func fireTimer() -> [Float] {
        runCount += 1
        print(runCount)
        if runCount == 10{
            
            print("Stop!")
            amplitude = monitor.allfftMagnitudes
            monitor.stopMonitoring()
            audioAnalyser.stopAnalyzing()
            
            audioList[4] = mediaLight(value: lightVM.luminosityArray)
            
            //amplitude = [3]
            audioList[3] = media(variaveis: amplitude)
            
            //frequencyHigh = [2]
            audioList[2] = normalizeFreq(value: audioAnalyser.bassLevel)
            //frequencyMedium = [1]
            audioList[1] = normalizeFreq(value: audioAnalyser.midLevel)
            //frequencyLow = [0]
            audioList[0] = normalizeFreq(value: audioAnalyser.trebleLevel)
            
            timer?.invalidate()
            print("amplitude: \(audioList[3])")
            print("frequencia alta: \(audioList[2])")
            print("frequencia media: \(audioList[1])")
            print("frequencia baixa: \(audioList[0])")
            
            runCount = 0
        }
        
        return audioList
    }
    
    func media(variaveis: [Float]) -> Float{
        let somaVariavel = variaveis.reduce(0, { x, y in
            x + y
        })
        
        let media = somaVariavel/Float(variaveis.count)
        let mediaNormalize = min(media, 1.0)
      
        return mediaNormalize
    }
    
    func normalizeFreq(value: Float) -> Float {
        return min(value / 50.0, 1.0)
    }
    
    func mediaLight(value: [Float]) -> Float{
        let somaVariavel = value.reduce(0, { x, y in
            x + y
        })
        
        return somaVariavel / Float(value.count)
    }
    
}
