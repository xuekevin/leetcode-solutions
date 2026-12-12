class Solution {
func wallsAndGates(_ rooms: inout [[Int]]) {
    let m = rooms.count, n = rooms[0].count
    let INF = 2147483647
    var queue: [(Int, Int)] = []
    for r in 0..<m {
        for c in 0..<n where rooms[r][c] == 0 {
            queue.append((r, c))                     // multi-source: all gates
        }
    }
    var front = 0
    let dirs = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    while front < queue.count {
        let (r, c) = queue[front]; front += 1
        for (dr, dc) in dirs {
            let nr = r + dr, nc = c + dc
            if nr < 0 || nr >= m || nc < 0 || nc >= n || rooms[nr][nc] != INF { continue }
            rooms[nr][nc] = rooms[r][c] + 1          // fill = visited
            queue.append((nr, nc))
        }
    }
}
}