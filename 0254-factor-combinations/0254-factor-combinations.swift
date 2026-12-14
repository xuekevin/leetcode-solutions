class Solution {

    var result: [[Int]] = [[Int]]()
    func getFactors(_ n: Int) -> [[Int]] {
        if n < 4 { return [] } 
        let total = n
        func helper(_ start: Int, _ remaining: Int, _ path: inout [Int]) {
        if remaining == 1 && path.count > 1 {
            result.append(path)
            return
        }

        for i in start..<total {
            if i > remaining {
                return
            }
            if remaining % i != 0 {
                continue
            }
            path.append(i)
            helper(i, remaining / i, &path)
            path.removeLast()
        }
        }
        
        var path = [Int]()
        helper(2, total, &path)
        return result
    }


}