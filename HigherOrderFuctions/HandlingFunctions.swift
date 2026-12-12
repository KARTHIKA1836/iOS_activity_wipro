// (a) Custom filter function without using built-in .filter
func myFilter(_ items: [Int], _ predicate: (Int) -> Bool) -> [Int] {
    var result: [Int] = []
    for item in items {
        if predicate(item) {
            result.append(item)
        }
    }
    return result
}

// (b) Function that applies a transformation function twice: f(f(value))
func applyTwice(_ value: Int, _ f: (Int) -> Int) -> Int {
    let firstPass = f(value)
    return f(firstPass)
}

// (c) Button class storing @escaping tap handler closures
class Button {
    private var handlers: [() -> Void] = []
    
    // Closure must be @escaping because it is stored in an array to run later
    func onTap(_ handler: @escaping () -> Void) {
        handlers.append(handler)
    }
    
    // Executes every stored tap handler in order
    func tap() {
        for handler in handlers {
            handler()
        }
    }
}

// --- Testing all three parts ---

// Test (a): Filter even numbers
let numbers = [1, 2, 3, 4, 5, 6]
let evens = myFilter(numbers) { $0 % 2 == 0 }
print("(a) Evens: \(evens)") // [2, 4, 6]

// Test (b): Double 5 twice -> (5 * 2) * 2 = 20
let doubledTwice = applyTwice(5) { $0 * 2 }
print("(b) Apply twice: \(doubledTwice)") // 20

// Test (c): Register multiple tap handlers and trigger tap()
let submitButton = Button()
submitButton.onTap { print("(c) Handler 1: Validating form...") }
submitButton.onTap { print("(c) Handler 2: Sending network request...") }

submitButton.tap()
