extension IETF.RFC.`791` {

    public struct Precedence: RawRepresentable, Hashable, Sendable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt8) {
            guard rawValue <= 7 else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.Precedence {

    /// The precedence held in bits 0-2 of a type-of-service octet (RFC 791, section 3.1).
    init(typeOfService octet: UInt8) {
        self.init(__unchecked: (), rawValue: octet >> 5)
    }
}

extension IETF.RFC.`791`.Precedence {

    public static let routine = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 0)

    public static let priority = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 1)

    public static let immediate = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 2)

    public static let flash = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 3)

    public static let flashOverride = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 4)

    public static let criticEcp = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 5)

    public static let internetworkControl = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 6)

    public static let networkControl = IETF.RFC.`791`.Precedence(__unchecked: (), rawValue: 7)
}

extension IETF.RFC.`791`.Precedence: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 0: return "Routine"
        case 1: return "Priority"
        case 2: return "Immediate"
        case 3: return "Flash"
        case 4: return "Flash Override"
        case 5: return "CRITIC/ECP"
        case 6: return "Internetwork Control"
        case 7: return "Network Control"
        default: return "Unknown(\(rawValue))"
        }
    }
}

extension IETF.RFC.`791`.Precedence: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
