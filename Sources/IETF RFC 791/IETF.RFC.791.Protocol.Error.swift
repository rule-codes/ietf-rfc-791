extension IETF.RFC.`791`.`Protocol` {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty
    }
}

extension IETF.RFC.`791`.`Protocol`.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Protocol data cannot be empty"
        }
    }
}
