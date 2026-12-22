extension IETF.RFC.`791`.TotalLength {

    @frozen public enum Error: Swift::Error, Equatable {

        case empty

        case insufficientBytes

        case tooSmall(UInt16)
    }
}

extension IETF.RFC.`791`.TotalLength.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "TotalLength data cannot be empty"

        case .insufficientBytes:
            return "TotalLength requires 2 bytes"

        case .tooSmall(let value):
            return "TotalLength \(value) is less than minimum header size of 20"
        }
    }
}

extension IETF.RFC.`791`.TotalLength.Error: Swift.Hashable {}
