class Solution {
    func minEatingSpeed(_ piles: [Int], _ h: Int) -> Int {
        var maxPile = 0
        for item in piles {
            maxPile = max(item, maxPile)
        }

        var left = 1
        var right = maxPile 

        while left <= right {
            let middle = left + (right - left) / 2

            var total = 0
            for item in piles {
              total += (item + middle - 1) / middle     // ⌈item / middle⌉
            }
            
            // speed is too fast, think to decrease the speed 
            if total <= h {
                right = middle - 1
            } else {
                left = middle + 1
            }
        }

        // left's left is all invalid, so left is first valid speed
        return left
    }
}