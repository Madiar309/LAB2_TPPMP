// Лабораторна робота №2 (Лекція №4) — Завдання №3
// Робота зі словниками (Playground).
// Словник невпорядкований, тому порядок та «відстань» між парами можуть різнитися між запусками.

// 1. nDict: "1": "One" ... "5": "Five"
let nDict: [String: String] = ["1": "One", "2": "Two", "3": "Three", "4": "Four", "5": "Five"]
print("1.  nDict: \(nDict)")

// 2. Значення за ключем 3
print("2.  nDict[\"3\"] = \(nDict["3"] ?? "nil")")

// 3. Значення за індексом ключа 4
if let index4 = nDict.index(forKey: "4") {
    print("3.  За індексом ключа 4: \(nDict[index4].value)")
}

// 4. Mutable словник mNDict на основі nDict
var mNDict = nDict

// 5. Додати 6: Seven та 7: Six
mNDict["6"] = "Seven"
mNDict["7"] = "Six"
print("5.  \(mNDict)")

// 6. Оновити значення без subscript []: 6: Six, 7: Seven, 8: Eight
mNDict.updateValue("Six", forKey: "6")
mNDict.updateValue("Seven", forKey: "7")
mNDict.updateValue("Eight", forKey: "8")
print("6.  \(mNDict)")

// 7. Видалити елемент за ключем 5
mNDict.removeValue(forKey: "5")

// 8. Видалити елемент за індексом ключа 4
if let index4 = mNDict.index(forKey: "4") {
    mNDict.remove(at: index4)
}
print("8.  \(mNDict)")

// 9. Відстань між парами 1: One та 7: Seven
//    Dictionary — не двонаправлена колекція, distance(from:to:) працює лише вперед,
//    тому спочатку впорядковуємо індекси.
if let i1 = mNDict.index(forKey: "1"), let i7 = mNDict.index(forKey: "7") {
    let (from, to) = i1 < i7 ? (i1, i7) : (i7, i1)
    print("9.  Відстань між 1:One та 7:Seven: \(mNDict.distance(from: from, to: to))")
}

// 10. Масив усіх ключів
let mNDictKeys = Array(mNDict.keys)
print("10. Ключі: \(mNDictKeys)")

// 11. Масив усіх значень (у завданні опечатка — назва mNDictKeys повторюється)
let mNDictValues = Array(mNDict.values)
print("11. Значення: \(mNDictValues)")

// 12. Кількість елементів, ключів та значень
print("12. Елементів: \(mNDict.count), ключів: \(mNDict.keys.count), значень: \(mNDict.values.count)")

// 13. Рядкове представлення
print("13. \(mNDict.description)")
