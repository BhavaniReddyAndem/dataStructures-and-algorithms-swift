//
//  Armstrong.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/25/25.
//

//Optimal Approach
//First get the individual digits in number --> divide by 10
// Do remainder cube and add it to sum finally equate if sum == n
import Foundation

func armstrong(_ n: Int) -> Bool {
    var num = n
    var sum = 0
    let count = String(n).count
    while num != 0 {
        let rem = num % 10
        sum += Int(pow(Double(rem), Double(count)))
        num = num / 10
    }
    if sum == n {
        return true
    } else {
        return false
    }
}

//print("153 is an armstrong Number : \(armstrong(371))")
