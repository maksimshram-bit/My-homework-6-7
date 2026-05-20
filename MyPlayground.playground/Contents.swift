import Foundation

//MARK: - point 1

typealias Student = (name: String, age: Int, grades: [String: Double], optionalSubject: Set<String>)

//MARK: - point 2

var students: [Student] = []

let student1: Student = (name: "John", age: 18, grades: ["Math": 4.5, "History": 3.0], optionalSubject: ["History"])

let student2: Student = (name: "Jane", age: 19, grades: ["Math": 5.0, "History": 4.0], optionalSubject: [])

let student3: Student = (name: "Bob", age: 20, grades: ["English": 3.5, "Chemistry": 4.0], optionalSubject: ["Biology"])

let student4: Student = (name: "Alice", age: 19, grades: ["Geography": 4.8, "Science": 4.2, "Information Technology": 3.9], optionalSubject: ["Physical Education"])

let student5: Student = (name: "Charlie", age: 18, grades: ["History": 4.7, "Chemistry": 4.3, "Physics": 4.6], optionalSubject: ["Foreign Languages"])

students.append(student1)
students.append(student2)
students.append(student3)
students.append(student4)
students.append(student5)

//MARK: - point 3

func calculateAverageGrade(student: Student) -> Double? {
    guard !student.grades.isEmpty else {
        return nil
    }
    let totalGrades = student.grades.values.reduce(0) { $0 + $1 }
    return totalGrades / Double(student.grades.count)
}

func findStudentsByAge(students: [Student], age: Int) -> [Student] {
    students.filter { $0.age == age }
}

func getTopStudents(students: [Student], top: Int) -> [(name: String, averageGrade: Double)] {
    return students
        .compactMap { student -> (name: String, averageGrade: Double)? in
            guard let average = calculateAverageGrade(student: student) else {
                return  nil
            }
            return (name: student.name, averageGrade: average)
        }
        .sorted { $0.averageGrade > $1.averageGrade }
        .prefix(top)
        .map { $0 }
}

func getUniqueOptionalSubjects(students: [Student]) -> Set<String> {
    return students.reduce(Set<String>()) {
        result, student in result.union(student.optionalSubject)
    }
}
 
//MARK: - point 4

for student in students {
    let averageGrade = calculateAverageGrade(student: student)
    if let average = averageGrade {
        print("Name: \(student.name), Age: \(student.age), Average grade: \(average), electives: \(student.optionalSubject)")
    } else {
        print("Name: \(student.name), Age: \(student.age), Average grade: no ratings, electives: \(student.optionalSubject)")
    }
}

let student20 = findStudentsByAge(students: students, age: 20)
for student in student20 {
    print("\(student.name), \(student.age) лет")
}

let topStudent = getTopStudents(students: students, top: 3)
for (index, topStudent) in topStudent.enumerated() {
    print("\(index + 1). \(topStudent.name), средняя оценка: \(String(topStudent.averageGrade))")
}

let uniqueSubject = getUniqueOptionalSubjects(students: students)
for subject in uniqueSubject {
    print("- \(subject)")
}


