// 1. Define Student struct and initialize the array of six students
struct Student {
    let name: String
    let marks: Int
    let dept: String
}

let students = [
    Student(name: "Asha", marks: 82, dept: "IT"),
    Student(name: "Ravi", marks: 35, dept: "CSE"),
    Student(name: "Meena", marks: 91, dept: "IT"),
    Student(name: "Kiran", marks: 56, dept: "ECE"),
    Student(name: "Divya", marks: 67, dept: "CSE"),
    Student(name: "Arjun", marks: 40, dept: "IT")
]

// 2. Use filter to get students who passed (marks >= 40)
let passedStudents = students.filter { $0.marks >= 40 }
print("2. Passed Students count: \(passedStudents.count)")

// 3. Use map to get just the names (of passed students, or all students)
let passedNames = passedStudents.map { $0.name }
print("3. Passed Names: \(passedNames)") // ["Asha", "Meena", "Kiran", "Divya", "Arjun"]

// 4. Use map followed by reduce to calculate the class average
let totalMarks = students.map { $0.marks }.reduce(0, +)
let classAverage = Double(totalMarks) / Double(students.count)
print("4. Class Average: \(classAverage)") // 61.833333333333336

// 5. Use sorted to rank students by marks, highest first
let rankedStudents = students.sorted { $0.marks > $1.marks }
print("5. Ranked Students:")
for student in rankedStudents {
    print("   \(student.name): \(student.marks)")
}

// 6. Use Dictionary(grouping:by:) to group students by department
let studentsByDept = Dictionary(grouping: students, by: { $0.dept })
print("6. Grouped by Department:")
for (dept, members) in studentsByDept {
    print("   \(dept): \(members.map { $0.name })")
}

// 7. Rewrite the filter closure three times:
// Form A: Full explicit closure syntax
let fullFormPassed = students.filter({ (student: Student) -> Bool in
    return student.marks >= 40
})

// Form B: Shorthand argument syntax ($0) with trailing closure
let shorthandPassed = students.filter { $0.marks >= 40 }

// Form C: KeyPath syntax (\.property)
// Note: KeyPath filtering works directly on Bool properties. If Student has a computed
// Bool property (or using \.isEmpty on Strings), you can pass \Student.isPassed directly!
extension Student {
    var isPassed: Bool { marks >= 40 }
}
let keyPathPassed = students.filter(\.isPassed)

print("7. All 3 filter forms match: \(fullFormPassed.count == shorthandPassed.count && shorthandPassed.count == keyPathPassed.count)")
