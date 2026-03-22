import UIKit

//MARK: 1. Посчитать сумму положительных чисел в массиве

//[1,-4,7,12] -> 1 + 7 + 12 = 20

func sumOfPositives(_ array: [Int]) -> Int {
    var sum = 0
    
    for number in array {
        if number > 0 {
            sum += number
        }
    }
    
    return sum
}

func sumOfPositives1(_ array: [Int]) -> Int {
    array.filter { $0 > 0 }.reduce(0, +)
}

assert(sumOfPositives([1,-4,7,12]) == 20)

//MARK: 2. Посчитать произведение элементов в массиве

//[1, 2, 3, 4] -> 1 * 2 * 3 * 4 = 24
//[0, 1, 2, 3, 4] -> 0 * 1 * 2 * 3 * 4 = 0

func multiplyOfElements(_ array: [Int]) -> Int {
    for number in array {
        if number == 0 {
            return 0
        }
    }
    return array.reduce(1, *)
}

assert(multiplyOfElements([1, 2, 3, 4]) == 24)
assert(multiplyOfElements([0, 1, 2, 3, 4]) == 0)

//MARK: 3. Возвести каждый элементов в квадрат

//[1, 2, 3, 4, 5] -> [1, 4, 9, 16, 25]

func squareElements(_ array: inout [Int]) -> [Int] {
    for index in array.indices {
        array[index] = array[index] * array[index]
    }
    return array
}

func squareElements1(_ array: [Int]) -> [Int] {
    array.map { $0 * $0 }
}

assert(multiplyOfElements([1, 2, 3, 4]) == 24)

//MARK: 4. Посчитать сумму диапазона от 1 до num

//2 -> 3 (1 + 2)
//8 -> 36 (1 + 2 + 3 + 4 + 5 + 6 + 7 + 8)

func summation(_ num: Int) -> Int {
    var sum = 0
    for element in 1...num {
        sum += element
    }
    return sum
}

func summation1(_ num: Int) -> Int {
    (1...num).reduce(0, +)
}

assert(summation(2) == 3)
assert(summation(8) == 36)


//MARK: 5. Возвести каждый элемент массива в куб

//[1, 2, 3] -> [1, 8, 27]

func cube(_ array: Array<Int>) -> Array<Int> {
    var cubeArray: [Int] = []
    
    for element in array {
        cubeArray.append(Int(pow(Double(element), 3.0)))
    }
    return cubeArray
}

func cube1(_ array: [Int]) -> [Int] {
    array.map { $0 * $0 * $0 }
}

//MARK: 6. Инвертировать элементы массива

//[1,2,3,4,5] -> [-1,-2,-3,-4,-5]
//[1,-2,3,-4,5] -> [-1,2,-3,4,-5]
//[] -> []

func invert(_ array: [Int]) -> [Int] {
    guard !array.isEmpty else {
        return []
    }
    var invertedArray: [Int] = []
    
    for element in array {
        invertedArray.append(-element)
    }
    return invertedArray
    
}

func invert1(_ array: [Int]) -> [Int] {
    array.map { -$0 }
}

//MARK: 7. Найти минимальное число в массиве

//[34, 15, 88, 2] -> 2
//[34, -345, -1, 100] -> -345

func findSmallest(_ array: [Int]) -> Int {
    var min = Int.max
    
    for num in array {
        if num < min {
            min = num
        }
    }
    return min
}

func findSmallest1(_ array: [Int]) -> Int {
    array.min() ?? 0
}

//MARK: 8. Найти максимальное и минимальное число в массиве и вывести в кортеже

// [101, 5, 77, 505, 404] -> (5, 505)

func minMax(_ array: [Int]) -> (Int, Int) {
    var min = Int.max
    var max = Int.min
    
    for num in array {
        if num < min {
            min = num
        }
        if num > max {
            max = num
        }
    }
    return (min, max)
}

func minMax1(_ array: [Int]) -> (Int, Int) {
    (array.min() ?? 0, array.max() ?? 0)
}

//MARK: 9. Функция принимает количество и число и возвращает массив повторяющихся чисел

//4, 0 -> [0, 0, 0, 0]
//5, -1 -> [-1, -1, -1, -1, -1]

func repeatNumber(_ number: Int, count: Int) -> [Int] {
    var array: [Int] = []
    for _ in 0..<count {
        array.append(number)
    }
    return array
}

func repeatNumber1(_ number: Int, count: Int) -> [Int] {
    Array(repeating: number, count: count)
}

//MARK: 10. Сумма всех элементов по модулю

//[-1, 2, -3, 4, -5] → 1 + 2 + 3 + 4 + 5 → 15

func sumOfAbs(_ array: [Int]) -> Int {
    var sum = 0
    for element in array {
        sum += abs(element)
    }
    return sum
}

func sumOfAbs1(_ array: [Int]) -> Int {
    array.map { abs($0) }.reduce(0, +)
}

//MARK: 11. Подсчитать количество true в массиве

/***[true,  true,  true,  false,
 true,  true,  true,  true ,
 true,  false, true,  false,
 true,  false, false, true ,
 true,  true,  true,  true ,
 false, false, true,  true] -> 17***/

func countTrues(_ array: [Bool]) -> Int {
    var count = 0
    
    for value in array {
        if value {
            count += 1
        }
    }
    return count
}

func countTrues1(_ array: [Bool]) -> Int {
    array.filter { $0 }.count
}

//MARK: 12. Посчитать сумму от n до m

//1, 2 -> 3 (1 + 2)
//2, 8 -> 35 (2 + 3 + 4 + 5 + 6 + 7 + 8)

func summation(n: Int, m: Int) -> Int {
    var sum = 0
    
    for number in n...m {
        sum += number
    }
    return sum
}

func summation1(n: Int, m: Int) -> Int {
    (n...m).reduce(0, +)
}

//MARK: 13. Подсчитать среднюю оценку в массиве

//[1, 2, 3, 4, 5] → 3

func average(_ marks: [Int]) -> Int {
    var sum = 0
    for number in marks {
        sum += number
    }
    return Int((Double(sum) / Double(marks.count)).rounded())
}

func average1(_ marks: [Int]) -> Int {
    Int((Double(marks.reduce(0, +)) / Double(marks.count)).rounded())
}

//MARK: 14. Конвертировать число в последовательность из 1 и 0

//4 -> "1010".
//12 -> "101010101010"

func convert(num: Int) -> String {
    var str = ""
    for i in 1...num {
        if i % 2 == 0 {
            str.append("0")
        } else {
            str.append("1")
        }
    }
    return str
}

func convert1(num: Int) -> String {
    (1...num).map { $0.isMultiple(of: 2) ? "0" : "1" }.joined()
}

//MARK: 15. Посчитать количество пололожительных чисел и сумму отрицательных и вывести в кортеже

// [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, -11, -12, -13, -14, -15] → (10, -65)

func countOfPositivesSumOfNegatives(_ array: [Int]) -> (Int, Int) {
    var countOfPositivs = 0
    var sum = 0
    
    for number in array {
        if number >= 0 {
            countOfPositivs += 1
        } else {
            sum += number
        }
    }
    return (countOfPositivs, sum)
}

func countOfPositivesSumOfNegatives1(_ array: [Int]) -> (Int, Int) {
    (array.filter { $0 >= 0 }.count, array.filter { $0 < 0 }.reduce(0, +))
}

//MARK: 16. Реализовать функцию возведения в степень

//(3, 2) -> 9 ( = 3 * 3 )
//(2, 3) -> 8 ( = 2 * 2 * 2 )
//(10, 6) -> 1000000

func numberToPower(_ number: Int, _ power: Int) -> Int {
    var result = 1
    
    for _ in 1...power {
        result *= number
    }
    return result
}

func numberToPower1(_ number: Int, _ power: Int) -> Int {
    (0..<power).reduce(1) { result, _ in result * number }
}

//MARK: 17. Почистить массив от нечетных чисел

//[0,1] → [0]
//[0,1,2,3,4,5] → [0,2,4]

func noOdds(array: [Int]) -> [Int] {
    var newArray: [Int] = []
    
    for number in array {
        if number % 2 == 0 {
            newArray.append(number)
        }
    }
    return newArray
}

//(Усложненный вариант - удаление элементов из массива)
func noOdds(array: inout [Int]) -> [Int] {
    for index in (0..<array.count).reversed() {
        if array[index] % 2 != 0 {
            array.remove(at: index)
        }
    }
    return array
    //array.removeAll(where: {$0 % 2 != 0})
}

//MARK: 18. Найти сумму минимальных значений

//[ [ 1, 2, 3, 4, 5 ], [ 5, 6, 7, 8, 9 ], [ 20, 21, 34, 56, 100 ]] -> 1 + 5 + 20 = 26

func sumOfMinimums1(_ array: [[Int]]) -> Int {
    var sum = 0
    
    for subarray in array {
        var minValue = Int.max
        
        for num in subarray {
            if num < minValue {
                minValue = num
            }
        }
        
        sum += minValue
    }
    
    return sum
}

func sumOfMinimums(_ array: [[Int]]) -> Int {
    array.compactMap { $0.min() }.reduce(0, +)
}

//MARK: 19. Массив четной величены, первую половину массива суммировать, вторую половину умножить и вывести в кортеже

//[6, 5, 4, 3, 2, 1] -> (6 + 5 + 4, 3 * 2 * 1) -> (15, 6)

func sumMultiply(_ array: [Int]) -> (Int, Int) {
    let midIndex = array.count / 2
    let firstHalfSum = array[..<midIndex].reduce(0, +)
    let secondHalfProduct = array[midIndex..<array.count].reduce(1, *)
    return (firstHalfSum, secondHalfProduct)
}

func sumMultiply1(_ array: [Int]) -> (Int, Int) {
    let mid = array.count / 2
    return (
        array.prefix(mid).reduce(0, +),
        array.suffix(from: mid).reduce(1, *)
    )
}

assert(sumMultiply([6, 5, 4, 3, 2, 1]) == (15, 6))

//MARK: 20. Возвести в квадрат число если не берется корень или взять корень числа  и вернуть массив

//[4.0, 3.0, 9.0, 7.0, 2.0, 1.0] -> [2.0, 9.0, 3.0, 49.0, 4.0, 1.0]


func rootOrSquare(_ array: [Double]) -> [Double] {
    array.map{ $0.squareRoot().truncatingRemainder(dividingBy: 1) == 0.0 ? $0.squareRoot() : $0 * $0 }
}

func rootOrSquare1(_ array: [Double]) -> [Double] {
    var result: [Double] = []
    
    for num in array {
        let root = num.squareRoot()
        if root.truncatingRemainder(dividingBy: 1) == 0 {
            result.append(root)
        } else {
            result.append(num * num)
        }
    }
    
    return result
}

//MARK: 21. Возвести в квадрат число если не берется корень или взять корень числа  и вернуть массив

//[4,3,9,7,2,1] -> [2,9,3,49,4,1]

func rootOrSquare(_ array: [Int]) -> [Int] {
    array.map{ Double($0).squareRoot().truncatingRemainder(dividingBy: 1) == 0 ? Int(Double($0).squareRoot().rounded()) : $0 * $0 }
}

func rootOrSquare2(_ array: [Int]) -> [Int] {
    var result: [Int] = []
    
    for num in array {
        let root = Double(num).squareRoot()
        if root.truncatingRemainder(dividingBy: 1) == 0 {
            result.append(Int(root))
        } else {
            result.append(num * num)
        }
    }
    
    return result
}


//MARK: 22. Есть отсортированный массив. Найти индекс числа или если нет числа индекс где он должен быть

//target = 7
//[1, 2, 3, 4, 6, 8, 9] -> 5
//[1, 2, 7, 9] -> 2

func findIndex(_ array: [Int], target: Int) -> Int {
    var goalIndex: Int? = nil
    
    for (index, value) in array.enumerated() {
        if value >= target {
            goalIndex = index
            break
        }
    }
    return goalIndex ?? array.count
}

func findIndex1(_ array: [Int], target: Int) -> Int {
    array.firstIndex(where: { $0 >= target }) ?? array.count
}


//MARK: 23. Написать функцию которая умножает каждый элемент на индекс

//[1, 2, 3, 4] -> [1 * 0, 2 * 1, 3 * 2, 4 * 3] -> [0, 2, 6, 12]

func multiplyIndex(_ array: [Int]) -> [Int] {
    var multiplied: [Int] = []
    for (index, value) in array.enumerated() {
        multiplied.append(value * index)
    }
    return multiplied
}

func multiplyIndex1(_ array: [Int]) -> [Int] {
    array.enumerated().map { $0.element * $0.offset}
}

//MARK: 24. Написать функцию которая возводит каждый элемент в степень по счету

//[10, 2, 5, 1] -> [10 ^ 1, 2 ^ 2, 5 ^ 3, 1 ^ 4] -> [10, 4, 125, 1]

func multiplyPower(_ array: [Int]) -> [Int] {
    var multiplied: [Int] = []
    for (index, value) in array.enumerated() {
        multiplied.append(Int(pow(Double(value), Double(index + 1))))
    }
    return multiplied
}

func multiplyPower1(_ array: [Int]) -> [Int] {
    array.enumerated().map { Int(pow(Double($0.element), Double($0.offset + 1))) }
}

//MARK: 25. Написать функцию которая конвертирует строку в массив Character и добавляет индекс

//"abcd" -> ["a", "b", "c", "d"]

func convertToArray(_ string: String) -> Array<Character> {
    var array: [Character] = []
    
    for char in string {
        array.append(char)
    }
    
    return array
}

func convertToArray1(_ string: String) -> [Character] {
    Array(string)
}

//MARK: 26. Написать функцию которая конвертирует строку в массив Character и добавляет индекс

//"abcd" -> ["a0", "b1", "c2", "d3"]

func convertToArray(_ string: String) -> Array<String> {
    var array: [String] = []
    
    for (index, char) in string.enumerated() {
        array.append("\(char)\(index)")
    }
    
    return array
}

func convertToArray1(_ string: String) -> [String] {
    string.enumerated().map { "\($0.element)\($0.offset)" }
}

//MARK: 27. Удалить первый и последний элемент строки

//"place" -> "lac"

func removeFirstLast(_ string: String) -> String {
    var string = string
    string.removeFirst()
    string.removeLast()
    return string
}

func removeFirstLast1(_ string: String) -> String {
    String(string.dropFirst().dropLast())
}


//MARK: 28. Удалить элемент строки по-середине

//"place" -> "plce"

func removeCenter(_ string: String) -> String {
    let index = string.index(string.startIndex, offsetBy: string.count / 2)
    var string = string
    string.remove(at: index)
    return string
}

func removeCenter1(_ string: String) -> String {
    let middle = string.index(string.startIndex, offsetBy: string.count / 2)
    return String(string[..<middle] + string[string.index(after: middle)...])
}

//MARK: 29. Суммировать четные числа

//[4, 3, 1, 2, 5, 10, 6, 7, 9, 8]  -> 4 + 2 + 10 + 6 + 8 -> 30

func sumEvenNumbers(array: [Int]) -> Int {
    var sum = 0
    
    for number in array where number.isMultiple(of: 2) {
        sum += number
    }
    
    return sum
}

func sumEvenNumbers1(array: [Int]) -> Int {
    array.filter{ $0.isMultiple(of: 2) }.reduce(0, +)
}


//MARK: 30. Посчитать разницу между максимальным и минимальным

//[23, 3, 19, 21, 16] -> 20 (23 - 3)
//[1, 434, 555, 34, 112] -> 554 (555 - 1)

func differenceMaxMin(_ array: [Int]) -> Int {
    var minValue = Int.max
    var maxValue = Int.min
    
    for number in array {
        if number < minValue {
            minValue = number
        }
        if number > maxValue {
            maxValue = number
        }
    }
    return maxValue - minValue
}

func differenceMaxMin1(_ array: [Int]) -> Int {
    array.max()! - array.min()!
}

//MARK: 31. Дана последовательность, найти сколько пропущен 1 элемент найти его


//[1, 2, 3, 4, 5, 7] -> 6
// [1, 3] -> 2

func findMissing(_ array: [Int]) -> Int {
    for i in 0..<array.count - 1 {
        if array[i + 1] - array[i] != 1 {
            return array[i] + 1
        }
    }
    return 0
}

func findMissing1(_ array: [Int]) -> Int {
    array.indices.dropFirst().first(where: { array[$0] - array[$0 - 1] != 1 }).map { array[$0 - 1] + 1 } ?? 0
}

//MARK: 32. Дана последовательность, найти сколько пропущено между минимальным и максимальным элементом массива (contains)

//[4,6,8] -> 2 (5, 6)
//[1,2,3,4,6] -> 1 (5)
//[1,2,3] -> 0 ()

func consecutive(_ array: [Int]) -> Int {
    if array.count < 2 { return 0 }
    
    var count = 0
    
    for i in 0..<array.count - 1  {
        count += array[i + 1] - array[i] - 1
    }
    return count
}

func consecutive1(_ array: [Int]) -> Int {
    zip(array, array.dropFirst())
        .map { $1 - $0 - 1 }
        .reduce(0, +)
}

//MARK: 32. Вытащить максимальные элементы из массива в заданном количестве

//largest(3, [7,6,5,4,3,2,1]) -> [7,6,5]

func largest(_ count: Int, _ array: [Int]) -> [Int] {
    if count <= 0 || array.isEmpty { return [] }
    
    var temp = array
    var result: [Int] = []
    
    for _ in 0..<min(count, temp.count) {
        var maxIndex = 0
        
        for i in 1..<temp.count {
            if temp[i] > temp[maxIndex] {
                maxIndex = i
            }
        }
        
        result.append(temp[maxIndex])
        temp.remove(at: maxIndex)
    }
    
    return result
}

func largest1(_ count: Int, _ array: [Int]) -> [Int] {
    Array(array.sorted(by: >).prefix(count))
}

//MARK: 33. По какоми индексу вставить число в отсортированном массиве

//([1, 2, 3, 4, 7], 5) -> 4
//([1, 2, 3, 4, 7], 0) -> 0
//([1, 1, 2, 2, 2], 2) -> 2

func keepOrder(array: [Int], element: Int) -> Int {
    for (index, value) in array.enumerated() {
        if value >= element {
            return index
        }
    }
    return array.count
}

func keepOrder1(array: [Int], element: Int) -> Int {
    array.firstIndex { $0 >= element } ?? array.count
}

//MARK: 34. Порезать строку

//trim("He", 1) -> "H..."

func trim(_ string: String, _ num: Int) -> String {
    if string.count <= num {
        return string
    }
    
    var result = ""
    var count = 0
    
    for char in string {
        if count == num { break }
        result.append(char)
        count += 1
    }
    
    return result + "..."
}

func trim1(_ string: String, _ num: Int) -> String {
    if string.count <= num {
        return string
    }
    
    return String(string.prefix(num)) + "..."
}

//MARK: 35. Каждый элемент поделить на порядок в массиве и суммировать

//[3,4,6] -> ( 3 / 1 ) + ( 4 / 2 ) + ( 6 / 3 ) = 7

func add(array: [Int]) -> Int {
    var result = 0
    
    for (index, value) in array.enumerated() {
        result += value / (index + 1)
    }
    return result
}

func add1(array: [Int]) -> Int {
    array.enumerated().reduce(0) { $0 + $1.element / ($1.offset + 1) }
}


// MARK: 36. Найти минимальный элемент в массиве и удалить его из массива
/*
 [1,2,3,4,5] -> [2,3,4,5]
 [5,3,2,1,4] -> [5,3,2,4]
 [2,1,2,1,2,1] -> [2,2,2]
 [0,1,0,1,0] -> [1,1]
 */

func removeSmallest(_ array: [Int]) -> [Int] {
    var min = Int.max
    var arr: [Int] = []
    
    for num in array {
        if num < min {
            min = num
        }
    }
    
    for num in array where num != min {
        arr.append(num)
    }
    
    return arr
}

func removeSmallest1(_ array: [Int]) -> [Int] {
    guard let minValue = array.min() else { return [] }
    return array.filter { $0 != minValue }
}


//MARK: 37. Один массив прибавить ко второму массиву - все способы

//[1, 2, 3] + [4, 5] -> [1, 2, 3, 4, 5]

func sumArrays(lhs: [Int], rhs: [Int]) -> [Int] {
    lhs + rhs
}

func sumArrays1(lhs: [Int], rhs: [Int]) -> [Int] {
    var result = lhs
    result.append(contentsOf: rhs)
    return result
}

func sumArrays2(lhs: [Int], rhs: [Int]) -> [Int] {
    var result = lhs
    
    for num in rhs {
        result.append(num)
    }
    
    return result
}

func sumArrays3(lhs: [Int], rhs: [Int]) -> [Int] {
    var result = lhs
    
    rhs.forEach {
        result.append($0)
    }
    
    return result
}

func sumArrays4(lhs: [Int], rhs: [Int]) -> [Int] {
    rhs.reduce(into: lhs) { result, element in
        result.append(element)
    }
}


//MARK: 38. Суммировать каждый элемент массива по индексам

// [1, 2, 3] + [4, 5] -> [1+4, 2+5, 3+0] -> [5, 7, 3]

func sumElementsByIndex(lhs: [Int], rhs: [Int]) -> [Int] {
    let maxCount = max(lhs.count, rhs.count)
    var result: [Int] = []
    
    for i in 0..<maxCount {
        let left = i < lhs.count ? lhs[i] : 0
        let right = i < rhs.count ? rhs[i] : 0
        result.append(left + right)
    }
    
    return result
}

func sumElementsByIndex1(lhs: [Int], rhs: [Int]) -> [Int] {
    var result = zip(lhs, rhs).map { $0 + $1 }
    
    if lhs.count > rhs.count {
        result += lhs.dropFirst(rhs.count)
    } else {
        result += rhs.dropFirst(lhs.count)
    }
    
    return result
}

//MARK: 39. Вернуть первый непоследовательный элемент и его индекс

//[1, 2, 3, 4, 5, 7, 8, 9] -> (7, 5)

func firstNonConsequitive(array: [Int]) -> (Int, Int) {
    for i in 0..<array.count - 1 {
        if array[i + 1] - array[i] != 1 {
            return (array[i + 1], i + 1)
        }
    }
    return (-1, -1)
}

func firstNonConsecutive1(array: [Int]) -> (Int, Int) {
    guard let index = array.indices.dropFirst().first(where: {
        array[$0] - array[$0 - 1] != 1
    }) else {
        return (-1, -1)
    }
    
    return (array[index], index)
}

//MARK: 40. Проверить что массив монотонно убывающий

//[10, 9, 8, 7, 6, 6, 5] -> true
//[10, 9, 8, 8, 7, 9] -> false
//[10,10,10] -> true

func isIncreasing(array: [Int]) -> Bool {
    for i in 0..<(array.count - 1) {
        if array[i + 1] > array[i] {
            return false
        }
    }
    return true
}

func isDecreasing(array: [Int]) -> Bool {
    zip(array, array.dropFirst()).allSatisfy { $0 >= $1 }
}


//MARK: 41. Написать функцию которая принимает массив чисел и проверяет монотонный он или нет
/*
 [1,3,6,8] → true
 [6, 3, 2, 1] → true
 [5,5] → true
 [1, 2, 2, 5, 5, 7] → true
 [1, 2, 3, 3, 3, 1] → false
 [5, 4, 3, 2, 1, 2, 3] → false
 */

func isMonotone(_ array: [Int]) -> Bool {
    if array.count <= 1 { return true }
    
    var isIncreasing = true
    var isDecreasing = true
    
    for i in 0..<(array.count - 1) {
        if array[i] > array[i + 1] {
            isIncreasing = false
        }
        if array[i] < array[i + 1] {
            isDecreasing = false
        }
    }
    
    return isIncreasing || isDecreasing
}

func isMonotone1(_ array: [Int]) -> Bool {
    let isIncreasing = zip(array, array.dropFirst()).allSatisfy { $0 <= $1 }
    let isDecreasing = zip(array, array.dropFirst()).allSatisfy { $0 >= $1 }
    
    return isIncreasing || isDecreasing
}

//MARK: 42. Маскировать кредитную карту
/*
 "12345678" -> "****4678"
 "1234" -> "1234"
 "123456" -> "**3456"
 */

func masked(string: String) -> String {
    if string.count <= 4 {
        return string
    }
    
    var secretString = ""
    let characters = Array(string)
    
    for i in 0..<characters.count {
        if i < string.count - 4 {
            secretString.append("*")
        } else {
            secretString.append(characters[i])
        }
    }
    
    return secretString
}

func masked1(string: String) -> String {
    string.count  > 4 ? String(repeating: "*", count: string.count - 4) + string.suffix(4) : string
}

//MARK: 43. Сконвертироват значение типа Any в тип данных Int

func someToInt(_ value: Any) -> Int {

        if let value = value as? Int {
                return value
        }
        return 0
}

func someToInt1(_ value: Any) -> Int {
    value as? Int ?? 0
}

//MARK: 44. Написать фукнцию суммирования всех элементов массива неопределенных элементов (использовать интерполяцию или type casting)

//["1", 2, 3.5, Character(4)] -> 10.5


func sumOfValues(array: [Any]) -> Double {
    var sum: Double = 0
    
    for element in array {
        if let doubleValue = Double("\(element)") {
            sum += doubleValue
        }
    }
    return sum
}

func sumOfValues1(array: [Any]) -> Double {
    array.compactMap { Double("\($0)") }.reduce(0, +)
}

//MARK: 45. Удалить элементы по диапазону индексов (использовать метод removeSubrange(:))

//[1, 2, 3, 4, 5, 6, 7], 1...3 -> [1, 5, 6, 7]

func removeByIndexRange(array: [Int], range: ClosedRange<Int>) -> [Int] {
    var modifiedArray = array
    modifiedArray.removeSubrange(range)
    return modifiedArray
}

func removeByIndexRange1(array: [Int], range: ClosedRange<Int>) -> [Int] {
    array.enumerated().filter { !range.contains($0.offset) }.map { $0.element }
}

//MARK: 46. Найти все непоследовательные элементы в массиве

//[1, 2, 3, 4, 5, 7, 8, 9, 11] -> [7,11]

func findFirstNonConsecutive(array: [Int]) -> [Int] {
    var nonConsecutive: [Int] = []
    for i in 1..<array.count {
        if array[i] != array[i-1] + 1 {
            nonConsecutive.append(array[i])
        }
    }
    return nonConsecutive
}

func findNonConsecutive1(array: [Int]) -> [Int] {
    array.indices.dropFirst().filter { array[$0] != array[$0 - 1] + 1 }.map { array[$0] }
}

//MARK: 47. Дан массив цен , нужно найти самый дорогой продукт на котрый хватит хватил кеш

//13, [3, 10, 300, 15, 3] -> 10

func mostExpensive(cash: Int, products: [Int]) -> Int {
    var maxProduct = 0
    
    for product in products {
        if product <= cash && product > maxProduct {
            maxProduct = product
        }
    }
    
    return maxProduct
}

func mostExpensive1(cash: Int, products: [Int]) -> Int {
    products.filter { $0 <= cash }.max() ?? 0
}

//MARK: 48. Дан массив нужно сгруппировать в массив другого вида

// [1, 2, 2, 3, 3, 3] -> [[1], [2,2], [3, 3, 3]]

func groupElements(array: [Int]) -> [[Int]] {
    var result: [[Int]] = []
    
    for num in array {
        if let lastGroup = result.last, lastGroup.last == num {
            result[result.count - 1].append(num)
        } else {
            result.append([num])
        }
    }
    
    return result
}

func groupElements1(array: [Int]) -> [[Int]] {
    array.reduce(into: [[Int]]()) { result, num in
        if let last = result.last, last.last == num {
            result[result.count - 1].append(num)
        } else {
            result.append([num])
        }
    }
}

//MARK: 49. Проверить что массив является горой

//[1, 2, 3, 2, 1] -> true
//[1, 2, 3, 4, 5] -> false

func isValidMountain(array: [Int]) -> Bool {
    if array.count < 3 { return false }
    
    var i = 0
    
    while i + 1 < array.count && array[i] < array[i + 1] {
        i += 1
    }
    
    if i == 0 || i == array.count - 1 {
        return false
    }
    
    while i + 1 < array.count && array[i] > array[i + 1] {
        i += 1
    }
    
    return i == array.count - 1
}

//MARK: 50. Дано число N нужно вывести массив с O до N и от N до 0

//4 -> [0, 1, 2, 3, 4, 3, 2, 1, 0]

func thereAndBack(_ num: Int) -> [Int] {
    var result: [Int] = []
    
    for i in 0...num {
        result.append(i)
    }
    
    for i in stride(from: num - 1, through: 0, by: -1) {
        result.append(i)
    }
    
    return result
}

func thereAndBack1(_ num: Int) -> [Int] {
    Array(0...num) + Array(stride(from: num - 1, through: 0, by: -1))
}
