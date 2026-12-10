class Solution {
    func validTree(_ n: Int, _ edges: [[Int]]) -> Bool {
        guard edges.count == n - 1 else {
            return false
        }
        var adj = [[Int]](repeating: [], count: n)
        for edge in edges {
            let u = edge[0]
            let v = edge[1]
            adj[u].append(v)
            adj[v].append(u)
        }

        var visited = [Bool](repeating: false, count: n)
        let visitedCount = dfs(0, adj: adj, visited: &visited)
        return visitedCount == n
    }

    private func dfs(_ node: Int, adj: [[Int]], visited: inout [Bool]) -> Int {
        visited[node] = true
        var count = 1

        for neighbor in adj[node] {
            if !visited[neighbor] {
                count += dfs(neighbor, adj: adj, visited: &visited)
            }
        }
        return count
    }
}
