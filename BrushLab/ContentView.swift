import SwiftUI
import Playgrounds

struct ContentView: View {
    var body: some View { Button("Record Left") {
        let recording = MotionManager()
        recording.startRecording(side: .left)
        
    }
    }
}

#Preview wher{
    ContentView()
}

#Playground {
    _ = 1 + 2
}
