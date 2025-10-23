//
//  Untitled.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/25/25.
//


func palindrome(_ n: Int) -> Bool {
    var num = n
    var reverseNum = 0
    repeat {
        let rem = num % 10
        reverseNum = reverseNum * 10 + rem
        num /= 10
    } while num != 0
    if reverseNum == n {
        return true
    } else {
        return false
    }
}

//let inputForReverse = [0, 10400, 123, 10000, 987654321, 123321]
//
//for input in inputForReverse {
//    print(" \(input) is a palindrome: \(palindrome(input))")
//}
 
