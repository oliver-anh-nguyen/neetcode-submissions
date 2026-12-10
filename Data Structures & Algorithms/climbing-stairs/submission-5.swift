class Solution {
    func climbStairs(_ n: Int) -> Int {
        var one = 1, two = 1
        for _ in 0..<n-1 {
            let tmp = one
            one = one + two
            two = tmp
        }
        return one
    }
}
