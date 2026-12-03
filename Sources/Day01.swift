import Algorithms

struct Day01: AdventDay {
    // Save your data in a corresponding text file in the `Data` directory.
    var data: String

    // Splits input data into its component parts and convert from string.
    var entities: [Int] {
        data.split(separator: "\n").map {
            guard let value = Int($0) else { fatalError() }
            return value
        }
    }

    // Replace this with your solution for the first part of the day's challenge.
    func part1() -> Any {
        var entries: [Int: Int] = [:]

        for entity in entities {
            if var entryCount = entries[entity] {
                entryCount += 1
                entries[entity] = entryCount
            } else {
                entries[entity] = 1
            }
        }

        print(entries)
        return 0
    }

    // Replace this with your solution for the second part of the day's challenge.
    func part2() -> Any {
        return 0
    }
}
