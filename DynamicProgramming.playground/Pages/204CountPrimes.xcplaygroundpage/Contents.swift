import Foundation

/*
 204. Count Primes
 https://leetcode.com/problems/count-primes/description/

 Given an integer n, return the number of prime numbers that are strictly less than n.

 Example 1:
 Input: n = 10
 Output: 4
 Explanation: There are 4 prime numbers less than 10, they are 2, 3, 5, 7.

 Example 2:
 Input: n = 0
 Output: 0

 Example 3:
 Input: n = 1
 Output: 0
 */

func countPrimes(_ n: Int) -> Int {
    var count = 0
    var dp = Array(repeating: true, count: n)
    var i = 2

    while i < n {
        if dp[i] == true {
            count += 1
            var j = i * 2
            while j < n {
                dp[j] = false
                j += i
            }
        }
        i += 1
    }
    return count
}

let result = countPrimes(10) // 4
print(result)

let result1 = countPrimes(0) // 0
print(result1)

let result2 = countPrimes(1) // 0
print(result2)
