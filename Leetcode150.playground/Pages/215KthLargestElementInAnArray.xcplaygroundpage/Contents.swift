import Foundation

/*
 ## 215. Kth Largest Element in an Array
 https://leetcode.com/problems/kth-largest-element-in-an-array/description/?envType=study-plan-v2&envId=top-interview-150

 Given an integer array nums and an integer k, return the kth largest element in the array.

 Note that it is the kth largest element in the sorted order, not the kth distinct element.

 Can you solve it without sorting?

 Example 1:
 Input: nums = [3,2,1,5,6,4], k = 2
 Output: 5

 Example 2:
 Input: nums = [3,2,3,1,2,4,5,5,6], k = 4
 Output: 4
 */

func findKthLargest(_ nums: [Int], _ k: Int) -> Int {
    let nums = nums.sorted(by: >)
    return nums[k-1]
}

let result = findKthLargest([3,2,1,5,6,4], 2) // 5
print(result)

let result1 = findKthLargest([3,2,3,1,2,4,5,5,6], 4) // 4
print(result1)
