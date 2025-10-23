//
//  PrimeNumber.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/25/25.
//

//Brute Force
// if remainder == 0 append it to array
func prime(_ n: Int) -> Bool {
    var count = 0
    for i in 1...n {
        if (n%i == 0) {
            count += 1
        }
    }
    if count > 2 {
        return false
    } else {
        return true

    }
}

//print("Given 4 is a prime \(prime(4))")

//Optimal
// Same but run loop only till sqrt(num)
func primeOptimal(_ n: Int) -> Bool {
    var count = 0
    let range = Int(Double(n).squareRoot())
    for i in 1...range {
        if (n%i == 0) {
            count += 1
        }
    }
    if count > 2 {
        return false
    } else {
        return true

    }
}

//print("Given 13 is a prime \(prime(13))")



