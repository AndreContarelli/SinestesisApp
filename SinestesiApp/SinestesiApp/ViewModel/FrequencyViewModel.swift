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
    
    private let bufferSize: Int = 1024
    private var fftSetup: FFTSetup?
    
    @Published var bassLevel: Float = 0.0
    @Published var midLevel: Float = 0.0
    @Published var trebleLevel: Float = 0.0
    
    private var sampleRate: Float = 44100.0
    
    func startAnalyzing() {
        AVAudioApplication.requestRecordPermission { granted in
            DispatchQueue.main.async {
                if granted {
                    self.setupAudioEngine()
                } else {
                    print("Microfone não permitido")
                }
            }
        }
    }
    
    private func setupAudioEngine() {
        inputNode = audioEngine.inputNode
        let format = inputNode!.outputFormat(forBus: 0)
        
        sampleRate = Float(format.sampleRate)
        
        fftSetup = vDSP_create_fftsetup(vDSP_Length(log2(Float(bufferSize))), FFTRadix(kFFTRadix2))
        
        inputNode?.removeTap(onBus: 0)
        
        inputNode?.installTap(onBus: 0, bufferSize: AVAudioFrameCount(bufferSize), format: format) { buffer, _ in
            self.performFFT(buffer: buffer)
        }
        
        do {
            try audioEngine.start()
        } catch {
            print("Erro ao iniciar audioEngine: \(error.localizedDescription)")
        }
    }
    
    func stopAnalyzing() {
        audioEngine.stop()
        inputNode?.removeTap(onBus: 0)
        
        //libera a memória do fft
        if let setup = fftSetup {
            vDSP_destroy_fftsetup(setup)
            fftSetup = nil
        }
    }
    
    //função que recebe o bloco de audio e extrai as frequências dele.
    private func performFFT(buffer: AVAudioPCMBuffer) {
        
        guard let channelData = buffer.floatChannelData?[0],
              let fftSetup = fftSetup else { return }
        
        let frameCount = Int(buffer.frameLength)
        
        //  cria um array para armazenar
        var window = [Float](repeating: 0, count: frameCount)
        
        // preenche o array com os valores da janela do ftt?
        vDSP_hann_window(&window, vDSP_Length(frameCount), Int32(vDSP_HANN_NORM))
        
        // array que armazena o sinal que já foi tratado
        var input = [Float](repeating: 0, count: frameCount)
        vDSP_vmul(channelData, 1, window, 1, &input, 1, vDSP_Length(frameCount))
        
        //  Preparar real/imag
        var real = input
        var imag = [Float](repeating: 0, count: frameCount)
        
        var splitComplex = DSPSplitComplex(realp: &real, imagp: &imag)
        
        //      FFT
        real.withUnsafeMutableBufferPointer { realPtr in
            imag.withUnsafeMutableBufferPointer { imagPtr in
                var complex = DSPSplitComplex(realp: realPtr.baseAddress!, imagp: imagPtr.baseAddress!)
                
                vDSP_fft_zip(fftSetup,
                             &complex,
                             1,
                             vDSP_Length(log2(Float(bufferSize))),
                             FFTDirection(FFT_FORWARD))
            }
        }
        
        //  Calcula a magnitude de cada frequencia
        var magnitudes = [Float](repeating: 0.0, count: frameCount / 2)
        
        magnitudes.withUnsafeMutableBufferPointer { magPtr in
            real.withUnsafeMutableBufferPointer { realPtr in
                imag.withUnsafeMutableBufferPointer { imagPtr in
                    var complex = DSPSplitComplex(realp: realPtr.baseAddress!, imagp: imagPtr.baseAddress!)
                    
                    vDSP_zvabs(&complex, 1, magPtr.baseAddress!, 1, vDSP_Length(frameCount / 2))
                }
            }
        }
        
        //  Converter bins → Hz e separar bandas
        
        let binFrequency = sampleRate / Float(bufferSize)
        
        var bass: Float = 0
        var mid: Float = 0
        var treble: Float = 0
        
        for i in 0..<magnitudes.count {
            let freq = Float(i) * binFrequency
            let mag = magnitudes[i]
            
            switch freq {
            case 20..<850:
                bass += mag
            case 850..<4000:
                mid += mag
            case 4000..<20000:
                treble += mag
            default:
                break
            }
        }
        
        DispatchQueue.main.async {
            self.bassLevel = bass
            self.midLevel = mid
            self.trebleLevel = treble
        }
    }
}


