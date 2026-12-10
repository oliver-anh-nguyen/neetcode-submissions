class Solution {
    func foreignDictionary(_ words: [String]) -> String {
        var adj: [Character: Set<Character>] = [:]
        var inDegree: [Character: Int] = [:]

        for word in words {
            for char in word {
                adj[char] = []
                inDegree[char] = 0
            }
        }

        for i in 0..<(words.count - 1) {
            let w1 = Array(words[i])
            let w2 = Array(words[i + 1])

            if w1.count > w2.count && w1.starts(with: w2) {
                return ""
            }

            let minLen = min(w1.count, w2.count)
            for j in 0..<minLen {
                let c1 = w1[j]
                let c2 = w2[j]

                if c1 != c2 {
                    if adj[c1]!.insert(c2).inserted {
                        inDegree[c2]! += 1
                    }
                    break
                }
            }
        }

        var queue: [Character] = []
        for (char, count) in inDegree where count == 0 {
            queue.append(char)
        }

        var result = ""
        var head = 0

        while head < queue.count {
            let current = queue[head]
            head += 1
            result.append(current)

            for nextChar in adj[current]! {
                inDegree[nextChar]! -= 1
                if inDegree[nextChar] == 0 {
                    queue.append(nextChar)
                }
            }
        }

        if result.count < inDegree.count {
            return ""
        }
        return result
    }
}
