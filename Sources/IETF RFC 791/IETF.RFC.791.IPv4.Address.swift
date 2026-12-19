public import ASCII
public import Byte

extension IETF.RFC.`791`.IPv4 {

    @frozen public struct Address: Hashable, Sendable {

        public let rawValue: UInt32

        init(__unchecked: Void, rawValue: UInt32) {
            self.rawValue = rawValue
        }

        public init(rawValue: UInt32) {
            self.init(__unchecked: (), rawValue: rawValue)
        }
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    public init(_ octet1: Byte, _ octet2: Byte, _ octet3: Byte, _ octet4: Byte) {

        let value =
            UInt32(octet1.bitPattern) << 24
            | UInt32(octet2.bitPattern) << 16
            | UInt32(octet3.bitPattern) << 8
            | UInt32(octet4.bitPattern)
        self.init(__unchecked: (), rawValue: value)
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    public var octets: (Byte, Byte, Byte, Byte) {
        (
            Byte(bitPattern: UInt8((rawValue >> 24) & 0xFF)),
            Byte(bitPattern: UInt8((rawValue >> 16) & 0xFF)),
            Byte(bitPattern: UInt8((rawValue >> 8) & 0xFF)),
            Byte(bitPattern: UInt8(rawValue & 0xFF))
        )
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    public var bigEndian: UInt32 {
        rawValue.bigEndian
    }

    public init(bigEndian: UInt32) {
        self.init(__unchecked: (), rawValue: UInt32(bigEndian: bigEndian))
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    @inlinable
    public init<Bytes: Swift::Collection>(ascii bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard !bytes.isEmpty else {
            throw .empty
        }

        do throws(ASCII.Code.Error) {
            for byte in bytes {
                _ = try ASCII.Code(byte)
            }
        } catch {
            throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
        }

        var octets: UInt32 = 0
        var octetCount = 0

        var currentOctet: Int = 0
        var digitCount = 0
        var position = 0

        for byte in bytes {
            let code = ASCII.Code(unchecked: byte)
            if code == ASCII.Code.period {

                guard digitCount > 0 else {
                    throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
                }
                guard currentOctet <= 255 else {
                    throw .octetOutOfRange(currentOctet, position: position)
                }
                if octetCount < 4 { octets = octets << 8 | UInt32(currentOctet) }
                octetCount += 1
                currentOctet = 0
                digitCount = 0
                position += 1
            } else if code.isDigit {

                if digitCount == 1, currentOctet == 0 {
                    throw .leadingZero(String(decoding: bytes, as: UTF8.self), position: position)
                }
                guard let digit = ASCII.Decimal.value(code) else {
                    preconditionFailure("A digit code always has a digit value")
                }
                currentOctet = currentOctet * 10 + Int(digit)
                digitCount += 1

                if currentOctet > 255 {
                    throw .octetOutOfRange(currentOctet, position: position)
                }
            } else {
                throw .invalidCharacter(
                    String(decoding: bytes, as: UTF8.self),
                    code: code,
                    position: position
                )
            }
        }

        guard digitCount > 0 else {
            throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
        }
        guard currentOctet <= 255 else {
            throw .octetOutOfRange(currentOctet, position: position)
        }
        if octetCount < 4 { octets = octets << 8 | UInt32(currentOctet) }
        octetCount += 1

        guard octetCount == 4 else {
            throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
        }

        self.init(rawValue: octets)
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    public init(_ string: some StringProtocol) throws(Error) {
        try self.init(ascii: string.utf8.lazy.map(Byte.init(bitPattern:)))
    }
}

extension IETF.RFC.`791`.IPv4.Address: CustomStringConvertible {

    public var description: String {
        let (a, b, c, d) = octets
        return "\(a.bitPattern).\(b.bitPattern).\(c.bitPattern).\(d.bitPattern)"
    }
}

extension IETF.RFC.`791`.IPv4.Address: Comparable {

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`791`.IPv4.Address {

    public static let `any` = IETF.RFC.`791`.IPv4.Address(__unchecked: (), rawValue: 0)

    public static let broadcast = IETF.RFC.`791`.IPv4.Address(__unchecked: (), rawValue: 0xFFFF_FFFF)

    public static let loopback = IETF.RFC.`791`.IPv4.Address(__unchecked: (), rawValue: 0x7F00_0001)
}

extension IETF.RFC.`791`.IPv4.Address {

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard bytes.count == 4 else {
            throw .invalidFormat("Expected 4 bytes, got \(bytes.count)")
        }

        var iterator = bytes.makeIterator()
        guard let a = iterator.next(),
            let b = iterator.next(),
            let c = iterator.next(),
            let d = iterator.next()
        else {
            preconditionFailure("The source holds at least four bytes")
        }

        self.init(a, b, c, d)
    }
}
