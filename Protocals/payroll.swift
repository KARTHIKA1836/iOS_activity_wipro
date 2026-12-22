import Foundation

// 1. Define the Payable protocol (blueprint of required property and method)
protocol Payable {
    var name: String { get }
    func monthlyPay() -> Double
}

// 2. Protocol extension giving every conforming type a default payslip() method
extension Payable {
    func payslip() -> String {
        let formattedPay = String(format: "%.2f", monthlyPay())
        return "Payslip -> Name: \(name) | Monthly Pay: ₹\(formattedPay)"
    }
}

// 3. Conform FullTimeEmployee and Intern structs to Payable
struct FullTimeEmployee: Payable {
    let name: String
    let annualSalary: Double
    
    func monthlyPay() -> Double {
        return annualSalary / 12.0
    }
}

struct Intern: Payable {
    let name: String
    let monthlyStipend: Double
    
    func monthlyPay() -> Double {
        return monthlyStipend
    }
}

// 5. Third conforming type added without touching the loop below
struct Contractor: Payable {
    let name: String
    let hourlyRate: Double
    let hoursWorked: Double
    
    func monthlyPay() -> Double {
        return hourlyRate * hoursWorked
    }
}

// 4. Store different conforming types in a single [any Payable] array and print payslips
let payroll: [any Payable] = [
    FullTimeEmployee(name: "Asha", annualSalary: 960_000),
    Intern(name: "Ravi", monthlyStipend: 18_000),
    Contractor(name: "Meena", hourlyRate: 750, hoursWorked: 80)
]

for person in payroll {
    print(person.payslip())
}
