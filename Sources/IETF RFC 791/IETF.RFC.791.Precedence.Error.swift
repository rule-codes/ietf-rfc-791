extension IETF.RFC.`791`.Precedence {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty
    }
}

extension IETF.RFC.`791`.Precedence.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Precedence data cannot be empty"
        }
    }
}
