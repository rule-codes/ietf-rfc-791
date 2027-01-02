import Byte
import Cardinal
import IETF_RFC_791
import Testing

@Suite
struct `IETF.RFC.791.Header Tests` {
    static let example: [Byte] = octets([
        0x45, 0x00, 0x00, 0x73, 0x00, 0x00, 0x40, 0x00, 0x40, 0x11,
        0xB8, 0x61, 0xC0, 0xA8, 0x00, 0x01, 0xC0, 0xA8, 0x00, 0xC7,
    ])

    static func octets(_ values: [UInt8]) -> [Byte] {
        [Byte](bitPatterns: values)
    }

    static func header(options: [Byte] = []) throws -> IETF.RFC.`791`.Header {
        try IETF.RFC.`791`.Header(
            totalLength: try #require(IETF.RFC.`791`.TotalLength(rawValue: 115)),
            flags: .dontFragment,
            protocol: .udp,
            source: IETF.RFC.`791`.IPv4.Address(rawValue: 0xC0A8_0001),
            destination: IETF.RFC.`791`.IPv4.Address(rawValue: 0xC0A8_00C7),
            options: options
        )
    }

    @Test
    func `writes the example header`() throws {
        var buffer: [Byte] = []
        IETF.RFC.`791`.Header.serialize(try Self.header(), into: &buffer)
        #expect(buffer == Self.example)
    }

    @Test
    func `reads the example header and what follows is left`() throws {
        let read = try IETF.RFC.`791`.Header(binary: Self.example + Self.octets([0xFF, 0xFF]))
        #expect(read == (try Self.header()))
    }

    @Test
    func `reads back what it wrote with options`() throws {
        let written = try Self.header(options: Self.octets([0x94, 0x04, 0x00, 0x00]))
        var buffer: [Byte] = []
        IETF.RFC.`791`.Header.serialize(written, into: &buffer)
        #expect(buffer.count == 24)
        #expect(written.length.rawValue == 6)
        #expect(try IETF.RFC.`791`.Header(binary: buffer) == written)
    }

    @Test
    func `refuses a header that does not hold`() throws {
        var damaged = Self.example
        damaged[8] = Byte(bitPattern: 0x3F)
        #expect(throws: IETF.RFC.`791`.Header.Error.checksum) {
            try IETF.RFC.`791`.Header(binary: damaged)
        }
        var sixth = Self.example
        sixth[0] = Byte(bitPattern: 0x65)
        #expect(throws: IETF.RFC.`791`.Header.Error.version(6)) {
            try IETF.RFC.`791`.Header(binary: sixth)
        }
        #expect(throws: IETF.RFC.`791`.Header.Error.insufficient(needed: 20, count: 19)) {
            try IETF.RFC.`791`.Header(binary: Self.example.dropLast())
        }
        #expect(throws: IETF.RFC.`791`.Header.Error.options(count: 3)) {
            try Self.header(options: Self.octets([1, 1, 1]))
        }
    }
}
