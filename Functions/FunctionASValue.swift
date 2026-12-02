func makeMultiplier(_ factor: Int) -> (Int) -> Int {
    return { number in
        return number * factor
    }
}
let double = makeMultiplier(2)
let triple = makeMultiplier(3)
func apply(_ values: [Int], using transform: (Int) -> Int) -> [Int] {
    var result: [Int] = []
    for value in values {
        let transformedValue = transform(value)
        result.append(transformedValue)
    }
    
    return result
}
let numbers = [1, 2, 3, 4, 5]

let doubled = apply(numbers, using: double)
let tripled = apply(numbers, using: triple)
let squared = apply(numbers, using: { number in
    return number * number
})

print("Doubled: \(doubled)") // [2, 4, 6, 8, 10]
print("Tripled: \(tripled)") // [3, 6, 9, 12, 15]
print("Squared: \(squared)") // [1, 4, 9, 16, 25]
