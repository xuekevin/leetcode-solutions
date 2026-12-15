class Solution {
    func generateAbbreviations(_ word: String) -> [String] {
        var result = [String]()
        let wArr = Array(word)
  
        func helper(_ index: Int, _ path: String, _ count: Int) {
            if index == wArr.count {
                result.append(count > 0 ? path + String(count) : path)
                return
            }
            // ── 选择 1：变 ──
            helper(index + 1, path, count + 1)

            // ── 选择 2：不变 ──
            let written = path + (count > 0 ? String(count) : "") + String(wArr[index])
            helper(index + 1, written, 0)
        }

        helper(0, "", 0)
        return result
    }
}