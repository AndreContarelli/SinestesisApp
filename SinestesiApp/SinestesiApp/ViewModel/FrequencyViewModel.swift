//
//  FrequencyViewModel.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 07/04/26.
//


import AVFoundation
import Accelerate
import Combine

class FrequencyViewModel: ObservableObject {
    private var audioEngine = AVAudioEngine()
    private var inputNode: AVAudioInputNode?
    private var bufferSize: AVAudioFrameCount = 1024
    
    var allFrequency:[[Float]] = [[],[],[]]
    
    @Published var bassLevel: Float = 0.0
    @Published var midLevel: Float = 0.0
    @Published var trebleLevel: Float = 0.0
    
    
    @Published var frequencyF: Float = 0.0
    @Published var timeF: Float = 0.0

    /// The number of samples per frame — the height of the spectrogram.
    static let sampleCount = 1024

    /// Determines the overlap between frames.
    static let hopCount = 512
    
    
    func startAnalyzing() {
        AVAudioApplication.requestRecordPermission {
            granted in
            DispatchQueue.main.async {
                if granted {
                    self.setupAudioEngine()
                } else {
                    print("Microphone not enabled")
                }
            }
        }
    }
    
    private func setupAudioEngine() {
        do {
            inputNode = audioEngine.inputNode
            let format = inputNode?.outputFormat(forBus: 0)
            
            inputNode?.removeTap(onBus: 0)
            inputNode?.installTap(onBus: 0, bufferSize: bufferSize, format: format) { buffer, _ in
                self.performFFT(buffer: buffer)
            }
            try audioEngine.start()
        } catch {
            print("erro ao start audio engine: \(error.localizedDescription)")
        }
    }
    
    func stopAnalyzing() {
        audioEngine.stop()
        inputNode?.removeTap(onBus: 0)
    }
    
    private func performFFT(buffer: AVAudioPCMBuffer) {
        guard let channelData = buffer.floatChannelData?[0] else { return }
        let frameLength = vDSP_Length(buffer.frameLength)
        
        var magnitudes = [Float](repeating: 0.0, count: Int(frameLength))
        vDSP_vabs(channelData, 1, &magnitudes, 1, frameLength)
        
        let bassRange = 0..<10
        let midRange = 10..<40
        let trebleRange = 40..<100
        
        let bassPower = bassRange.reduce(0.0){ $0 + magnitudes[$1]} / Float(bassRange.count)
        let midPower = midRange.reduce(0.0){ $0 + magnitudes[$1]} / Float(midRange.count)
        let treblePower = trebleRange.reduce(0.0){ $0 + magnitudes[$1]} / Float(trebleRange.count)
        
        
        DispatchQueue.main.async {
            self.bassLevel = bassPower
            self.midLevel = midPower
            self.trebleLevel = treblePower
        }
        
        allFrequency[0].append(bassLevel*10)
        allFrequency[1].append(midLevel*10)
        allFrequency[2].append(trebleLevel*10)
        
    }
    
}
