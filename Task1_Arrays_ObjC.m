// Лабораторна робота №2 (Лекція №4) — Завдання №1 (Objective-C, «1 завдання на вибір»)
// Робота з масивами — Command Line Tool, main.m

#import <Foundation/Foundation.h>

static BOOL isPrime(NSInteger number) {
    if (number < 2) return NO;
    for (NSInteger d = 2; d * d <= number; d++) {
        if (number % d == 0) return NO;
    }
    return YES;
}

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        // 1. Перші 10 чисел Фібоначчі
        NSMutableArray<NSNumber *> *fib = [NSMutableArray arrayWithObjects:@0, @1, nil];
        while (fib.count < 10) {
            NSInteger next = fib[fib.count - 1].integerValue + fib[fib.count - 2].integerValue;
            [fib addObject:@(next)];
        }
        NSArray<NSNumber *> *fibArray = [fib copy];
        NSLog(@"1.  fibArray: %@", [fibArray componentsJoinedByString:@", "]);

        // 2. Обернений масив
        NSArray<NSNumber *> *revArray = fibArray.reverseObjectEnumerator.allObjects;
        NSLog(@"2.  revArray: %@", [revArray componentsJoinedByString:@", "]);

        // 3. Прості числа до 100
        NSMutableArray<NSNumber *> *primes = [NSMutableArray array];
        for (NSInteger i = 2; i <= 100; i++) {
            if (isPrime(i)) [primes addObject:@(i)];
        }
        NSArray<NSNumber *> *snglArray = [primes copy];
        NSLog(@"3.  snglArray: %@", [snglArray componentsJoinedByString:@", "]);

        // 4. Кількість
        NSLog(@"4.  Кількість: %lu", (unsigned long)snglArray.count);

        // 5. 10-й елемент
        NSLog(@"5.  10-й елемент: %@", snglArray[9]);

        // 6. Підмасив 15...20
        NSArray *sub = [snglArray subarrayWithRange:NSMakeRange(14, 6)];
        NSLog(@"6.  15...20: %@", [sub componentsJoinedByString:@", "]);

        // 7. 10 елементів, рівних 10-му елементу snglArray
        NSMutableArray *rpt = [NSMutableArray array];
        for (int i = 0; i < 10; i++) [rpt addObject:snglArray[9]];
        NSArray *rptArray = [rpt copy];
        NSLog(@"7.  rptArray: %@", [rptArray componentsJoinedByString:@", "]);

        // 8. Непарні числа 0...10 (аналог arrayLiteral — літерал масиву)
        NSMutableArray<NSNumber *> *oddArray = [@[@1, @3, @5, @7, @9] mutableCopy];
        NSLog(@"8.  oddArray: %@", [oddArray componentsJoinedByString:@", "]);

        // 9. Додати 11
        [oddArray addObject:@11];

        // 10. Додати 15, 17, 19 як підмасив
        [oddArray addObjectsFromArray:@[@15, @17, @19]];
        NSLog(@"10. %@", [oddArray componentsJoinedByString:@", "]);

        // 11. Вставити 13 між 11 та 15
        NSUInteger index15 = [oddArray indexOfObject:@15];
        if (index15 != NSNotFound) [oddArray insertObject:@13 atIndex:index15];
        NSLog(@"11. %@", [oddArray componentsJoinedByString:@", "]);

        // 12. Видалити з 5-го по 8-й (не включно)
        [oddArray removeObjectsInRange:NSMakeRange(4, 3)];
        NSLog(@"12. %@", [oddArray componentsJoinedByString:@", "]);

        // 13. Видалити останній та вивести
        NSNumber *last = oddArray.lastObject;
        [oddArray removeLastObject];
        NSLog(@"13. Видалено: %@, масив: %@", last, [oddArray componentsJoinedByString:@", "]);

        // 14. Замінити з 2-го до останнього на 2, 3, 4
        [oddArray replaceObjectsInRange:NSMakeRange(1, oddArray.count - 1) withObjectsFromArray:@[@2, @3, @4]];
        NSLog(@"14. %@", [oddArray componentsJoinedByString:@", "]);

        // 15. Видалити 3
        [oddArray removeObject:@3];
        NSLog(@"15. %@", [oddArray componentsJoinedByString:@", "]);

        // 16. Чи містить 3
        NSLog(@"16. contains 3: %@", [oddArray containsObject:@3] ? @"YES" : @"NO");

        // 17. Рядкове представлення
        NSLog(@"17. %@", oddArray.description);
    }
    return 0;
}
