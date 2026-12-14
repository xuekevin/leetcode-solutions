class Solution {
    func countComponents(_ n: Int, _ edges: [[Int]]) -> Int {
        var graph = Array(repeating: [Int](), count: n)
        for e in edges {
            graph[e[0]].append(e[1])
            graph[e[1]].append(e[0])
        }
        var visited = Set<Int>()
        var count = 0

        func dfs(_ node: Int) {
            // 1. 标记 node
            visited.insert(node)
            // 2. 对每个邻居：没访问过就递归
            for neighbor in graph[node] {
                if !visited.contains(neighbor) {
                    dfs(neighbor)
                }
            }
        }

        for i in 0..<n {
            if !visited.contains(i) {
                count += 1
                dfs(i)
            }
        }
        return count
    }
}