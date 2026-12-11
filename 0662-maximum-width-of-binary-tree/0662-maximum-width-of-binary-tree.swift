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
    func widthOfBinaryTree(_ root: TreeNode?) -> Int {
        guard let root = root else {
            return 0
        }
        
        var queue = [(TreeNode, Int)]()
        queue.append((root, 0))
        var front = 0
        var maxWidth = 0

        while front < queue.count {
            let levelSize = queue.count - front
            let first = queue[front].1
            let last = queue[front+levelSize-1].1
            maxWidth = max(maxWidth, last - first + 1)
            for _ in 0..<levelSize {
                let cur = queue[front]
                front += 1
                let node = cur.0
                let parentIndex = cur.1
                if let left = node.left {
                    // - first 是避免 index 过大，越界
                    queue.append((left, 2*(parentIndex - first) + 1))
                }
                if let right = node.right {
                    queue.append((right, 2*(parentIndex - first) + 2))
                }
            }
        }

        return maxWidth
    }
}