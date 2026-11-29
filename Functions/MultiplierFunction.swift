func makeMultiplier(_ factor: Int) -> (Int) -> Int {
    func multiply(number: Int) -> Int {
        return number * factor
    }
    return multiply
}

let double = makeMultiplier(2)
let triple = makeMultiplier(3)

print(double(5))
print(triple(5))