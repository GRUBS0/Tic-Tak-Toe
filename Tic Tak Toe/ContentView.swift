//
//  ContentView.swift
//  Tic Tak Toe
//
//  Created by joseph phillips on 11/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var moves = Array(repeating: "", count: 9)
    @State private var xTurn = true
    @State private var gameOver = false
    @State private var winMessage = ""
    private let columns: [GridItem] = Array(repeating: GridItem(.fixed(120)), count: 3)
    var body: some View {
        VStack {
            Text("Tic Tac Toe")
                .font(.largeTitle)
                .bold()
            LazyVGrid(columns: columns, spacing: 15) {
                ForEach(0..<9) { index in
                    ZStack {
                        Color.blue
                        Color.white.opacity(moves[index] == "" ? 1 : 0)
                        Text(moves[index])
                            .font(.system(size: 60))
                            .bold()
                            .foregroundColor(.white)
                    }
                    .frame(width: 120, height: 120)
                    .cornerRadius(30)
                    .rotation3DEffect(.degrees(moves[index] == "" ? 180 : 0),
                                      axis: (x: 1, y: 0, z: 0))
                    .onTapGesture {
                        withAnimation {
                            if moves[index] == "" {
                                moves[index] = xTurn ? "X" : "O"
                                xTurn.toggle()
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .preferredColorScheme(.dark)
        // Alert for winner or tie
        .alert(isPresented: $gameOver) {
            Alert(
                title: Text(winMessage),
                message: Text("Play again?"),
                dismissButton: .default(Text("Play Again")) {
                    withAnimation {
                        moves = Array(repeating: "", count: 9)
                        gameOver = false
                    }
                }
            )
        }
        .onChange(of: moves) { _ in
            checkForWinner()
        }
    }
    private func checkForWinner() {
        let winningLines = [
            [0, 1, 2], [3, 4, 5], [6, 7, 8],
            [0, 3, 6], [1, 4, 7], [2, 5, 8],
            [0, 4, 8], [2, 4, 6]
        ]
        for line in winningLines {
            checkLine(a: line[0], b: line[1], c: line[2])
        }
        if !moves.contains("") && !gameOver {
            winMessage = "Cat's Game!"
            gameOver = true
        }
    }
    private func checkLine(a: Int, b: Int, c: Int) {
        if moves[a] != "" &&
            moves[a] == moves[b] &&
            moves[b] == moves[c] {
            winMessage = "\(moves[a]) is the winner!"
            gameOver = true
        }
    }
}
#Preview {
    ContentView()
}
