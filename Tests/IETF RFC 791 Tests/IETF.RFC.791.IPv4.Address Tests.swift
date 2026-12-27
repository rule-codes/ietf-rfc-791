import ASCII
import Byte
import IETF_RFC_791
import Testing

extension IETF.RFC.`791`.IPv4.Address.Test.Unit {

    @Test
    func `builds an address from four octets`() {
        let address = IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 1)
        #expect(address.octets == octetTuple(192, 168, 1, 1))
        #expect(address.rawValue == 0xC0A8_0101)
    }

    @Test
    func `builds an address from its raw value`() {
        let address = IETF.RFC.`791`.IPv4.Address(rawValue: 0xC0A8_0101)
        #expect(address.octets == octetTuple(192, 168, 1, 1))
    }

    @Test
    func `builds an address from network byte order`() {
        let address = IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 1)
        #expect(IETF.RFC.`791`.IPv4.Address(bigEndian: address.bigEndian) == address)
    }

    @Test
    func `projects the raw value in network byte order`() {
        let address = IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 1)
        #expect(UInt32(bigEndian: address.bigEndian) == 0xC0A8_0101)
        withUnsafeBytes(of: address.bigEndian) { bytes in
            #expect(unsafe bytes[0] == 192)
            #expect(unsafe bytes[1] == 168)
            #expect(unsafe bytes[2] == 1)
            #expect(unsafe bytes[3] == 1)
        }
    }

    @Test
    func `validates dotted-decimal text`() throws {
        #expect(try IETF.RFC.`791`.IPv4.Address("192.168.1.1").octets == octetTuple(192, 168, 1, 1))
        #expect(try IETF.RFC.`791`.IPv4.Address("0.0.0.0").rawValue == 0)
        #expect(try IETF.RFC.`791`.IPv4.Address("255.255.255.255").rawValue == 0xFFFF_FFFF)
        #expect(try IETF.RFC.`791`.IPv4.Address("127.0.0.1") == .loopback)
    }

    @Test
    func `validates dotted-decimal ASCII bytes`() throws {
        let address = try IETF.RFC.`791`.IPv4.Address(ascii: "172.16.0.1".utf8.map(Byte.init(bitPattern:)))
        #expect(address.octets == octetTuple(172, 16, 0, 1))
    }

    @Test
    func `rejects text with the wrong number of octets`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidFormat("192.168.1")) {
            try IETF.RFC.`791`.IPv4.Address("192.168.1")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidFormat("192.168.1.1.1")) {
            try IETF.RFC.`791`.IPv4.Address("192.168.1.1.1")
        }
    }

    @Test
    func `rejects an octet above 255`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.octetOutOfRange(256, position: 0)) {
            try IETF.RFC.`791`.IPv4.Address("256.0.0.1")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.octetOutOfRange(300, position: 3)) {
            try IETF.RFC.`791`.IPv4.Address("192.168.1.300")
        }
    }

    @Test
    func `rejects a leading zero`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.leadingZero("192.168.01.1", position: 2)) {
            try IETF.RFC.`791`.IPv4.Address("192.168.01.1")
        }
    }

    @Test
    func `rejects non-digit characters`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.self) {
            try IETF.RFC.`791`.IPv4.Address("not.an.ip.address")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.self) {
            try IETF.RFC.`791`.IPv4.Address("-1.0.0.1")
        }
    }

    @Test
    func `rejects empty text`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.empty) {
            try IETF.RFC.`791`.IPv4.Address("")
        }
    }

    @Test
    func `describes itself in dotted-decimal`() throws {
        #expect(IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 1).description == "192.168.1.1")
        #expect(IETF.RFC.`791`.IPv4.Address.any.description == "0.0.0.0")
        #expect(IETF.RFC.`791`.IPv4.Address.broadcast.description == "255.255.255.255")
        #expect(IETF.RFC.`791`.IPv4.Address.loopback.description == "127.0.0.1")
    }

    @Test
    func `round-trips through its text form`() throws {
        let text = "10.0.0.255"
        #expect(try IETF.RFC.`791`.IPv4.Address(text).description == text)
    }

    @Test
    func `orders addresses by their raw value`() {
        let addresses = [
            IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 100),
            IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 1),
            IETF.RFC.`791`.IPv4.Address.octetTuple(192, 168, 1, 50),
            IETF.RFC.`791`.IPv4.Address.octetTuple(10, 0, 0, 1),
        ]

        #expect(
            addresses.sorted().map(\.description) == [
                "10.0.0.1", "192.168.1.1", "192.168.1.50", "192.168.1.100",
            ]
        )
    }

    @Test
    func `is hashable by value`() {
        let set: Set<IETF.RFC.`791`.IPv4.Address> = [
            .octetTuple(192, 168, 1, 1),
            .octetTuple(192, 168, 1, 1),
            .octetTuple(192, 168, 1, 2),
        ]
        #expect(set.count == 2)
    }

    @Test
    func `names the special addresses`() {
        #expect(IETF.RFC.`791`.IPv4.Address.any.rawValue == 0)
        #expect(IETF.RFC.`791`.IPv4.Address.broadcast.rawValue == 0xFFFF_FFFF)
        #expect(IETF.RFC.`791`.IPv4.Address.loopback.octets == octetTuple(127, 0, 0, 1))
    }

    @Test
    func `describes its errors`() {
        #expect(IETF.RFC.`791`.IPv4.Address.Error.empty.description == "IPv4 address cannot be empty")
        #expect(
            IETF.RFC.`791`.IPv4.Address.Error.octetOutOfRange(256, position: 0).description
                == "Octet 1 value 256 is out of range (must be 0-255)"
        )
    }

    @Test
    func `reads four octets without a trait`() throws {
        let address = try IETF.RFC.`791`.IPv4.Address(binary: [Byte(192), Byte(168), Byte(1), Byte(1)])
        #expect(address.rawValue == 0xC0A8_0101)
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.self) {
            try IETF.RFC.`791`.IPv4.Address(binary: [Byte(1), Byte(2), Byte(3)])
        }
    }

    @Test
    func `rejects any length but four octets`() {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidLength(0)) {
            try IETF.RFC.`791`.IPv4.Address(binary: bytes())
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidLength(3)) {
            try IETF.RFC.`791`.IPv4.Address(binary: bytes(1, 2, 3))
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidLength(5)) {
            try IETF.RFC.`791`.IPv4.Address(binary: bytes(1, 2, 3, 4, 5))
        }
    }

    @Test(arguments: [".1.2.3", "1..2.3", "1.2.3.", "1.2.3", "1.2.3.4.", ".", "1.2.3.\u{E9}", "256.2.3.\u{E9}", "01.2.3.\u{E9}", "x.2.3.\u{E9}"])
    func `rejects text that is not four octets of ASCII`(text: String) {
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidFormat(text)) {
            try IETF.RFC.`791`.IPv4.Address(text)
        }
    }

    @Test
    func `names the first fault and the octet that holds it`() throws {
        let letter = try ASCII.Code(Byte(bitPattern: 0x78))
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidCharacter("1.2.x.4", code: letter, position: 2)) {
            try IETF.RFC.`791`.IPv4.Address("1.2.x.4")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.octetOutOfRange(2550, position: 1)) {
            try IETF.RFC.`791`.IPv4.Address("1.2550.0.0")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.octetOutOfRange(300, position: 4)) {
            try IETF.RFC.`791`.IPv4.Address("1.1.1.1.300")
        }
        #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.leadingZero("1.00.0.0", position: 1)) {
            try IETF.RFC.`791`.IPv4.Address("1.00.0.0")
        }
    }

    @Test
    func `reads every octet value in every position`() throws {
        for value in UInt8.min...UInt8.max {
            #expect(try IETF.RFC.`791`.IPv4.Address("\(value).0.0.0") == .octetTuple(value, 0, 0, 0))
            #expect(try IETF.RFC.`791`.IPv4.Address("0.\(value).0.0") == .octetTuple(0, value, 0, 0))
            #expect(try IETF.RFC.`791`.IPv4.Address("0.0.\(value).0") == .octetTuple(0, 0, value, 0))
            #expect(try IETF.RFC.`791`.IPv4.Address("0.0.0.\(value)") == .octetTuple(0, 0, 0, value))
        }
    }

    @Test
    func `describes an error at any position`() throws {
        typealias Error = IETF.RFC.`791`.IPv4.Address.Error
        let letter = try ASCII.Code(Byte(bitPattern: 0x78))
        #expect(Error.octetOutOfRange(300, position: .max).description == "Octet 9223372036854775808 value 300 is out of range (must be 0-255)")
        #expect(Error.octetOutOfRange(300, position: .min).description == "Octet -9223372036854775807 value 300 is out of range (must be 0-255)")
        #expect(Error.leadingZero("a", position: .max).description == "Octet 9223372036854775808 in 'a' has invalid leading zero")
        #expect(
            Error.invalidCharacter("a", code: letter, position: .max).description
                == "Invalid character 0x78 in octet 9223372036854775808 of 'a'"
        )
    }
}
