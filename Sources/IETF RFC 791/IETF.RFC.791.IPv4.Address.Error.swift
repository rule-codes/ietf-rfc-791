public import ASCII

extension IETF.RFC.`791`.IPv4.Address {

    @frozen public enum Error: Swift::Error, Equatable {

        case empty

        case invalidFormat(_ value: String)

        case invalidCharacter(_ value: String, code: ASCII.Code, position: Int)

        case octetOutOfRange(_ value: Int, position: Int)

        case leadingZero(_ value: String, position: Int)

        case invalidLength(_ count: Int)
    }
}

extension IETF.RFC.`791`.IPv4.Address.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .empty:
            return "IPv4 address cannot be empty"

        case .invalidFormat(let value):
            return "Invalid IPv4 address format '\(value)': expected dotted-decimal"

        case .invalidCharacter(let value, let code, let position):
            let hex = String(code.underlying, radix: 16).uppercased()
            return "Invalid character 0x\(hex) in octet \(Int128(position) + 1) of '\(value)'"

        case .octetOutOfRange(let value, let position):
            return "Octet \(Int128(position) + 1) value \(value) is out of range (must be 0-255)"

        case .leadingZero(let value, let position):
            return "Octet \(Int128(position) + 1) in '\(value)' has invalid leading zero"

        case .invalidLength(let count):
            return "Invalid IPv4 address length \(count): expected 4 bytes"
        }
    }
}

extension IETF.RFC.`791`.IPv4.Address.Error: Swift.Hashable {}
