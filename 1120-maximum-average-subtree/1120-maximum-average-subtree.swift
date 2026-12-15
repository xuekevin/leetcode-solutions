/**
 * Definition for a binary tree node.
 * public class TreeNode {
 *     public var val: Int
 *     public var left: TreeNode?
 *     public var right: TreeNode?
 *     public init() { self.val = 0; self.left = nil; self.right = nil; }
 *     public init(_ val: Int) { self.val = val; self.left = nil; self.right = nil; }
 *     public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
 *         self.val = val
 *         self.left = left
 *         self.right = right
 *     }
 * }
 */
class Solution {
    func maximumAverageSubtree(_ root: TreeNode?) -> Double {
        var best = 0.0
        // Contract: returns (sum, count) of the subtree at node
        func dfs(_ node: TreeNode?) -> (sum: Int, count: Int) {
            guard let node = node else { return (sum: 0, count: 0) }
            let l = dfs(node.left)                       // 1. ask the children first
            let r = dfs(node.right)
            let sum = l.sum + r.sum + node.val
            let count = l.count + r.count + 1
            best = max(best, Double(sum) / Double(count))   // 2. this subtree's average
            return (sum: sum, count: count)                 // 3. report up
        }
        _ = dfs(root)
        return best
    }
}