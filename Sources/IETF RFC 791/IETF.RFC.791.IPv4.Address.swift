public import ASCII
public import Byte

extension IETF.RFC.`791`.IPv4 {

    @frozen public struct Address: Hashable {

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

        var octets: UInt32 = 0
        var octet: UInt8?
        var position = 0

        for byte in bytes {
            let code = try Self.code(byte, of: bytes)
            if code == ASCII.Code.period {

                guard let complete = octet else {
                    throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
                }
                octets = octets << 8 | UInt32(complete)
                octet = nil
                position += 1
            } else if let digit = ASCII.Decimal.value(code) {

                if octet == 0 {
                    throw Self.fault(.leadingZero(String(decoding: bytes, as: UTF8.self), position: position), in: bytes)
                }
                let value = Int(octet ?? 0) * 10 + Int(digit)
                guard let next = UInt8(exactly: value) else {
                    throw Self.fault(.octetOutOfRange(value, position: position), in: bytes)
                }
                octet = next
            } else {
                throw Self.fault(
                    .invalidCharacter(String(decoding: bytes, as: UTF8.self), code: code, position: position),
                    in: bytes
                )
            }
        }

        guard let last = octet, position == 3 else {
            throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
        }

        self.init(rawValue: octets << 8 | UInt32(last))
    }

    @inlinable
    static func code<Bytes: Swift::Collection>(
        _ byte: Byte,
        of bytes: Bytes
    ) throws(Error) -> ASCII.Code where Bytes.Element == Byte {
        do throws(ASCII.Code.Error) {
            return try ASCII.Code(byte)
        } catch {
            throw .invalidFormat(String(decoding: bytes, as: UTF8.self))
        }
    }

    @inlinable
    static func fault<Bytes: Swift::Collection>(
        _ error: IETF.RFC.`791`.IPv4.Address.Error,
        in bytes: Bytes
    ) -> IETF.RFC.`791`.IPv4.Address.Error where Bytes.Element == Byte {
        do throws(Error) {
            for byte in bytes {
                _ = try code(byte, of: bytes)
            }
            return error
        } catch {
            return error
        }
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

    @inlinable
    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        var iterator = bytes.makeIterator()
        guard let a = iterator.next(),
            let b = iterator.next(),
            let c = iterator.next(),
            let d = iterator.next(),
            iterator.next() == nil
        else {
            throw .invalidLength(bytes.count)
        }

        self.init(a, b, c, d)
    }
}

#if Coder
    extension IETF.RFC.`791`.IPv4.Address: Sendable {}
#endif
