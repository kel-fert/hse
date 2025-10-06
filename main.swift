//
//  main.swift
//  tic-tac-toe
//
//  Created by Даша on 06.10.2025.
//

import Foundation

func printBoard(board: [[Int]], boardSize: Int) {
    for i in 0..<boardSize {
        for j in 0..<boardSize {
            if board[i][j] == 1 {
                print(" O ", terminator:"")
            }
            if board[i][j] == 2 {
                print(" X ", terminator:"")
            }
            if board[i][j] == 0 {
                print(" . ", terminator:"")
            }
            if j < boardSize - 1 {
                print("|", terminator:"")
            }
        }
        print()
        if i < boardSize - 1 {
            for _ in 0..<boardSize {
                print("----", terminator: "")
            }
            print()
        }
    }
}

func checkWin(board: [[Int]], boardSize: Int, player: Int) -> Bool {
    for i in 0..<boardSize {
        var ok = 1
        for j in 0..<boardSize {
            if board[i][j] != player {
                ok = 0
                break
            }
        }
        if ok == 1 {
            return true
        }
    }
    for j in 0..<boardSize {
        var ok = 1
        for i in 0..<boardSize {
            if board[i][j] != player {
                ok = 0
                break
            }
        }
        if ok == 1 {
            return true
        }
    }
    
    var ok = 1
    for i in 0..<boardSize {
        if board[i][i] != player {
            ok = 0
        }
    }
    if ok == 1 {
        return true
    }
    ok = 1
    for i in 0..<boardSize {
        if board[i][boardSize - i - 1] != player {
            ok = 0
        }
    }
    if ok == 1 {
        return true
    }
    
    return false
}

func newGamePerson(boardSize: Int) {
    var board = [[Int]](), board1 = [Int](repeating: 0, count: boardSize)
    for _ in 0..<boardSize {
        board.append(board1)
    }
    
    var turn = 0
    while (turn < 9) {
        print()
        print("Current play table:")
        printBoard(board: board, boardSize: boardSize)
        print("Player \(turn % 2 + 1) turn")
        print("Type in row and collumn:")
        let array = readLine()?
            .split {$0 == " "}
            .map (String.init)
        if let rc = array {
            var r = 0, c = 0
            if let i = Int(rc[0]) {
                if i < 1 || boardSize < i {
                    print("Not correct input, try again")
                    continue
                } else {
                    r = i - 1
                }
            }
            if let i = Int(rc[1]) {
                if i < 1 || boardSize < i {
                    print("Not correct input, try again")
                    continue
                } else {
                    c = i - 1
                }
            }
            if board[r][c] != 0 {
                print("Not correct input, try again")
                continue
            }
            board[r][c] = turn % 2 + 1
        }
        
        if checkWin(board: board, boardSize: boardSize, player: turn % 2 + 1) {
            print("Player \(turn % 2 + 1) wins")
            return
        }
        turn += 1
    }
    print("It's a tie")
}

func onlyTurn(board: [[Int]], boardSize: Int) -> [Int] {
    for i in 0..<boardSize {
        var cnt = 0, any0 = -1
        for j in 0..<boardSize {
            if board[i][j] == 1 {
                cnt += 1
            }
            if board[i][j] == 0 {
                any0 = j
            }
        }
        if cnt == boardSize - 1 && any0 != -1 {
            return [i, any0]
        }
    }
    for j in 0..<boardSize {
        var cnt = 0, any0 = -1
        for i in 0..<boardSize {
            if board[i][j] == 1 {
                cnt += 1
            }
            if board[i][j] == 0 {
                any0 = i
            }
        }
        if cnt == boardSize - 1 && any0 != -1 {
            return [any0, j]
        }
    }
    
    var cnt = 0, any0 = -1
    for i in 0..<boardSize {
        if board[i][i] == 1 {
            cnt += 1
        }
        if (board[i][i] == 0) {
            any0 = i
        }
    }
    if (cnt == boardSize - 1 && any0 != -1) {
        return [any0, any0]
    }
    cnt = 0
    any0 = -1
    for i in 0..<boardSize {
        if board[i][boardSize - i - 1] == 1 {
            cnt += 1
        }
        if (board[i][boardSize - i - 1] == 0) {
            any0 = i
        }
    }
    if (cnt == boardSize - 1 && any0 != -1) {
        return [any0, boardSize - any0 - 1]
    }
    return [-1, -1]
}

func bestTurn(board: [[Int]], boardSize: Int,_ depth: Int) -> [Int] {
    let res = onlyTurn(board: board, boardSize: boardSize)
    if res != [-1, -1] {
        return res
    }
    if depth % 2 == 0 {
        var newBoard = board
        for i in 0..<boardSize {
            for j in 0..<boardSize {
                if board[i][j] == 0 {
                    newBoard[i][j] = 2
                    if checkWin(board: newBoard, boardSize: boardSize, player: 1) {
                        return [i, j]
                    }
                    newBoard[i][j] = 0
                }
            }
        }
        if depth == 4 {
            return [-1, -1]
        }
        for i in 0..<boardSize {
            for j in 0..<boardSize {
                if board[i][j] == 0 {
                    newBoard[i][j] = 2
                    if bestTurn(board: newBoard, boardSize: boardSize, depth + 1) == [-1, -1] {
                        return [i, j]
                    }
                    newBoard[i][j] = 0
                }
            }
        }
        if board[boardSize / 2][boardSize / 2] == 0 {
            return [boardSize / 2, boardSize / 2]
        }
        return [-1, -1]
    }
    
    var newBoard = board
    for i in 0..<boardSize {
        for j in 0..<boardSize {
            if board[i][j] == 0 {
                newBoard[i][j] = 1
                if checkWin(board: newBoard, boardSize: boardSize, player: 1) {
                    return [i, j]
                }
                newBoard[i][j] = 0
            }
        }
    }
    for i in 0..<boardSize {
        for j in 0..<boardSize {
            if board[i][j] == 0 {
                newBoard[i][j] = 1
                if bestTurn(board: newBoard, boardSize: boardSize, depth + 1) != [-1, -1] {
                    return [i, j]
                }
                newBoard[i][j] = 0
            }
        }
    }
    
    return [-1, -1]
}

func newGameComputer(boardSize: Int) {
    var board = [[Int]](), board1 = [Int](repeating: 0, count: boardSize)
    for _ in 0..<boardSize {
        board.append(board1)
    }
    
    var turn = 0
    while (turn < boardSize * boardSize) {
        if turn % 2 == 1 {
            print("It's computer's turn")
            var nxt = bestTurn(board: board, boardSize: boardSize, 0);
            if nxt == [-1, -1] {
                for i in 0..<boardSize {
                    for j in 0..<boardSize {
                        if board[i][j] == 0 {
                            nxt = [i, j]
                        }
                    }
                }
            }
            if board[nxt[0]][nxt[1]] != 0 {
                print("oi")
            }
            board[nxt[0]][nxt[1]] = 2;
            if checkWin(board: board, boardSize: boardSize, player: 2) {
                print("Computer wins")
                return
            }
        } else {
            print()
            print("Current play table:")
            printBoard(board: board, boardSize: boardSize)
            print("Your turn")
            print("Type in row and collumn:")
            let array = readLine()?
                .split {$0 == " "}
                .map (String.init)
            if let rc = array {
                var r = 0, c = 0
                if let i = Int(rc[0]) {
                    if i < 1 || boardSize < i {
                        print("Not correct input, try again")
                        continue
                    } else {
                        r = i - 1
                    }
                }
                if let i = Int(rc[1]) {
                    if i < 1 || boardSize < i {
                        print("Not correct input, try again")
                        continue
                    } else {
                        c = i - 1
                    }
                }
                if board[r][c] != 0 {
                    print("Not correct input, try again")
                    continue
                }
                board[r][c] = 1
            }
            
            printBoard(board: board, boardSize: boardSize)
            if checkWin(board: board, boardSize: boardSize, player: 1) {
                print("You win")
                return
            }
        }
        turn += 1
    }
    print("It's a tie")
}

while true {
    var boardSize = 0
    print("With what size of a board do you want to play (from 3 to 6)?")
    if let input = readLine() {
        if let n = Int(input) {
            boardSize = n
        }
    }
    
    print("Choose a gamemode: Person/Computer")
    if let type = readLine() {
        if type == "Person" {
            newGamePerson(boardSize: boardSize)
        }
        if type == "Computer" {
            newGameComputer(boardSize: boardSize)
        }
    }
    
    print("Start a new game?")
    if let s = readLine() {
        if s == "No" {
            break
        }
    }
}


/*
 
 X | X | X
 ----------
 X | X | X
 ----------
 X | X | X
 
*/

