extension IETF.RFC.`791` {

    @frozen public struct Flags: RawRepresentable, Hashable, Sendable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt8) {

            guard rawValue & 0b100 == 0 else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }

        public init(
            fragmentation: Fragmentation = .allowed,
            fragment: Fragment = .last
        ) {
            var pattern: UInt8 = 0
            if fragmentation == .forbidden { pattern |= 0b010 }
            if fragment == .followed { pattern |= 0b001 }
            self.init(__unchecked: (), rawValue: pattern)
        }

        @_disfavoredOverload
        @available(
            *,
            deprecated,
            message: "rewrite: .init(fragmentation: $0 ? .forbidden : .allowed, fragment: $1 ? .followed : .last)"
        )
        public init(
            dontFragment: Bool = false,
            moreFragments: Bool = false
        ) {
            self.init(
                fragmentation: dontFragment ? .forbidden : .allowed,
                fragment: moreFragments ? .followed : .last
            )
        }
    }
}

extension IETF.RFC.`791`.Flags {

    public var dontFragment: Bool {
        (rawValue & 0b010) != 0
    }

    public var moreFragments: Bool {
        (rawValue & 0b001) != 0
    }
}

extension IETF.RFC.`791`.Flags {

    public static let none = IETF.RFC.`791`.Flags()

    public static let dontFragment = IETF.RFC.`791`.Flags(fragmentation: .forbidden)

    public static let moreFragments = IETF.RFC.`791`.Flags(fragment: .followed)
}

extension IETF.RFC.`791`.Flags: CustomStringConvertible {
    public var description: String {
        var flags: [String] = []
        if dontFragment { flags.append("DF") }
        if moreFragments { flags.append("MF") }

        if flags.isEmpty {
            return "Flags(none)"
        }
        return "Flags(\(flags.joined(separator: ", ")))"
    }
}
