//
//  main.swift
//  Snake
//
//  Created by Даша on 25.09.2025.
//

import Foundation

let boardSize = 25
var board = [Int](repeating: 0, count: boardSize)
var used = [Int](repeating: 0, count: boardSize)

print("Board:")
/*for i in 0..<boardSize {
    board[i] = Int.random(in: -i..<boardSize - i)
    if used[i + board[i]] == 1 {
        board[i] = 0
    } else {
        used[i] = 1;
        used[i + board[i]] = 1;
    }
    
    if board[i] < 0 {
        print("\tSnake: \(i + 1) -> \(i + board[i] + 1)")
    }
    if board[i] > 0 {
        print("\tLadder: \(i + 1) -> \(i + board[i] + 1)")
    }
}*/
for _ in 0..<8 {
    let v = Int.random(in: 0..<boardSize), u = Int.random(in: 0..<boardSize)
    if v != u && used[v] == 0 && used[u] == 0 {
        if v < u {
            print("Ladder \(v) -> \(u)")
        } else {
            print("Snake \(v) -> \(u)")
        }
        used[v] = 1; used[u] = 1
    }
}

let playersCount = Int.random(in: 2...6)
var finished = 0
var pos = [Int](repeating: 0, count: playersCount)
print("Players: \(playersCount)")

while finished < playersCount {
    for i in 0..<playersCount {
        if pos[i] >= boardSize {
            continue
        }
        let diceRoll = Int.random(in: 1...6)
        print("Player \(i + 1) rolled \(diceRoll) moves to \(pos[i] + diceRoll + 1)")
        pos[i] += diceRoll;
        if pos[i] < boardSize {
            if board[pos[i]] < 0 {
                print("But it's a Snake, moves back to \(pos[i] + board[pos[i]])")
            }
            if board[pos[i]] > 0 {
                print("It's a Ladder, moves forward to \(pos[i] + board[pos[i]])")
            }
            pos[i] += board[pos[i]]
        } else {
            finished += 1
            print("Place \(finished) : \(i + 1)")
        }
    }
}


