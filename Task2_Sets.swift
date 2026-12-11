// Лабораторна робота №2 (Лекція №4) — Завдання №2
// Робота з множинами (Playground).
// Увага: множина невпорядкована, тому порядок виводу та «відстані» між елементами
// можуть відрізнятися між запусками.

// 1. Множина chSet із символів a, b, c, d
let chSet: Set<Character> = ["a", "b", "c", "d"]
print("1.  chSet: \(chSet)")

// 2. Mutable множина mChSet на основі chSet
var mChSet = chSet

// 3. Кількість елементів
print("3.  Кількість: \(mChSet.count)")                    // 4

// 4. Вставити "e"
mChSet.insert("e")
print("4.  \(mChSet)")

// 5. Відсортована версія mChSet (Set не має порядку, тому sorted() повертає масив)
let srtChSet = mChSet.sorted()
print("5.  srtChSet: \(srtChSet)")                          // ["a", "b", "c", "d", "e"]

// 6. Видалити "f" та вивести видалений символ
let removedF = mChSet.remove("f")
print("6.  Видалено: \(removedF.map { String($0) } ?? "nil (символу f немає в множині)")")

// 7. Видалити "d" за індексом та вивести рядкове представлення
if let indexD = mChSet.firstIndex(of: "d") {
    mChSet.remove(at: indexD)
}
print("7.  \(mChSet.description)")

// 8. Відстань між першим елементом та символом "a"
if let indexA = mChSet.firstIndex(of: "a") {
    let distance = mChSet.distance(from: mChSet.startIndex, to: indexA)
    print("8.  Відстань від першого елемента до 'a': \(distance)")
}

// 9. Вставити "a" (вже є в множині — вставки не буде)
let insertResult = mChSet.insert("a")
print("9.  inserted: \(insertResult.inserted), memberAfterInsert: \(insertResult.memberAfterInsert)")

// 10. aSet та bSet
let aSet: Set<AnyHashable> = ["One", "Two", "Three", 1, 2]
let bSet: Set<AnyHashable> = [1, 2, 3, "One", "Two"]

// 11. Спільні елементи
print("11. intersection: \(aSet.intersection(bSet))")            // One, Two, 1, 2

// 12. Унікальні елементи aSet відносно bSet і навпаки
print("12. aSet - bSet: \(aSet.subtracting(bSet))")              // Three
print("    bSet - aSet: \(bSet.subtracting(aSet))")              // 3

// 13. Не спільні елементи
print("13. symmetricDifference: \(aSet.symmetricDifference(bSet))")  // Three, 3

// 14. Об'єднання
print("14. union: \(aSet.union(bSet))")

// 15. xSet, ySet, zSet, x1Set
let xSet = Set(2...4)
let ySet = Set(1...6)
let zSet: Set = [3, 4, 2]
let x1Set: Set = [5, 6, 7]

// 16. Чи xSet ⊂ ySet і чи ySet ⊂ xSet
print("16. xSet ⊆ ySet: \(xSet.isSubset(of: ySet)), ySet ⊆ xSet: \(ySet.isSubset(of: xSet))")       // true, false

// 17. Чи xSet ⊇ ySet і чи ySet ⊇ xSet
print("17. xSet ⊇ ySet: \(xSet.isSuperset(of: ySet)), ySet ⊇ xSet: \(ySet.isSuperset(of: xSet))")   // false, true

// 18. Чи xSet == zSet
print("18. xSet == zSet: \(xSet == zSet)")                                // true

// 19. Чи xSet строго входить у zSet
print("19. xSet ⊂ zSet (strict): \(xSet.isStrictSubset(of: zSet))")      // false

// 20. Чи xSet строго містить zSet
print("20. xSet ⊃ zSet (strict): \(xSet.isStrictSuperset(of: zSet))")    // false

// Додатково: disjoint
print("    xSet та x1Set не перетинаються: \(xSet.isDisjoint(with: x1Set))")  // true
