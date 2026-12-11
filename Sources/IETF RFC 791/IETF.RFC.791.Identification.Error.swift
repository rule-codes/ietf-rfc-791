extension IETF.RFC.`791`.Identification {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty

        case insufficientBytes
    }
}

extension IETF.RFC.`791`.Identification.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "Identification data cannot be empty"

        case .insufficientBytes:
            return "Identification requires 2 bytes"
        }
    }
}
