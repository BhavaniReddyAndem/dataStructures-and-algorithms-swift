//
//  Untitled.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/24/25.
//

import Foundation

func countDigits(_ n: Int) -> Int {
    var num = n
    var count = 0
    repeat {
        num /= 10
        count += 1
        print(count)
    } while num != 0
    return count
}

let inputs = [0, 5, 123, 10000, 987654321]

//for input in inputs {
//    print("Digits in \(input): \(countDigits(input))")
//}
