#if Coder
    import Byte
    import Coder
    import Cursor
    import Parser
    import IETF_RFC_791
    import Serializer
    import Testing

    private typealias IPProtocol = IETF.RFC.`791`.`Protocol`

    extension IETF.RFC.`791`.IPv4.Address.Test.Unit {

        @Test
        func `reads four network-order octets and stops`() throws {
            var input = bytes(192, 168, 1, 1, 0xFF)[...]
            let address = try IETF.RFC.`791`.IPv4.Address.coder.parse(&input)
            #expect(address.description == "192.168.1.1")
            #expect(input == bytes(0xFF)[...])
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.empty) {
                try IETF.RFC.`791`.IPv4.Address.coder.parse(&input)
            }
        }

        @Test
        func `rejects fewer than four octets and restores the cursor`() {
            var input = bytes(192, 168, 1)[...]
            #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidFormat("Expected 4 bytes")) {
                try IETF.RFC.`791`.IPv4.Address.coder.parse(&input)
            }
            #expect(input.count == 3)
        }

        @Test
        func `round-trips through its wire form`() throws {
            let address = try IETF.RFC.`791`.IPv4.Address("10.0.0.255")
            var bytes63: [Byte] = []
            try IETF.RFC.`791`.IPv4.Address.coder.serialize(address, into: &bytes63)
            #expect(bytes63 == bytes(10, 0, 0, 255))

            var bytes65: [Byte] = []
            try IETF.RFC.`791`.IPv4.Address.coder.serialize(address, into: &bytes65)
            var input = bytes65[...]
            #expect(try IETF.RFC.`791`.IPv4.Address.coder.parse(&input) == address)
        }
    }

    extension IETF.RFC.`791`.Version.Test.Unit {

        @Test
        func `reads the version from the high nibble`() throws {
            var input = bytes(0x45)[...]
            #expect(try IETF.RFC.`791`.Version.coder.parse(&input) == .v4)
            #expect(input.isEmpty)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.Version.Error.empty) {
                try IETF.RFC.`791`.Version.coder.parse(&input)
            }
        }

        @Test
        func `writes the version into the high nibble`() throws {
            var bytes89: [Byte] = []
            try IETF.RFC.`791`.Version.coder.serialize(IETF.RFC.`791`.Version.v4, into: &bytes89)
            #expect(bytes89 == bytes(0x40))
            var bytes90: [Byte] = []
            try IETF.RFC.`791`.Version.coder.serialize(IETF.RFC.`791`.Version.v6, into: &bytes90)
            #expect(bytes90 == bytes(0x60))
        }
    }

    extension IETF.RFC.`791`.IHL.Test.Unit {

        @Test
        func `reads the header length from the low nibble`() throws {
            var input = bytes(0x45)[...]
            #expect(try IETF.RFC.`791`.IHL.coder.parse(&input) == .minimum)

            var maximum = bytes(0x4F)[...]
            #expect(try IETF.RFC.`791`.IHL.coder.parse(&maximum) == .maximum)
        }

        @Test
        func `rejects a header shorter than five words and restores the cursor`() {
            var input = bytes(0x43)[...]
            #expect(throws: IETF.RFC.`791`.IHL.Error.tooSmall(3)) {
                try IETF.RFC.`791`.IHL.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.IHL.Error.empty) {
                try IETF.RFC.`791`.IHL.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            let ihl = IETF.RFC.`791`.IHL(rawValue: 10)!
            var bytes124: [Byte] = []
            try IETF.RFC.`791`.IHL.coder.serialize(ihl, into: &bytes124)
            #expect(bytes124 == bytes(0x0A))

            var bytes126: [Byte] = []
            try IETF.RFC.`791`.IHL.coder.serialize(ihl, into: &bytes126)
            var input = bytes126[...]
            #expect(try IETF.RFC.`791`.IHL.coder.parse(&input) == ihl)
        }
    }

    extension IETF.RFC.`791`.TypeOfService.Test.Unit {

        @Test
        func `reads precedence and flags from one octet`() throws {
            var input = bytes(0b0101_1100)[...]
            let tos = try IETF.RFC.`791`.TypeOfService.coder.parse(&input)
            #expect(tos.precedence == .immediate)
            #expect(tos.lowDelay && tos.highThroughput && tos.highReliability)
        }

        @Test
        func `rejects an octet with reserved bits set and restores the cursor`() {
            var input = bytes(0b0000_0001)[...]
            #expect(throws: IETF.RFC.`791`.TypeOfService.Error.reservedBitsSet(Byte(bitPattern: 0b0000_0001))) {
                try IETF.RFC.`791`.TypeOfService.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.TypeOfService.Error.empty) {
                try IETF.RFC.`791`.TypeOfService.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            let tos = IETF.RFC.`791`.TypeOfService(precedence: .flash, delay: .low)
            var bytes160: [Byte] = []
            try IETF.RFC.`791`.TypeOfService.coder.serialize(tos, into: &bytes160)
            #expect(bytes160 == bytes(0x70))

            var bytes162: [Byte] = []
            try IETF.RFC.`791`.TypeOfService.coder.serialize(tos, into: &bytes162)
            var input = bytes162[...]
            #expect(try IETF.RFC.`791`.TypeOfService.coder.parse(&input) == tos)
        }
    }

    extension IETF.RFC.`791`.Precedence.Test.Unit {

        @Test
        func `reads the precedence from the top three bits`() throws {
            var input = bytes(0b0111_1100)[...]
            #expect(try IETF.RFC.`791`.Precedence.coder.parse(&input) == .flash)
            #expect(input.isEmpty)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.Precedence.Error.empty) {
                try IETF.RFC.`791`.Precedence.coder.parse(&input)
            }
        }

        @Test
        func `writes the precedence at its type of service position`() throws {
            var buffer: [Byte] = []
            try IETF.RFC.`791`.Precedence.coder.serialize(IETF.RFC.`791`.Precedence.immediate, into: &buffer)
            #expect(buffer == bytes(0b0100_0000))
            #expect(buffer == bytes(IETF.RFC.`791`.TypeOfService(precedence: .immediate).rawValue))
        }

        @Test
        func `round-trips`() throws {
            var buffer: [Byte] = []
            try IETF.RFC.`791`.Precedence.coder.serialize(IETF.RFC.`791`.Precedence.networkControl, into: &buffer)
            var input = buffer[...]
            #expect(try IETF.RFC.`791`.Precedence.coder.parse(&input) == .networkControl)
        }
    }

    extension IETF.RFC.`791`.TotalLength.Test.Unit {

        @Test
        func `reads two big-endian octets`() throws {
            var input = bytes(0x05, 0xDC, 0xFF)[...]
            #expect(try IETF.RFC.`791`.TotalLength.coder.parse(&input) == .ethernetMTU)
            #expect(input == bytes(0xFF)[...])
        }

        @Test
        func `rejects a length below the minimum header and restores the cursor`() {
            var input = bytes(0x00, 0x10)[...]
            #expect(throws: IETF.RFC.`791`.TotalLength.Error.tooSmall(16)) {
                try IETF.RFC.`791`.TotalLength.coder.parse(&input)
            }
            #expect(input.count == 2)
        }

        @Test
        func `rejects a single octet and restores the cursor`() {
            var input = bytes(0x05)[...]
            #expect(throws: IETF.RFC.`791`.TotalLength.Error.insufficientBytes) {
                try IETF.RFC.`791`.TotalLength.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.TotalLength.Error.empty) {
                try IETF.RFC.`791`.TotalLength.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            var bytes236: [Byte] = []
            try IETF.RFC.`791`.TotalLength.coder.serialize(IETF.RFC.`791`.TotalLength.ethernetMTU, into: &bytes236)
            #expect(bytes236 == bytes(0x05, 0xDC))

            var bytes238: [Byte] = []
            try IETF.RFC.`791`.TotalLength.coder.serialize(IETF.RFC.`791`.TotalLength.minimumReassemblyBuffer, into: &bytes238)
            var input = bytes238[...]
            #expect(try IETF.RFC.`791`.TotalLength.coder.parse(&input) == .minimumReassemblyBuffer)
        }
    }

    extension IETF.RFC.`791`.Identification.Test.Unit {

        @Test
        func `reads two big-endian octets`() throws {
            var input = bytes(0x12, 0x34)[...]
            #expect(try IETF.RFC.`791`.Identification.coder.parse(&input) == 0x1234)
        }

        @Test
        func `rejects a single octet and restores the cursor`() {
            var input = bytes(0x12)[...]
            #expect(throws: IETF.RFC.`791`.Identification.Error.insufficientBytes) {
                try IETF.RFC.`791`.Identification.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.Identification.Error.empty) {
                try IETF.RFC.`791`.Identification.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            let identification: IETF.RFC.`791`.Identification = 0xABCD
            var bytes293: [Byte] = []
            try IETF.RFC.`791`.Identification.coder.serialize(identification, into: &bytes293)
            #expect(bytes293 == bytes(0xAB, 0xCD))

            var bytes295: [Byte] = []
            try IETF.RFC.`791`.Identification.coder.serialize(identification, into: &bytes295)
            var input = bytes295[...]
            #expect(try IETF.RFC.`791`.Identification.coder.parse(&input) == identification)
        }
    }

    extension IETF.RFC.`791`.Flags.Test.Unit {

        @Test
        func `reads the flags from the top three bits`() throws {
            var df = bytes(0b0100_0000)[...]
            #expect(try IETF.RFC.`791`.Flags.coder.parse(&df) == .dontFragment)

            var mf = bytes(0b0010_0000)[...]
            #expect(try IETF.RFC.`791`.Flags.coder.parse(&mf) == .moreFragments)

            var both = bytes(0b0110_0000)[...]
            #expect(try IETF.RFC.`791`.Flags.coder.parse(&both) == IETF.RFC.`791`.Flags(fragmentation: .forbidden, fragment: .followed))
        }

        @Test
        func `rejects an octet with the reserved bit set and restores the cursor`() {
            var input = bytes(0b1000_0000)[...]
            #expect(throws: IETF.RFC.`791`.Flags.Error.reservedBitSet(Byte(bitPattern: 0b1000_0000))) {
                try IETF.RFC.`791`.Flags.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.Flags.Error.empty) {
                try IETF.RFC.`791`.Flags.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            var bytes310: [Byte] = []
            try IETF.RFC.`791`.Flags.coder.serialize(IETF.RFC.`791`.Flags.dontFragment, into: &bytes310)
            #expect(bytes310 == bytes(0b0100_0000))

            let both = IETF.RFC.`791`.Flags(fragmentation: .forbidden, fragment: .followed)
            var bytes313: [Byte] = []
            try IETF.RFC.`791`.Flags.coder.serialize(both, into: &bytes313)
            var input = bytes313[...]
            #expect(try IETF.RFC.`791`.Flags.coder.parse(&input) == both)
        }
    }

    extension IETF.RFC.`791`.FragmentOffset.Test.Unit {

        @Test
        func `reads the low thirteen bits of two octets`() throws {
            var input = bytes(0x00, 0xB9)[...]
            #expect(try IETF.RFC.`791`.FragmentOffset.coder.parse(&input).rawValue == 185)

            var withFlags = bytes(0x40, 0xB9)[...]
            #expect(try IETF.RFC.`791`.FragmentOffset.coder.parse(&withFlags).rawValue == 185)

            var maximum = bytes(0x1F, 0xFF)[...]
            #expect(try IETF.RFC.`791`.FragmentOffset.coder.parse(&maximum) == .maximum)
        }

        @Test
        func `rejects a single octet and restores the cursor`() {
            var input = bytes(0x00)[...]
            #expect(throws: IETF.RFC.`791`.FragmentOffset.Error.insufficientBytes) {
                try IETF.RFC.`791`.FragmentOffset.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.FragmentOffset.Error.empty) {
                try IETF.RFC.`791`.FragmentOffset.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            var bytesOffset: [Byte] = []
            try IETF.RFC.`791`.FragmentOffset.coder.serialize(IETF.RFC.`791`.FragmentOffset(rawValue: 185)!, into: &bytesOffset)
            #expect(bytesOffset == bytes(0x00, 0xB9))
            var bytes352: [Byte] = []
            try IETF.RFC.`791`.FragmentOffset.coder.serialize(IETF.RFC.`791`.FragmentOffset.maximum, into: &bytes352)
            #expect(bytes352 == bytes(0x1F, 0xFF))

            let offset = IETF.RFC.`791`.FragmentOffset(rawValue: 370)!
            var bytes355: [Byte] = []
            try IETF.RFC.`791`.FragmentOffset.coder.serialize(offset, into: &bytes355)
            var input = bytes355[...]
            #expect(try IETF.RFC.`791`.FragmentOffset.coder.parse(&input) == offset)
        }
    }

    extension IETF.RFC.`791`.TTL.Test.Unit {

        @Test
        func `reads one octet`() throws {
            var input = bytes(64, 0xFF)[...]
            #expect(try IETF.RFC.`791`.TTL.coder.parse(&input) == .default64)
            #expect(input == bytes(0xFF)[...])
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.TTL.Error.empty) {
                try IETF.RFC.`791`.TTL.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            var bytes379: [Byte] = []
            try IETF.RFC.`791`.TTL.coder.serialize(IETF.RFC.`791`.TTL.default64, into: &bytes379)
            #expect(bytes379 == bytes(64))

            var bytes381: [Byte] = []
            try IETF.RFC.`791`.TTL.coder.serialize(IETF.RFC.`791`.TTL.default128, into: &bytes381)
            var input = bytes381[...]
            #expect(try IETF.RFC.`791`.TTL.coder.parse(&input) == .default128)
        }
    }

    extension `Protocol Tests`.Unit {

        @Test
        func `reads one octet`() throws {
            var tcp = bytes(0x06)[...]
            #expect(try IPProtocol.coder.parse(&tcp) == .tcp)

            var udp = bytes(0x11, 0x01)[...]
            #expect(try IPProtocol.coder.parse(&udp) == .udp)
            #expect(udp == bytes(0x01)[...])
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IPProtocol.Error.empty) {
                try IPProtocol.coder.parse(&input)
            }
        }

        @Test
        func `round-trips every protocol number`() throws {
            try (UInt8(0)...255).forEach { value in
                let proto = IPProtocol(rawValue: value)
                var bytes444: [Byte] = []
                try IPProtocol.coder.serialize(proto, into: &bytes444)
                var input = bytes444[...]
                #expect(try IPProtocol.coder.parse(&input) == proto)
            }
        }
    }

    extension IETF.RFC.`791`.HeaderChecksum.Test.Unit {

        @Test
        func `reads two big-endian octets`() throws {
            var input = bytes(0xB8, 0x61)[...]
            #expect(try IETF.RFC.`791`.HeaderChecksum.coder.parse(&input).rawValue == 0xB861)
        }

        @Test
        func `rejects a single octet and restores the cursor`() {
            var input = bytes(0xB8)[...]
            #expect(throws: IETF.RFC.`791`.HeaderChecksum.Error.insufficientBytes) {
                try IETF.RFC.`791`.HeaderChecksum.coder.parse(&input)
            }
            #expect(input.count == 1)
        }

        @Test
        func `rejects empty input`() {
            var input = bytes()[...]
            #expect(throws: IETF.RFC.`791`.HeaderChecksum.Error.empty) {
                try IETF.RFC.`791`.HeaderChecksum.coder.parse(&input)
            }
        }

        @Test
        func `round-trips`() throws {
            let checksum = IETF.RFC.`791`.HeaderChecksum(rawValue: 0x1234)
            var bytes444: [Byte] = []
            try IETF.RFC.`791`.HeaderChecksum.coder.serialize(checksum, into: &bytes444)
            #expect(bytes444 == bytes(0x12, 0x34))

            var bytes446: [Byte] = []
            try IETF.RFC.`791`.HeaderChecksum.coder.serialize(checksum, into: &bytes446)
            var input = bytes446[...]
            #expect(try IETF.RFC.`791`.HeaderChecksum.coder.parse(&input) == checksum)
        }
    }
#endif
