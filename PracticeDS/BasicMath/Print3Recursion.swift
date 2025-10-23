//
//  Print3Recursion.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/3/25.
//

var count = 0

func printThriceUsingRecursion() -> Void {
    if count == 3 {
        return
    }
    print("Bhavi")
    count += 1
    printThriceUsingRecursion()
}

let answer = printThriceUsingRecursion()
