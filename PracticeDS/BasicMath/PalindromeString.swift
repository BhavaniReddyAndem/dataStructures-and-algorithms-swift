//
//  PalindromeString.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/10/25.
//


func checkStringisPalindrome(_ s: String) -> Bool {
    var str = Array(s)
    
    var left = 0
    var right = str.count - 1
    while left < right {
        str.swapAt(left, right)
        left += 1
        right -= 1
    }
    if String(str) == s {
        return true
    } else {
        return false
    }
}

let givenString = "ABCCBA"
//print(checkStringisPalindrome(givenString))
