import Foundation
import CoreMotion

class MotionManager {
    let motionManager = CMMotionManager()
    var sessions: [RecordingSession] = []
    var session: RecordingSession?
    
    func exportRecordings() {
        var csv = "timestamp,pitch,roll,rotationX,rotationY,rotationZ,side\n"
        for session in sessions {
            for sample in session.record {
                let csv_row = "\(sample.timestamp),\(sample.pitch),\(sample.roll),\(sample.rotationX),\(sample.rotationY),\(sample.rotationZ),\(session.side.rawValue)\n"
                csv += csv_row
            }
        }
        let manager = FileManager.default
        let directories = manager.urls(for: .documentDirectory, in: .userDomainMask)
        var fileURL = directories[0].appendingPathComponent("recordings1.csv")
        var file_counter = 1
        while manager.fileExists(atPath: fileURL.path) {
            file_counter += 1
            let file_name = "recordings\(file_counter).csv"
            fileURL = directories[0].appendingPathComponent(file_name)
            }
        do {
            try csv.write(to: fileURL, atomically: true, encoding: .utf8)
        } catch {
            print("Unable to save recording! :( \(error)")
        }
       
    }
    func checkAvailability() -> Bool{
        return motionManager.isDeviceMotionAvailable
    }
    func configureSampling() {
        motionManager.deviceMotionUpdateInterval = 0.05
    }
    func checkRecording(side: RecordingSession.Side){
        if session == nil {startRecording(side: side)}
    }
    func startRecording(side: RecordingSession.Side) {
        if session == nil {
            session = RecordingSession(side: side)
            self.configureSampling()
            motionManager.startDeviceMotionUpdates(to: .main) {motion, error in
                if let motion = motion {
                    let sample = MotionSample(
                        timestamp: motion.timestamp,
                        pitch: motion.attitude.pitch,
                        roll: motion.attitude.roll,
                        rotationX: motion.rotationRate.x,
                        rotationY: motion.rotationRate.y,
                        rotationZ: motion.rotationRate.z,
                    )
                    self.session?.addSample(sample: sample)
                }
            }
        }
    }
    func stopRecording() {
        motionManager.stopDeviceMotionUpdates()
        saveRecording()
        session = nil
    }
    func saveRecording() {
        if let session = session {
            sessions.append(session)
        }
        
    }
}
//


//  MotionManager.swift
//  MyApp
//
//  Created by Shawn Tribuce on 11/8/26.
//

