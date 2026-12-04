import Algorithms

struct Day01: AdventDay {
    // Save your data in a corresponding text file in the `Data` directory.
    var data: String

    var entities: [Int] {
        data.split(separator: "\n").map {
            guard let value = Int($0) else { fatalError() }
            return value
        }
    }

    func part1() -> Any {
        let sortedKeyValue = parseEntries(entities: entities)
            .map { ($0.key, $0.value) }
            .sorted { $0.1 > $1.1 }

        let top3Count = sortedKeyValue[0..<3]
        print("Top3: \(top3Count)")

        return top3Count.reduce(1, { $0 * $1.0 })
    }

    func part2() -> Any {
        let sortedKeyValue = parseEntries(entities: entities)
            .map { ($0.key, $0.value) }
            .sorted { $0.1 <= $1.1 }

        let top3Count = sortedKeyValue[0..<3]
        print("Bottom3: \(top3Count)")

        return top3Count.reduce(1, { $0 * $1.0 })
    }

    private func parseEntries(entities: [Int]) -> [Int: Int] {
        var entries: [Int: Int] = [:]

        print("Parse IDs into dict with entry count")
        for entity in entities {
            if var entryCount = entries[entity] {
                entryCount += 1
                entries[entity] = entryCount
            } else {
                entries[entity] = 1
            }
        }

        print("\(entries.count) Dict keys")
        return entries
    }
}
