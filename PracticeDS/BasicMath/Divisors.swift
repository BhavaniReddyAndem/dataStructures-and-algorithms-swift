//
//  Divisors.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/25/25.
//

//Brute Force
// if remainder == 0 append it to array (here loop happens from 1 to n/2)
func divisors(_ n: Int) -> [Int] {
    var divisorsList = [Int]()
    let range = n/2
    for i in 1...range {
        if (n%i == 0) {
            divisorsList.append(i)
        }
    }
    divisorsList.append(n)
    
    return divisorsList
}

//print("Divisors of 36 are \(divisors(36))")

//Optimal
//If i is divisor then n/i is also a divisor (This way loop happens only from 1 to sqrt(n))

func divisorsOptimal(_ n: Int) -> [Int] {
    var divisorsList = [Int]()
    let range = Int(Double(n).squareRoot())
    for i in 1...range {
        if (n%i == 0) {
            divisorsList.append(i)
            if(n/i != i) {
                divisorsList.append(n/i)
            }
        }
    }
    
    return divisorsList
}
//print("Divisors of 36 are \(divisorsOptimal(36))")
