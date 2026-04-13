//
//  LightViewModel.swift
//  SinestesiApp
//
//  Created by Emanuela Caetano on 07/04/26.
//

import Foundation
import UIKit
import AVFoundation

class LightViewModel: UIViewController, AVCaptureVideoDataOutputSampleBufferDelegate{
    let captureSession = AVCaptureSession()
    var luminosityArray: [Float] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        startCamera()
    }
    func startCamera(){
        
        // Create the capture session.
        captureSession.sessionPreset = .medium
        
        // Find the default audio device.
        guard let audioDevice = AVCaptureDevice.default(for: .video) else {
            print("erro captação")
            return
        }
        
        do {
            // Wrap the audio device in a capture device input.
            let audioInput = try AVCaptureDeviceInput(device: audioDevice)
            // If the input can be added, add it to the session.
            if captureSession.canAddInput(audioInput) {
                captureSession.addInput(audioInput)
                print("vulgo audio input captado corretamente: \(audioInput.device)")
                
            }
        } catch {
            print("erro adicionando captação")
        }

        // Create an AVCaptureVideoDataOutput
        let videoDataOutput = AVCaptureVideoDataOutput()
        
        // Set the desired video format and pixel buffer type
        videoDataOutput.videoSettings = [kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA]
        
        // Set the delegate for video data output
        videoDataOutput.setSampleBufferDelegate(self, queue: DispatchQueue.global(qos: .userInteractive))
        
        // Add the video data output to the session
        captureSession.addOutput(videoDataOutput)
        
        DispatchQueue.global(qos: .background).async {
            self.captureSession.startRunning()

        }
       
    }
    
     func captureOutput(_ captureOutput: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer , from connectio: AVCaptureConnection){
        captureSession.stopRunning()
        
        let rawMetadata = CMCopyDictionaryOfAttachments(allocator: nil, target: sampleBuffer, attachmentMode: kCMAttachmentMode_ShouldPropagate)
        let metadata = CFDictionaryCreateMutableCopy(nil, 0, rawMetadata) as NSMutableDictionary
        let exifData = metadata.value(forKey: "{Exif}") as? NSMutableDictionary
        
        let FNumber: Double = exifData?["FNumber"] as! Double
        let expousureTime: Double = exifData?["ExposureTime"] as! Double
        let ISOSpeedRatingArray = exifData!["ISOSpeedRatings"] as? NSArray
        let ISOSpeedRating: Double = ISOSpeedRatingArray![0] as! Double
        let CalibrationConstant: Double = 50
        
        let luminosity: Double = (CalibrationConstant * FNumber * FNumber) / (expousureTime * ISOSpeedRating)
         luminosityArray.append(Float(luminosity))

        print("luminosidade calculada: \(luminosity)")
        print("Luminosity array: ", luminosityArray)
         
        
    }
    

}
