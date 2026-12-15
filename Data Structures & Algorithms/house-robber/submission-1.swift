class Solution {
    func rob(_ nums: [Int]) -> Int {
        var rob1 = 0, rob2 = 0
        for num in nums {
            let tmp = max(num + rob1, rob2)
            rob1 = rob2
            rob2 = tmp
        }
        return rob2
    }
}
