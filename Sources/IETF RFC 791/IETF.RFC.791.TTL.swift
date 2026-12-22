extension IETF.RFC.`791` {

    @frozen public struct TTL: RawRepresentable, Hashable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init(rawValue: UInt8) {
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.TTL {

    public var isExpired: Bool {
        rawValue == 0
    }

    public var decremented: IETF.RFC.`791`.TTL? {
        guard rawValue > 0 else { return nil }
        return IETF.RFC.`791`.TTL(rawValue: rawValue - 1)
    }
}

extension IETF.RFC.`791`.TTL {

    public static let default64 = IETF.RFC.`791`.TTL(rawValue: 64)

    public static let default128 = IETF.RFC.`791`.TTL(rawValue: 128)

    public static let maximum = IETF.RFC.`791`.TTL(rawValue: 255)

    public static let expired = IETF.RFC.`791`.TTL(rawValue: 0)

    public static let linkLocal = IETF.RFC.`791`.TTL(rawValue: 1)
}

extension IETF.RFC.`791`.TTL: CustomStringConvertible {
    public var description: String {
        "TTL(\(rawValue))"
    }
}

extension IETF.RFC.`791`.TTL: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`791`.TTL: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: UInt8) {
        self.init(__unchecked: (), rawValue: value)
    }
}

#if Coder
    extension IETF.RFC.`791`.TTL: Sendable {}
#endif
