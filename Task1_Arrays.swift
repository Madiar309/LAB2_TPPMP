// Лабораторна робота №2 (Лекція №4) — Завдання №1
// Робота з масивами (Playground). Нумерація елементів у завданні — з 1.

// 1. Масив fibArray з десяти перших чисел Фібоначчі
let fibArray: [Int] = {
    var result = [0, 1]
    while result.count < 10 {
        result.append(result[result.count - 1] + result[result.count - 2])
    }
    return result
}()
print("1.  fibArray: \(fibArray)")                    // [0, 1, 1, 2, 3, 5, 8, 13, 21, 34]

// 2. revArray — елементи fibArray в оберненому порядку
let revArray = Array(fibArray.reversed())
print("2.  revArray: \(revArray)")

// 3. Масив простих чисел snglArray, що не перевищують 100
let snglArray: [Int] = (2...100).filter { number in
    var divisor = 2
    while divisor * divisor <= number {
        if number % divisor == 0 { return false }
        divisor += 1
    }
    return true
}
print("3.  snglArray: \(snglArray)")

// 4. Кількість елементів snglArray
print("4.  Кількість: \(snglArray.count)")            // 25

// 5. 10-й елемент snglArray
print("5.  10-й елемент: \(snglArray[9])")            // 29

// 6. Підмасив з 15-го по 20-й елементи
print("6.  15...20: \(Array(snglArray[14...19]))")    // [47, 53, 59, 61, 67, 71]

// 7. rptArray з 10 елементів, рівних 10-му елементу snglArray
let rptArray = Array(repeating: snglArray[9], count: 10)
print("7.  rptArray: \(rptArray)")

// 8. Масив непарних чисел від 0 до 10 через init(arrayLiteral:)
var oddArray = [Int](arrayLiteral: 1, 3, 5, 7, 9)
print("8.  oddArray: \(oddArray)")

// 9. Додати 11
oddArray.append(11)
print("9.  \(oddArray)")

// 10. Додати 15, 17, 19 як підмасив
oddArray.append(contentsOf: [15, 17, 19])
print("10. \(oddArray)")

// 11. Вставити 13 між 11 та 15
if let index15 = oddArray.firstIndex(of: 15) {
    oddArray.insert(13, at: index15)
}
print("11. \(oddArray)")                              // [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]

// 12. Видалити елементи з 5-го по 8-й (не включно)
oddArray.removeSubrange(4..<7)
print("12. \(oddArray)")                              // [1, 3, 5, 7, 15, 17, 19]

// 13. Видалити останній елемент та вивести його
let removedLast = oddArray.removeLast()
print("13. Видалено: \(removedLast), масив: \(oddArray)")

// 14. Замінити елементи з 2-го до останнього на [2, 3, 4]
oddArray.replaceSubrange(1..<oddArray.count, with: [2, 3, 4])
print("14. \(oddArray)")                              // [1, 2, 3, 4]

// 15. Видалити елемент, рівний 3
if let index3 = oddArray.firstIndex(of: 3) {
    oddArray.remove(at: index3)
}
print("15. \(oddArray)")                              // [1, 2, 4]

// 16. Чи міститься 3 у масиві
print("16. contains(3): \(oddArray.contains(3))")     // false

// 17. Рядкове представлення масиву
print("17. \(oddArray.description)")
