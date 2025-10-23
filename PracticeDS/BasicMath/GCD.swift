//
//  GCD.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 9/25/25.
//

import Darwin.Mach
import Foundation

//BruteForce Approach
//we need to find factors first -> 20 % i = 0 && 15 % i == 0
//maintain a max tracker .. initilize with 0 if i > max then max = i

func gcd(_ n1: Int, _ n2: Int) -> Int {
    var max = 1
    let range = min(n1,n2)
    for i in 1...range {
        if n1 % i == 0 && n2 % i == 0 {
            if i > max {
                max = i
            }
        }
    }
    return max
}
//print("GCD of 9 and 12 is \(gcd(9,12))")


//Better
//Iterate from highest possible (min(n1,n2) to 1), this way when given numbers are very large we get the answer in min iterations even though time complexity remains same

func gcdBetter(_ n1: Int, _ n2: Int) -> Int {
    let range = min(n1,n2)
    for i in stride(from: range, through: 1, by: -1) {
        if n1 % i == 0 && n2 % i == 0 {
            return i
        }
    }
    return 1
}
//print("GCD of 9 and 12 is \(gcdBetter(9,12))")

//Optimal
//Euclidean algorithm - replace gcd(a,b) with gcd(b, a/b) until b==0
func gcdOptimal(_ n1: Int, _ n2: Int) -> Int {
    var x = n1
    var y = n2
    while(y != 0){
        let temp = y
        y = x % y
        x = temp
    }
    return x
    
}
//print("GCD of 9 and 12 is \(gcdOptimal(9,12))")


//import Darwin.Mach
//
//func reportMemory() -> UInt64 {
//    var info = mach_task_basic_info()
//    var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size) / 4
//
//    let result = withUnsafeMutablePointer(to: &info) {
//        $0.withMemoryRebound(to: integer_t.self, capacity: Int(count)) {
//            task_info(mach_task_self_,
//                      task_flavor_t(MACH_TASK_BASIC_INFO),
//                      $0,
//                      &count)
//        }
//    }
//
//    if result == KERN_SUCCESS {
//        return UInt64(info.resident_size) // bytes currently in RAM
//    } else {
//        return 0
//    }
//}
//
//
//// MARK: - Execution
//let before = reportMemory()
//let start = CFAbsoluteTimeGetCurrent()
//let result = gcd(9, 12)
//let end = CFAbsoluteTimeGetCurrent()
//let after = reportMemory()
//
//print("GCD of 9 and 12 is \(result)")
//
//print("Time: \((end - start) * 1000) ms")
//print("Space: \((after - before) / 1024) KB")
