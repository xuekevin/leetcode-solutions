class Solution {
    func getMaximumGold(_ grid: [[Int]]) -> Int {
        var grid = grid                          // 改副本，用它自己当 visited
        let m = grid.count, n = grid[0].count
        let dirs = [(0, 1), (0, -1), (1, 0), (-1, 0)]
        var result = 0

        func dfs(_ i: Int, _ j: Int, _ sum: Int) {
            let gold = grid[i][j]
            let total = sum + gold
            result = max(result, total)          // 每进一格就更新：哪里都可以停

            grid[i][j] = 0                       // 标记：改成 0 = 不能再走
            for (di, dj) in dirs {
                let r = i + di, c = j + dj
                if r >= 0, r < m, c >= 0, c < n, grid[r][c] > 0 {
                    dfs(r, c, total)
                }
            }
            grid[i][j] = gold                    // 撤销：还原金子
        }

        for i in 0..<m {
            for j in 0..<n where grid[i][j] > 0 {    // 只从有金子的格子出发
                dfs(i, j, 0)
            }
        }
        return result
    }
}