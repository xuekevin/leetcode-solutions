class Solution {
    func generatePalindromes(_ s: String) -> [String] {
        // 1. 统计
        var count = [Character: Int]()
        for ch in s { count[ch, default: 0] += 1 }

        // 2. 奇数次的字母最多一个
        let odds = count.filter { $0.value % 2 == 1 }
        if odds.count > 1 { return [] }
        let mid = odds.first.map { String($0.key) } ?? ""

        // 3. 除以 2 → 每个字母还剩几对
        var pairs = [Character: Int]()
        for (ch, c) in count where c / 2 > 0 { pairs[ch] = c / 2 }
        let letters = Array(pairs.keys)
        let halfLen = s.count / 2

        // 4. 回溯拼左半边
        var result: [String] = []
        var path: [Character] = []

        func backtrack() {
            if path.count == halfLen {
                let half = String(path)
                result.append(half + mid + String(half.reversed()))
                return
            }
            for ch in letters where pairs[ch]! > 0 {
                pairs[ch]! -= 1          // 选
                path.append(ch)
                backtrack()
                path.removeLast()        // 撤销
                pairs[ch]! += 1
            }
        }

        backtrack()
        return result
    }
}