//
//  AmplitudeViewModel.swift
//  SinestesiApp
//
//  Created by Luigj Gu on 07/04/26.
//

import AVFoundation
import Accelerate

enum Constants {
    // a. Amount of frequency bins to keep after performing the FFT
    static let sampleAmount: Int = 1
    // b. Reduce the number of plotted points
    // static let downsampleFactor = 8
    // c. Handle high spikes distortion in the chart
    static let magnitudeLimit: Float = 100
}

class AmplitudeViewModel {
    
    // 2. Shared instance of the class
    static let shared = AmplitudeViewModel()
    
    // 3. Provide access to the microphone stream
    private var audioEngine = AVAudioEngine()
    
    // 4. Store the results
    var fftMagnitudes = [Float](repeating: 0, count: Constants.sampleAmount)
    
    var allfftMagnitudes:[Float] = []
    
    // 5. Pick a subset of fftMagnitudes at regular intervals according to the downsampleFacto
    //    var downsampledMagnitudes: [Float] {
    //        fftMagnitudes.lazy.enumerated().compactMap { index, value in
    //            index.isMultiple(of: Constants.downsampleFactor) ? value : nil
    //        }
    //    }
    var isMonitoring = false
    // 1. The configuration parameter for the FFT
    private let bufferSize = 1024
    // 2. The FFT configuration
    private var fftSetup: OpaquePointer?
    
    private init() {}
    
    // The methods to be implemented
    func startMonitoring() async -> [Float]{
        // 1. Set up the input node from the audio engine
        let inputNode = audioEngine.inputNode
        // 2. Set up the input format from the audio engine
        let inputFormat = inputNode.inputFormat(forBus: 0)
        
        // 3. Set the FFT configuration
        fftSetup = vDSP_DFT_zop_CreateSetup(nil, UInt(self.bufferSize), .FORWARD)
        // Listen to microphone input
        let audioStream = AsyncStream<[Float]> { continuation in
            inputNode.removeTap(onBus: 0)
            inputNode.installTap(onBus: 0, bufferSize: UInt32(bufferSize), format: inputFormat) { @Sendable buffer, _ in
                // 1. Access the first audio channel
                let channelData = buffer.floatChannelData?[0]
                let frameCount = Int(buffer.frameLength)
                
                // 2. Convert it into a Float array
                let floatData = Array(UnsafeBufferPointer(start: channelData, count: frameCount))
                
                // 3. Yield into the stream
                continuation.yield(floatData)
            }
        }
        do {
            // 1. Start the audioEngine
            try audioEngine.start()
            // 2. Update the property to monitor the state of the audioEngine
            isMonitoring = true
        } catch {
            print("Error starting audio engine: \(error.localizedDescription)")
            return allfftMagnitudes
        }
        
        // 3. Retrieving the data from the audioStream
        for await floatData in audioStream {
            // 4. For each buffer, compute the FFT and store the results
            self.fftMagnitudes = await self.performFFT(data: floatData)
            allfftMagnitudes.append(contentsOf: fftMagnitudes)
           //print("\(allfftMagnitudes)")
        }
        return allfftMagnitudes
    }
    
    func stopMonitoring() {
        // 1. Stop the audioEngine
        audioEngine.stop()
        
        // 2. Remove the tap from the microphone input
        audioEngine.inputNode.removeTap(onBus: 0)
        
        // 3. Reset the fftMagnitudes array to all zeros, to clear the visualization
        fftMagnitudes = [Float](repeating: 0, count: Constants.sampleAmount)
        
        allfftMagnitudes = []
        // 4. Release the FFT setup free system memory
        if let setup = fftSetup {
            vDSP_DFT_DestroySetup(setup)
            fftSetup = nil
        }
        
        // 5. Update the audioEngine state property
        isMonitoring = false
    }
    
    func performFFT(data: [Float]) async -> [Float] {
        // Check the configuration
        guard let setup = fftSetup else {
            return [Float](repeating: 0, count: Constants.sampleAmount)
        }
        
        // 1. Copy of the audio samples as float
        var realIn = data
        // 2. The imaginary part
        var imagIn = [Float](repeating: 0, count: bufferSize)
        
        // 3. The transformed values of the real data
        var realOut = [Float](repeating: 0, count: bufferSize)
        // The transformed values of the imaginary data
        var imagOut = [Float](repeating: 0, count: bufferSize)
        // Property storing computed magnitudes
        var magnitudes = [Float](repeating: 0, count: Constants.sampleAmount)
        
        // 1. Nested loops to safely access all data
        realIn.withUnsafeMutableBufferPointer { realInPtr in
            imagIn.withUnsafeMutableBufferPointer { imagInPtr in
                realOut.withUnsafeMutableBufferPointer { realOutPtr in
                    imagOut.withUnsafeMutableBufferPointer { imagOutPtr in
                        // 2. Execute the Discrete Fourier Transform (DFT)
                        vDSP_DFT_Execute(setup, realInPtr.baseAddress!, imagInPtr.baseAddress!, realOutPtr.baseAddress!, imagOutPtr.baseAddress!)
                        
                        
                        // 3. Hold the DFT output
                        var complex = DSPSplitComplex(realp: realOutPtr.baseAddress!, imagp: imagOutPtr.baseAddress!)
                        // 4. Compute and save the magnitude of each frequency component
                        vDSP_zvabs(&complex, 1, &magnitudes, 1, UInt(Constants.sampleAmount))
                        
                    }
                }
            }
        }
        //print("\(magnitudes.map { min($0, Constants.magnitudeLimit) })")
        return magnitudes.map { min($0, Constants.magnitudeLimit) }
    }
    
    
}




