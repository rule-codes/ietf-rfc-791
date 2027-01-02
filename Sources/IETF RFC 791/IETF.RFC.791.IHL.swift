extension IETF.RFC.`791` {

    @frozen public struct IHL: RawRepresentable, Hashable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt8) {
            guard rawValue >= 5, rawValue <= 15 else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.IHL {

    init(optionOctets count: Int) {
        self.init(__unchecked: (), rawValue: UInt8(truncatingIfNeeded: (20 + count) / 4))
    }
}

extension IETF.RFC.`791`.IHL {

    public var byteLength: Int {
        Int(rawValue) * 4
    }

    public var optionsLength: Int {
        byteLength - 20
    }

    public var hasOptions: Bool {
        rawValue > 5
    }
}

extension IETF.RFC.`791`.IHL {

    public static let minimum = IETF.RFC.`791`.IHL(__unchecked: (), rawValue: 5)

    public static let maximum = IETF.RFC.`791`.IHL(__unchecked: (), rawValue: 15)
}

extension IETF.RFC.`791`.IHL {

    public static func fromByteLength(_ bytes: Cardinal) -> IETF.RFC.`791`.IHL? {
        guard let count = UInt8(exactly: UInt(bytes)), count % 4 == 0 else {
            return nil
        }
        return IETF.RFC.`791`.IHL(rawValue: count / 4)
    }
}

extension IETF.RFC.`791`.IHL: CustomStringConvertible {
    public var description: String {
        var result = "IHL("
        result.reserveCapacity(32)
        result += String(rawValue)
        result += " words, "
        result += String(byteLength)
        result += " bytes)"
        return result
    }
}

extension IETF.RFC.`791`.IHL: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

#if Coder
    extension IETF.RFC.`791`.IHL: Sendable {}
#endif
