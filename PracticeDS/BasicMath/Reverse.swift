//
//  Reverse.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/24/25.
//

func reverse(_ n: Int) -> Int {
    var num = n
    var reverseNum = 0
    repeat {
        let rem = num % 10
        reverseNum = reverseNum * 10 + rem
        num /= 10
    } while num != 0
    return reverseNum
}

//let inputForReverse = [0, 10400, 123, 10000, 987654321]
//
//for input in inputForReverse {
//    print("Digits in \(input): \(reverse(input))")
//}
