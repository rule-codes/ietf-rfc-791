public import Byte

extension IETF.RFC.`791`.Flags {

    @frozen public enum Error: Swift::Error, Equatable {

        case empty

        case reservedBitSet(_ value: Byte)
    }
}

extension IETF.RFC.`791`.Flags.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "IP Flags data cannot be empty"

        case .reservedBitSet(let value):
            let hex = String(value.bitPattern, radix: 16, uppercase: true)
            return "IP Flags value 0x\(hex) has reserved bit set (bit 0 must be zero)"
        }
    }
}

extension IETF.RFC.`791`.Flags.Error: Swift.Hashable {}
