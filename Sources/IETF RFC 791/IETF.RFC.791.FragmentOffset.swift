extension IETF.RFC.`791` {

    @frozen public struct FragmentOffset: RawRepresentable, Hashable {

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

    init(flagsAndOffset field: UInt16) {
        self.init(__unchecked: (), rawValue: field & 0x1FFF)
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
        guard let count = UInt16(exactly: UInt(bytes)), count % 8 == 0 else {
            return nil
        }
        return IETF.RFC.`791`.FragmentOffset(rawValue: count / 8)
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

#if Coder
    extension IETF.RFC.`791`.FragmentOffset: Sendable {}
#endif
