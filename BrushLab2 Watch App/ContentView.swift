import SwiftUI

struct ContentView: View {
    @State private var secondsRemaining = 30
    @State private var timer_on = false
    @State private var statusView = "Inactive"
    let recording = MotionManager()
    func startTimer() {
        if timer_on == false {
            timer_on = true
     
            Timer.scheduledTimer(withTimeInterval: 1, repeats:true) {timer in
                if secondsRemaining != 1 {secondsRemaining -= 1}
                else {timer.invalidate()
                    recording.stopRecording()
                    secondsRemaining = 30
                    timer_on = false
                    statusView = "Inactive"
                }
            }
        } else { print("Timer started")}
    }
    var body: some View {
        VStack{
            Text("Status: \(statusView) \n")
            Text("\n")
            Text("T-\(secondsRemaining)")
            Text("\n")
            
            Button("Record Left") {
                if timer_on == false {
                    statusView = "Active"
                    recording.startRecording(side: .left)
                    startTimer()
                } else {statusView = "Timer started"; Timer.scheduledTimer(withTimeInterval: 2, repeats:true) {timer in statusView = "Active"}
                }
            }
            
            Button("Record Right") {
                if timer_on == false {
                    statusView = "Active"
                    recording.startRecording(side: .right)
                    startTimer()
                } else {statusView = "Timer started"; Timer.scheduledTimer(withTimeInterval: 2, repeats:true) {timer in statusView = "Active"}
                }
                
            }
            
            Button("Export csv") {
                if timer_on == false {
                    recording.exportRecordings()
                } else {statusView = "Timer started"; Timer.scheduledTimer(withTimeInterval: 2, repeats:true) {timer in statusView = "Active"}
                }
            }
        }
    }
}
#Preview {
    ContentView()
}


