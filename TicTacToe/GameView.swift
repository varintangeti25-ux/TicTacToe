//
//  GameView.swift
//  TicTacToe
//
//  Created by 64005899 on 2/16/26.
//

import SwiftUI

struct GameView: View {
    
    @EnvironmentObject var game: GameService
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text(statusText)
                .font(.title)
                .bold()
            
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(0..<9) { index in
                    ZStack {
                        Rectangle()
                            .foregroundColor(.blue.opacity(0.3))
                            .frame(height: 100)
                        
                        Text(game.board[index]?.rawValue ?? "")
                            .font(.largeTitle)
                            .bold()
                    }
                    .onTapGesture {
                        game.makeMove(at: index)
                    }
                }
            }
            .disabled(game.boardDisabled)
            
            Button("Reset") {
                game.reset()
            }
            .padding()
            
        }
        .padding()
    }
    
    var statusText: String {
        if let winner = game.winner {
            if winner == "Draw" {
                return "It's a Draw!"
            } else {
                return "\(winner) Wins!"
            }
        } else {
            return "\(game.currentPlayer.name)'s Turn"
        }
    }
}
