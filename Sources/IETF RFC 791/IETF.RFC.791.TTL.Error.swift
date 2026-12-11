extension IETF.RFC.`791`.TTL {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty
    }
}

extension IETF.RFC.`791`.TTL.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "TTL data cannot be empty"
        }
    }
}
