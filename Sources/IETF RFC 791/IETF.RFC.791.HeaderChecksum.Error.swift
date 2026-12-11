extension IETF.RFC.`791`.HeaderChecksum {

    @frozen public enum Error: Swift::Error, Sendable, Equatable {

        case empty

        case insufficientBytes
    }
}

extension IETF.RFC.`791`.HeaderChecksum.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "HeaderChecksum data cannot be empty"

        case .insufficientBytes:
            return "HeaderChecksum requires 2 bytes"
        }
    }
}
