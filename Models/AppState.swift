//
//  AppState.swift
//  BrushLab
//
//  Created by Shawn Tribuce on 11/27/26.
//
import SwiftUI

enum BrushingState{
    case idle
    case preperation
    case brushing
    case mouthwash
    case completed

}

@Observable
class AppState {
    var currentScreen: BrushingState = .idle
    
}

struct RootView: View {
    @State private var screen = AppState()
    @State private var countdownNmbr = 3
    func updateView(nextstate: BrushingState) {
        screen.currentScreen = nextstate
    }
    // move the function above to appState
    
    var body: some View {
        switch screen.currentScreen {
            
        case .idle:
            VStack(alignment: .center) {
                Button("Start Brushing"){
                    updateView(nextstate: .preperation)
                }.buttonStyle(.borderedProminent).buttonBorderShape(.circle).tint(.blue)
            }
            
            
        case .preperation:
            VStack(alignment: .center){
                Text("\(countdownNmbr)").font(.title2)
            }.task{
                while !Task.isCancelled && countdownNmbr != 0 {
                    try?await Task.sleep(for: .seconds(1))
                    countdownNmbr -= 1
                }
                if  !Task.isCancelled {
                    updateView(nextstate: .brushing)
                    countdownNmbr = 3
                }
            }
            
        case .brushing:
            VStack(alignment: .center) {
                Button("Start Brushing"){
                    updateView(nextstate: .preperation)
                }.buttonStyle(.borderedProminent).buttonBorderShape(.circle).tint(.blue)
            }
        
        case .mouthwash:
            VStack(alignment: .center) {
                Button("Start Brushing"){
                    updateView(nextstate: .preperation)
                }.buttonStyle(.borderedProminent).buttonBorderShape(.circle).tint(.blue)
            }
        
        case .completed:
            VStack(alignment: .center) {
                Button("Start Brushing"){
                    updateView(nextstate: .preperation)
                }.buttonStyle(.borderedProminent).buttonBorderShape(.circle).tint(.blue)
            }
            
        }
        
        
    }
}
#Preview {
    RootView()
}
