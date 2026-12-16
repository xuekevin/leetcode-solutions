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
func bstFromPreorder(_ preorder: [Int]) -> TreeNode? {
    var idx = 0
    // Contract: builds the subtree from preorder[idx...] using only values < bound
    func build(_ bound: Int) -> TreeNode? {
        if idx == preorder.count || preorder[idx] > bound { return nil }
        let root = TreeNode(preorder[idx])
        idx += 1
        root.left = build(root.val)      // left subtree: values < root
        root.right = build(bound)        // right subtree: values < the old bound
        return root
    }
    return build(Int.max)
}
}