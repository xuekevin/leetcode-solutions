class Solution {
    func singleNonDuplicate(_ nums: [Int]) -> Int {
        var left = 0
        var right = nums.count - 1

        while left < right {
            var middle = left + (right - left) / 2
            if middle % 2 != 0 {
                middle -= 1
            }

            if nums[middle] == nums[middle+1] {
                left = middle + 2
            } else {
                right = middle
            }
        }

        return nums[left]
    }
}