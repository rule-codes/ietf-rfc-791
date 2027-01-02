public import Byte
import Cardinal

extension IETF.RFC.`791` {

    public struct Header: Hashable {

        public let typeOfService: TypeOfService

        public let totalLength: TotalLength

        public let identification: Identification

        public let flags: Flags

        public let fragmentOffset: FragmentOffset

        public let ttl: TTL

        public let `protocol`: `Protocol`

        public let source: IPv4.Address

        public let destination: IPv4.Address

        public let options: [Byte]

        public init(
            typeOfService: TypeOfService = .default,
            totalLength: TotalLength,
            identification: Identification = 0,
            flags: Flags = .none,
            fragmentOffset: FragmentOffset = .zero,
            ttl: TTL = .default64,
            protocol: `Protocol`,
            source: IPv4.Address,
            destination: IPv4.Address,
            options: [Byte] = []
        ) throws(Error) {
            guard options.count <= 40, options.count % 4 == 0 else {
                throw .options(count: Cardinal(counting: options))
            }
            guard Int(totalLength.rawValue) >= 20 + options.count else {
                throw .totalLength(totalLength.rawValue)
            }
            self.typeOfService = typeOfService
            self.totalLength = totalLength
            self.identification = identification
            self.flags = flags
            self.fragmentOffset = fragmentOffset
            self.ttl = ttl
            self.protocol = `protocol`
            self.source = source
            self.destination = destination
            self.options = options
        }
    }
}

extension IETF.RFC.`791`.Header {

    public var length: IETF.RFC.`791`.IHL {
        IETF.RFC.`791`.IHL(optionOctets: options.count)
    }

    public var checksum: IETF.RFC.`791`.HeaderChecksum {
        IETF.RFC.`791`.HeaderChecksum.compute(over: octets(checksum: .zero))
    }

    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ header: Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {
        buffer.append(contentsOf: header.octets(checksum: header.checksum))
    }

    public init<Bytes: Swift::Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        let fixed = Array(bytes.prefix(20))
        guard fixed.count == 20 else {
            throw .insufficient(needed: Cardinal(20), count: Cardinal(UInt(fixed.count)))
        }

        let version = fixed[0].bitPattern >> 4
        guard version == 4 else {
            throw .version(version)
        }
        guard let length = IETF.RFC.`791`.IHL(rawValue: fixed[0].bitPattern & 0x0F) else {
            throw .headerLength(fixed[0].bitPattern & 0x0F)
        }
        let octets = Array(bytes.prefix(length.byteLength))
        guard octets.count == length.byteLength else {
            throw .insufficient(
                needed: Cardinal(UInt(length.byteLength)),
                count: Cardinal(UInt(octets.count))
            )
        }
        guard IETF.RFC.`791`.HeaderChecksum.verify(header: octets) else {
            throw .checksum
        }

        func word(at index: Int) -> UInt16 {
            UInt16(octets[index].bitPattern) << 8 | UInt16(octets[index + 1].bitPattern)
        }

        let total = word(at: 2)
        guard let totalLength = IETF.RFC.`791`.TotalLength(rawValue: total) else {
            throw .totalLength(total)
        }
        let fragment = word(at: 6)
        guard let flags = IETF.RFC.`791`.Flags(rawValue: UInt8(truncatingIfNeeded: fragment >> 13)) else {
            throw .reservedFlag
        }

        try self.init(
            typeOfService: IETF.RFC.`791`.TypeOfService(ignoringReserved: octets[1]),
            totalLength: totalLength,
            identification: IETF.RFC.`791`.Identification(rawValue: word(at: 4)),
            flags: flags,
            fragmentOffset: IETF.RFC.`791`.FragmentOffset(flagsAndOffset: fragment),
            ttl: IETF.RFC.`791`.TTL(rawValue: octets[8].bitPattern),
            protocol: .init(rawValue: octets[9].bitPattern),
            source: IETF.RFC.`791`.IPv4.Address(octets[12], octets[13], octets[14], octets[15]),
            destination: IETF.RFC.`791`.IPv4.Address(octets[16], octets[17], octets[18], octets[19]),
            options: Array(octets.dropFirst(20))
        )
    }

    private func octets(checksum: IETF.RFC.`791`.HeaderChecksum) -> [Byte] {
        var octets: [Byte] = []
        octets.reserveCapacity(20 + options.count)

        func append(word: UInt16) {
            octets.append(Byte(bitPattern: UInt8(truncatingIfNeeded: word >> 8)))
            octets.append(Byte(bitPattern: UInt8(truncatingIfNeeded: word)))
        }

        octets.append(length.versionOctet)
        octets.append(typeOfService.octet)
        append(word: totalLength.word)
        append(word: identification.word)
        append(word: flags.word | fragmentOffset.word)
        octets.append(ttl.octet)
        octets.append(self.protocol.octet)
        append(word: checksum.word)
        for address in [source, destination] {
            let (a, b, c, d) = address.octets
            octets += [a, b, c, d]
        }
        octets += options
        return octets
    }
}

extension IETF.RFC.`791`.IHL {
    fileprivate var versionOctet: Byte {
        Byte(4 << 4 | self.rawValue)
    }
}

extension IETF.RFC.`791`.TypeOfService {
    fileprivate var octet: Byte {
        Byte(self.rawValue)
    }
}

extension IETF.RFC.`791`.TotalLength {
    fileprivate var word: UInt16 {
        self.rawValue
    }
}

extension IETF.RFC.`791`.Identification {
    fileprivate var word: UInt16 {
        self.rawValue
    }
}

extension IETF.RFC.`791`.Flags {
    fileprivate var word: UInt16 {
        UInt16(self.rawValue) << 13
    }
}

extension IETF.RFC.`791`.FragmentOffset {
    fileprivate var word: UInt16 {
        self.rawValue
    }
}

extension IETF.RFC.`791`.TTL {
    fileprivate var octet: Byte {
        Byte(self.rawValue)
    }
}

extension IETF.RFC.`791`.`Protocol` {
    fileprivate var octet: Byte {
        Byte(self.rawValue)
    }
}

extension IETF.RFC.`791`.HeaderChecksum {
    fileprivate var word: UInt16 {
        self.rawValue
    }
}

#if Coder
    public import Binary

    extension IETF.RFC.`791`.Header: Sendable {}

    extension IETF.RFC.`791`.Header: Binary.Serializable {}
#endif
