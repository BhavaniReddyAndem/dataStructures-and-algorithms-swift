//
//  ReverseArray.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/6/25.
//

func reverseArray(_ arrA: [Int]) -> [Int] {
    var arrB = [Int]()
    for i in stride(from: arrA.count -   1 , through: 0, by: -1) {
        arrB.append(arrA[i])
    }
    return arrB
}
let arr = [1,2,3,4,5]
//print("reverse: \(reverseArray(arr))")


//two pointer method
func reverseArrayTwoPointer(_ arrA: [Int]) -> [Int] {
    var arrB = arrA
    var left = 0
    var right = arrA.count - 1
    while left < right {
        arrB.swapAt(left, right)
        left += 1
        right -= 1
    }
    
    return arrB
}
let array = [1,2,3,4,5]
//print("reverse: \(reverseArrayTwoPointer(array))")





//without built in swapAt
func swapValues<T>(_ a: inout T, _ b: inout T) {
    let temp = a
    a = b
    b = temp
}

func reverseArrayWithCustomSwap(_ arr: [Int]) -> [Int] {
    var arrA = arr
    var left = 0
    var right = arr.count - 1
    
    while left < right {
        //swapValues(&arrA[left], &arrA[right])
        //Both arrA[left] and arrA[right] are subscripts of the same array (arrA).
        //Swift doesn’t allow simultaneous inout access to the same variable — even at different indices — because it can’t prove they don’t overlap in memory.
        left += 1
        right -= 1
    }
    return arr
}

//print(reverseArrayWithCustomSwap([1, 2, 3, 4, 5]))
