extension IETF.RFC.`791`.IHL {

    @frozen public enum Error: Swift::Error, Equatable {

        case empty

        case tooSmall(_ value: UInt8)
    }
}

extension IETF.RFC.`791`.IHL.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "IHL data cannot be empty"

        case .tooSmall(let value):
            return "IHL value \(value) is too small (minimum is 5)"
        }
    }
}

extension IETF.RFC.`791`.IHL.Error: Swift.Hashable {}
