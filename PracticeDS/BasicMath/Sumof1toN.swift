//
//  Untitled.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/5/25.
//

//Functional way
func sumOf1toNnumbers(_ n: Int) -> Int {

    if n == 0  {
        return 0
    }
   
    return n + sumOf1toNnumbers(n-1)
}

let result = sumOf1toNnumbers(10)
//print(result)


//parameterized way
func sumOf1toNnumbers(_ n: Int, _ sum: Int) -> Int {
    if n < 1{
       return sum
    }
    return sumOf1toNnumbers(n-1, sum+n)
}

let sumParameterized = sumOf1toNnumbers(10, 0)
//print(sum)

//using formula
func sumOf1toNnumbersUsingFormula(_ n: Int) -> Int {
    return n * (n + 1) / 2
}

let sumFormula = sumOf1toNnumbersUsingFormula(10)
//print(sumFormula)


func sumOf1toNnumbersUsingReduce(_ n: Int) -> Int {
    (1...n).reduce(0, +)
}

//print(sumOf1toNnumbersUsingReduce(10))
