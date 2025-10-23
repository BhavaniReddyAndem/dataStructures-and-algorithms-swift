//
//  Print1toNandNto1.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/4/25.
//


func print1toNusingRecursion(_ current: Int, _ n: Int) -> Void {
    if current > n {
        return
    }
    print(current)
    print1toNusingRecursion(current+1, n)
}

let answers = print1toNusingRecursion(1, 10)
//print(answers)

func printNto1usingRecursion(_ current: Int, _ n: Int) -> Void {
    if current < 1 {
        return
    }
    print(current)
    printNto1usingRecursion(current-1, n)
}

let answersNto1 = printNto1usingRecursion(10, 1)
//print(answers)


