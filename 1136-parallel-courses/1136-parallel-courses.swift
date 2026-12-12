class Solution {
    func minimumSemesters(_ n: Int, _ relations: [[Int]]) -> Int {
        var graph = Array(repeating: [Int](), count: n+1)
        var indegree = Array(repeating: 0, count: n+1)
        

        for relation in relations {
            let pre = relation[0]
            let next = relation[1]

            var nextCourses = graph[pre]
            nextCourses.append(next)
            graph[pre] = nextCourses
            indegree[next] += 1
        }

        var queue = [Int]()
        var front = 0

        for c in 1...n where indegree[c] == 0 { 
            queue.append(c) 
        }

        var semesters = 0

        while front < queue.count {
            semesters += 1
            let levelSize = queue.count - front

            for _ in 0..<levelSize {
                let cur = queue[front]
                front += 1
                for course in graph[cur] {
                    indegree[course] -= 1
                    if indegree[course] == 0 {
                        queue.append(course)
                    }
                }
            }
        } 

        if queue.count != n {
            return -1
        } else {
            return semesters
        }
    }
}

// graph 3: [1, 2]

// indegree: [0,1,2,0]