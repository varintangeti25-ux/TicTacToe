//
//  ContentView.swift
//  TicTacToe
//
//  Created by 64005899 on 2/16/26.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject var game = GameService()
    @State private var showGame = false
    
    var body: some View {
        VStack(spacing: 30) {
            
            Text("Tic Tac Toe")
                .font(.largeTitle)
                .bold()
            
            Button("Start Game") {
                game.reset()
                showGame = true
            }
            .font(.title2)
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .fullScreenCover(isPresented: $showGame) {
            GameView()
                .environmentObject(game)
        }
    }
}
