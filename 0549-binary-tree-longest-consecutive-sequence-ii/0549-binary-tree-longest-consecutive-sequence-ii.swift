class Solution {
    func longestConsecutive(_ root: TreeNode?) -> Int {
        var maxPath = 0

        // Contract: returns (inc, dec) = longest run going DOWN from node,
        // +1 each step / −1 each step, counted in nodes
        func helper(_ node: TreeNode?) -> (inc: Int, dec: Int) {
            guard let node = node else { return (inc: 0, dec: 0) }

            var inc = 1
            var dec = 1

            var children = [TreeNode]()
            if let left = node.left { children.append(left) }
            if let right = node.right { children.append(right) }

            for child in children {
                let childVal = helper(child)            // 1. ask the children first
                if child.val == node.val - 1 {
                    dec = max(dec, childVal.dec + 1)
                }
                if child.val == node.val + 1 {
                    inc = max(inc, childVal.inc + 1)
                }
            }

            maxPath = max(maxPath, dec + inc - 1)       // 2. bent path through node
            return (inc: inc, dec: dec)                 // 3. report up
        }

        _ = helper(root)
        return maxPath
    }
}