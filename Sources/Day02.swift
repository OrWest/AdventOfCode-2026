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
        return 0
    }
}
