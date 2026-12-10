class Solution {
    func countComponents(_ n: Int, _ edges: [[Int]]) -> Int {
        // Mảng lưu nút cha của mỗi đỉnh. Ban đầu đỉnh i có cha là chính nó.
        var parent = Array(0..<n)
        // Mảng lưu kích thước của mỗi tập hợp (phục vụ Union by Size)
        var size = Array(repeating: 1, count: n)
        
        var components = n
        
        // Hàm tìm gốc kèm Path Compression
        func find(_ node: Int) -> Int {
            var root = node
            // Tìm gốc thực sự
            while root != parent[root] {
                // Path compression bước nhảy (Path halving): trỏ thẳng lên ông nội
                parent[root] = parent[parent[root]]
                root = parent[root]
            }
            return root
        }
        
        // Hàm gộp hai tập hợp kèm Union by Size
        func union(_ u: Int, _ v: Int) {
            let rootU = find(u)
            let rootV = find(v)
            
            // Nếu đã cùng một thành phần liên thông thì bỏ qua
            if rootU == rootV { return }
            
            // Gộp cây nhỏ hơn vào cây lớn hơn
            if size[rootU] < size[rootV] {
                parent[rootU] = rootV
                size[rootV] += size[rootU]
            } else {
                parent[rootV] = rootU
                size[rootU] += size[rootV]
            }
            
            // Gộp thành công 2 cụm thành 1 -> giảm tổng số cụm đi 1
            components -= 1
        }
        
        // Duyệt qua tất cả các cạnh
        for edge in edges {
            union(edge[0], edge[1])
        }
        
        return components
    }
}