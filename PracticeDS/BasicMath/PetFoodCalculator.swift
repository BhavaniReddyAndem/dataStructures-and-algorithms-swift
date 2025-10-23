//
//  PetFoodCalculator.swift
//  PracticeDS
//
//  Created by Bhavani Reddy Navure on 10/3/25.
//
import Foundation

import Foundation

struct Petty {
    let name: String
    let weight: Int
    let foodMultiplier: Int
    let type: String
}

func calculateDailyFood(pets: [Petty]) -> (
    individual: [(pet: String, food: Double)],
    total: Double,
    grouped: [String: Double]
) {
    
    print("pets Array: \(pets)")
    for (index, pet) in pets.enumerated() {
        print(index, pet)
    }
    // (index, pet, food)
    var rows: [(idx: Int, pet: Petty, food: Double)] =
        pets.enumerated().map { ($0.offset, $0.element, Double($0.element.weight * $0.element.foodMultiplier)) }

    print("Mapped: \(rows)")

    // Sort: food desc, then idx asc to preserve original order on ties
    rows.sort {
        if $0.food != $1.food { return $0.food > $1.food }
        return $0.idx < $1.idx
    }

    let total = rows.reduce(0.0) { $0 + $1.food }

    // group by type
    let grouped = rows.reduce(into: [String: Double]()) { dict, row in
        dict[row.pet.type, default: 0] += row.food
    }

    // Keep labels (pet, food) in the element type
    let individual: [(pet: String, food: Double)] = rows.map { (pet: $0.pet.name, food: $0.food) }
 
    return (individual: individual, total: total, grouped: grouped)
}
//if let nLine = readLine(), let n = Int(nLine.trimmingCharacters(in: .whitespacesAndNewlines)) {
//    var pets: [Pet] = []
//      
//    for _ in 0..<n {
//        if let line = readLine() {
//            let parts = line.split(separator: " ")
//            if parts.count <= 4,
//               let weight = Int(parts[1]),
//               let multiplier = Int(parts[2]) {
//                let pet = Pet(
//                    name: String(parts[0]),
//                    weight: weight,
//                    foodMultiplier: multiplier,
//                    type: String(parts[3])
//                )
//                pets.append(pet)
//            }
//        }
//    }
//    
//    let result = calculateDailyFood(pets: pets)
//    
//    // Individual
//    for item in result.individual {
//        print("\(item.pet) requires \(Int(item.food))")
//
//    }
//    
//    // Total
//    print("Total food required is equal to \(Int(result.total)) grams")
//    
//    // Grouped with keys + values
//    var groupOutput = "Group with totals in the brackets"
//    for (type, food) in result.grouped {
//        groupOutput += " \(type) \(Int(food))"
//    }
//    print(groupOutput)
//}
//
//
//
