public import Byte

extension IETF.RFC.`791` {

    @frozen public struct HeaderChecksum: RawRepresentable, Hashable {

        public let rawValue: UInt16

        @usableFromInline
        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }

        public init(rawValue: UInt16) {
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.HeaderChecksum {

    @inlinable
    public static func compute<Bytes: Swift::Collection>(
        over header: Bytes
    ) -> IETF.RFC.`791`.HeaderChecksum where Bytes.Element == Byte {
        var sum: UInt32 = 0
        var iterator = header.makeIterator()

        while let high = iterator.next() {
            let low = iterator.next()?.bitPattern ?? 0
            sum += UInt32(high.bitPattern) << 8 | UInt32(low)
        }

        while sum > 0xFFFF {
            sum = (sum & 0xFFFF) + (sum >> 16)
        }

        let checksum = UInt16(~sum & 0xFFFF)
        return IETF.RFC.`791`.HeaderChecksum(__unchecked: (), rawValue: checksum)
    }

    @inlinable
    public static func verify<Bytes: Swift::Collection>(
        header: Bytes
    ) -> Bool where Bytes.Element == Byte {
        var sum: UInt32 = 0
        var iterator = header.makeIterator()

        while let high = iterator.next() {
            let low = iterator.next()?.bitPattern ?? 0
            sum += UInt32(high.bitPattern) << 8 | UInt32(low)
        }

        while sum > 0xFFFF {
            sum = (sum & 0xFFFF) + (sum >> 16)
        }

        return sum == 0xFFFF
    }
}

extension IETF.RFC.`791`.HeaderChecksum: CustomStringConvertible {
    public var description: String {
        "0x\(String(rawValue, radix: 16, uppercase: true))"
    }
}

extension IETF.RFC.`791`.HeaderChecksum {

    public static let zero = IETF.RFC.`791`.HeaderChecksum(__unchecked: (), rawValue: 0)
}

#if Coder
    extension IETF.RFC.`791`.HeaderChecksum: Sendable {}
#endif
