class Solution {
    func climbStairs(_ n: Int) -> Int {
        if n <= 2 {
            return n
        }
        var two = 1
        var one = 2
        for _ in 3...n {
            let cur = one + two
            two = one
            one = cur
        } 
        return one
    }
}
