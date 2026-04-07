//
//  GameService.swift
//  TicTacToeUITests
//
//  Created by 64005899 on 2/18/26.
//


import SwiftUI

class GameService: ObservableObject {
    
    
    enum GamePiece: String {
        case X = "X"
        case O = "oscj"
    }
    
    struct Player {
        var gamePiece: GamePiece
        var name: String
        var isCurrent: Bool = false
        var moves: [Int] = []
    }
    
    // MARK: - Properties
    
    @Published var player1 = Player(gamePiece: .X, name: "Player 1", isCurrent: true)
    @Published var player2 = Player(gamePiece: .O, name: "Player 2")
    
    @Published var board: [GamePiece?] = Array(repeating: nil, count: 9)
    @Published var gameOver = false
    @Published var winner: String?
    
    var currentPlayer: Player {
        player1.isCurrent ? player1 : player2
    }
    
    var boardDisabled: Bool {
        gameOver
    }
    
    // MARK: - Game Logic
    
    func makeMove(at index: Int) {
        guard board[index] == nil else { return }
        guard !gameOver else { return }
        
        board[index] = currentPlayer.gamePiece
        
        if player1.isCurrent {
            player1.moves.append(index)
        } else {
            player2.moves.append(index)
        }
        
        if checkWin(for: currentPlayer) {
            winner = currentPlayer.name
            gameOver = true
            return
        }
        
        if !board.contains(nil) {
            winner = "Draw"
            gameOver = true
            return
        }
        
        player1.isCurrent.toggle()
        player2.isCurrent.toggle()
    }
    
    private func checkWin(for player: Player) -> Bool {
        let winPatterns: Set<Set<Int>> = [
            [0,1,2], [3,4,5], [6,7,8],
            [0,3,6], [1,4,7], [2,5,8],
            [0,4,8], [2,4,6]
        ]
        
        let playerMoves = Set(player.moves)
        
        for pattern in winPatterns {
            if pattern.isSubset(of: playerMoves) {
                return true
            }
        }
        return false
    }
    
    func reset() {
        board = Array(repeating: nil, count: 9)
        player1.moves.removeAll()
        player2.moves.removeAll()
        
        player1.isCurrent = true
        player2.isCurrent = false
        
        winner = nil
        gameOver = false
    }
}
