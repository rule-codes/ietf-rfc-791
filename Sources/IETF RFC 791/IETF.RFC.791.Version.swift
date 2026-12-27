extension IETF.RFC.`791` {

    @frozen public struct Version: RawRepresentable, Hashable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt8) {
            guard rawValue <= 15 else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.Version {

    init(versionAndHeaderLength octet: UInt8) {
        self.init(__unchecked: (), rawValue: octet >> 4)
    }
}

extension IETF.RFC.`791`.Version {

    public static let v4 = IETF.RFC.`791`.Version(__unchecked: (), rawValue: 4)

    public static let v6 = IETF.RFC.`791`.Version(__unchecked: (), rawValue: 6)
}

extension IETF.RFC.`791`.Version {

    public var isIPv4: Bool {
        rawValue == 4
    }

    public var isIPv6: Bool {
        rawValue == 6
    }
}

extension IETF.RFC.`791`.Version: CustomStringConvertible {
    public var description: String {
        switch rawValue {
        case 4: return "IPv4"
        case 6: return "IPv6"
        default: return "Version(\(rawValue))"
        }
    }
}

extension IETF.RFC.`791`.Version: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

#if Coder
    extension IETF.RFC.`791`.Version: Sendable {}
#endif
