class Solution {
    func maximumCandies(_ candies: [Int], _ k: Int) -> Int {
        var left = 0
        var maxCandies = 0

        for candy in candies {
            maxCandies = max(maxCandies, candy)
        }
        var right = maxCandies

        while left < right {
            let mid = left + (right - left + 1)/2

            var count = 0
            for item in candies {
                count += item / mid
            }
            if count >= k {
                left = mid
            } else {
                // count < k means 现在的太大，不够分
                right = mid - 1
            }
        }
        return left
    }
}