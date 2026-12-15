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
    func longestConsecutive(_ root: TreeNode?) -> Int {
        var maxPath = 0

        func helper(_ node: TreeNode?, _ count: Int, _ parentVal: Int?) {
            guard let node = node else {
                return
            }

            var newCount = count

            if let parentVal = parentVal {
                if node.val == parentVal + 1 {
                    newCount += 1
                } else {
                    newCount = 1
                }
            } else {
                newCount = 1
            }

            maxPath = max(maxPath, newCount)

            helper(node.left, newCount, node.val)
            helper(node.right, newCount, node.val)

        }

        helper(root, 0, nil)
        return maxPath
    }
}