extension IETF.RFC.`791` {

    @frozen public struct TypeOfService: RawRepresentable, Hashable, Sendable {

        public let rawValue: UInt8

        init(__unchecked: Void, rawValue: UInt8) {
            self.rawValue = rawValue
        }

        public init?(rawValue: UInt8) {

            guard rawValue & 0b0000_0011 == 0 else {
                return nil
            }
            self.init(__unchecked: (), rawValue: rawValue)
        }

        public init(
            precedence: Precedence = .routine,
            delay: Delay = .normal,
            throughput: Throughput = .normal,
            reliability: Reliability = .normal
        ) {
            var value: UInt8 = precedence.rawValue << 5
            if delay == .low { value |= 0b0001_0000 }
            if throughput == .high { value |= 0b0000_1000 }
            if reliability == .high { value |= 0b0000_0100 }
            self.init(__unchecked: (), rawValue: value)
        }

        @_disfavoredOverload
        @available(
            *,
            deprecated,
            message: "rewrite: .init(precedence: $0, delay: $1 ? .low : .normal, throughput: $2 ? .high : .normal, reliability: $3 ? .high : .normal)"
        )
        public init(
            precedence: Precedence = .routine,
            lowDelay: Bool = false,
            highThroughput: Bool = false,
            highReliability: Bool = false
        ) {
            self.init(
                precedence: precedence,
                delay: lowDelay ? .low : .normal,
                throughput: highThroughput ? .high : .normal,
                reliability: highReliability ? .high : .normal
            )
        }
    }
}

extension IETF.RFC.`791`.TypeOfService {

    public var precedence: IETF.RFC.`791`.Precedence {
        IETF.RFC.`791`.Precedence(typeOfService: rawValue)
    }

    public var lowDelay: Bool {
        (rawValue & 0b0001_0000) != 0
    }

    public var highThroughput: Bool {
        (rawValue & 0b0000_1000) != 0
    }

    public var highReliability: Bool {
        (rawValue & 0b0000_0100) != 0
    }
}

extension IETF.RFC.`791`.TypeOfService {

    public static let `default` = IETF.RFC.`791`.TypeOfService(__unchecked: (), rawValue: 0)

    public static let minimizeDelay = IETF.RFC.`791`.TypeOfService(delay: .low)

    public static let maximizeThroughput = IETF.RFC.`791`.TypeOfService(throughput: .high)

    public static let maximizeReliability = IETF.RFC.`791`.TypeOfService(reliability: .high)
}

extension IETF.RFC.`791`.TypeOfService: CustomStringConvertible {
    public var description: String {
        var result = "TypeOfService(precedence: "
        result.reserveCapacity(112)
        result += precedence.description
        result += ", flags: ["
        if lowDelay { result += "LowDelay" }
        if highThroughput { result += lowDelay ? ", HighThroughput" : "HighThroughput" }
        if highReliability { result += lowDelay || highThroughput ? ", HighReliability" : "HighReliability" }
        if !lowDelay && !highThroughput && !highReliability { result += "None" }
        result += "])"
        return result
    }
}
