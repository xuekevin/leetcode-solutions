class Solution {
    func getFactors(_ n: Int) -> [[Int]] {
        var result: [[Int]] = []
        var path: [Int] = []

        func helper(_ start: Int, _ remaining: Int) {
            var i = start
            while i * i <= remaining {
                if remaining % i == 0 {
                    path.append(i)
                    result.append(path + [remaining / i])
                    helper(i, remaining / i)
                    path.removeLast()
                }
                i += 1
            }
        }

        helper(2, n)
        return result
    }
}