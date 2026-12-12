extension IETF.RFC.`791` {

    @frozen public struct FragmentOffset: RawRepresentable, Hashable, Sendable {

        public let rawValue: UInt16

        init(__unchecked: Void, rawValue: UInt16) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt16) {
            guard rawValue <= 0x1FFF else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.FragmentOffset {

    public var byteOffset: Int {
        Int(rawValue) * 8
    }

    public var isFirstFragment: Bool {
        rawValue == 0
    }
}

extension IETF.RFC.`791`.FragmentOffset {

    public static func fromByteOffset(_ bytes: Cardinal) -> IETF.RFC.`791`.FragmentOffset? {
        guard bytes <= 65528 else {
            return nil
        }
        let count = Int(bitPattern: bytes)
        guard count % 8 == 0 else {
            return nil
        }
        return IETF.RFC.`791`.FragmentOffset(rawValue: UInt16(count / 8))
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "rewrite: fromByteOffset(Cardinal(UInt($0)))")
    public static func fromByteOffset(_ bytes: Int) -> IETF.RFC.`791`.FragmentOffset? {
        guard bytes >= 0 else {
            return nil
        }
        return fromByteOffset(Cardinal(UInt(bytes)))
    }
}

extension IETF.RFC.`791`.FragmentOffset {

    public static let zero = IETF.RFC.`791`.FragmentOffset(__unchecked: (), rawValue: 0)

    public static let maximum = IETF.RFC.`791`.FragmentOffset(__unchecked: (), rawValue: 0x1FFF)
}

extension IETF.RFC.`791`.FragmentOffset: CustomStringConvertible {
    public var description: String {
        var result = "FragmentOffset("
        result.reserveCapacity(40)
        result += String(rawValue)
        result += " = "
        result += String(byteOffset)
        result += " bytes)"
        return result
    }
}

extension IETF.RFC.`791`.FragmentOffset: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
