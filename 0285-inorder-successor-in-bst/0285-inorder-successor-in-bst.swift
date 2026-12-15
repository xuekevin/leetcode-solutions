/**
 * Definition for a binary tree node.
 * public class TreeNode {
 *     public var val: Int
 *     public var left: TreeNode?
 *     public var right: TreeNode?
 *     public init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func inorderSuccessor(_ root: TreeNode?, _ p: TreeNode?) -> TreeNode? {
        guard let pNode = p else {
            return nil
        }

        var cur = root

        var result: TreeNode? = nil

        while let node = cur {
            if node.val > pNode.val {
                // current node may be the successor of p node
                result = node
                // move to node. left, to find smaller one
                cur = node.left
            } else {
                cur = node.right
            }
        }

        return result
    }
}