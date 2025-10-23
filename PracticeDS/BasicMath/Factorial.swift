//
//  File.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/5/25.
//

import Foundation
func factorialUsingRecursion(_ n: Int) -> Int{
    if n == 0  || n == 1 {
        return 1
    }
    
    return n * factorialUsingRecursion(n-1)
}

let factorialResult = factorialUsingRecursion(5)
//print(factorialResult)

func factorialUsingReduce(_ n: Int) -> Int {
    (1...n).reduce(1, *)
}

//print("\(factorialUsingReduce(5))")


func factorial(_ n: Int) -> Int {
    var result = 1
    for i in 1...max(1, n) { // max(1,n) in order to remove any non negative values
        result *= i
    }
    return result
}

//print(factorial(5))
