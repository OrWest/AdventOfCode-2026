import Algorithms

struct Day02: AdventDay {
    enum PathColor: Int {
        case red
        case orange
        case yellow
        case green
        case blue
        case violet

        static let count = 6

        init?(symbol: Character) {
            let value: Self? = switch symbol {
            case "r": .red
            case "o": .orange
            case "y": .yellow
            case "g": .green
            case "b": .blue
            case "v": .violet
            default: nil
            }

            guard let unwrappedValue = value else {
                return nil
            }

            self = unwrappedValue
        }

        var symbol: String {
            switch self {
            case .red: "r"
            case .orange: "o"
            case .yellow: "y"
            case .green: "g"
            case .blue: "b"
            case .violet: "v"
            }
        }
    }

    // Save your data in a corresponding text file in the `Data` directory.
    var data: String

    var entities: [PathColor] {
        data.compactMap {
            guard let value = PathColor(symbol: $0) else {
                print("Invalid symbol: \($0)")
                return nil
            }
            return value
        }
    }

    func part1() -> Any {
        var currentColor: PathColor = .red
        var distanceCounter = 0

        for toColor in entities {
            var distance = toColor.rawValue - currentColor.rawValue
            if distance <= 0 {
                distance += PathColor.count
            }
            //print("[\(distanceCounter)] \(currentColor) -> \(toColor) {\(distance)}")

            distanceCounter += distance
            currentColor = toColor
        }

        return distanceCounter
    }

    func part2() -> Any {
        var existPath = parseAllPath(entities: entities)
        var currentColor: PathColor = .red
        var distanceCounter = 0

        repeat {
            guard let toColor = nextLongestPath(currentColor: currentColor, existColors: Array(existPath.keys)) else {
                break
            }
            existPath = compact(existColors: existPath, changedPath: toColor)

            var distance = toColor.rawValue - currentColor.rawValue
            if distance <= 0 {
                distance += PathColor.count
            }
            //print("[\(distanceCounter)] \(currentColor) -> \(toColor) {\(distance)}")

            distanceCounter += distance
            currentColor = toColor
        } while existPath.count > 0


        return distanceCounter
    }

    private func parseAllPath(entities: [PathColor]) -> [PathColor: Int] {
        var counts: [PathColor: Int] = [:]

        for color in entities {
            if let count = counts[color] {
                counts[color] = count + 1
            } else {
                counts[color] = 1
            }
        }

        return counts
    }

    private func nextLongestPath(currentColor: PathColor, existColors: [PathColor]) -> PathColor? {
        for delta in 0..<PathColor.count {
            var nextValue = currentColor.rawValue - delta

            if nextValue < 0 {
                nextValue += PathColor.count
            }

            guard let nextColor = PathColor(rawValue: nextValue) else {
                print("Cannot create Color from Int (\(nextValue)")
                continue
            }
            if existColors.contains(nextColor) {
                return nextColor
            }
        }

        return nil
    }

    private func compact(existColors: [PathColor: Int], changedPath: PathColor) -> [PathColor: Int] {
        var existColors = existColors
        guard var value = existColors[changedPath] else { return existColors }

        value -= 1

        if value > 0 {
            existColors[changedPath] = value
        } else {
            existColors[changedPath] = nil
        }

        return existColors
    }
}
