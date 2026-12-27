#if Coder
    import ASCII
    import ASCII_Grammar
    import Binary
    import Binary_Parser
    import Byte
    import IETF_RFC_791
    import Testing

    extension IETF.RFC.`791`.IPv4.Address.Test.Unit {

        @Test
        func `the binary sibling is four network-order octets`() throws {
            let address = try IETF.RFC.`791`.IPv4.Address("192.168.1.1")
            #expect(address.bytes == bytes(192, 168, 1, 1))

            var buffer: [Byte] = []
            address.serialize(into: &buffer)
            #expect(buffer == bytes(192, 168, 1, 1))
        }

        @Test
        func `the text sibling is dotted-decimal`() throws {
            let address = try IETF.RFC.`791`.IPv4.Address("192.168.1.1")
            #expect(String(decoding: address.serialized, as: UTF8.self) == "192.168.1.1")
            #expect(String(ascii: address) == address.description)

            var codes: [ASCII.Code] = []
            IETF.RFC.`791`.IPv4.Address.serialize(address, into: &codes)
            #expect(codes.map(\.byte) == [Byte](utf8: "192.168.1.1"))
        }

        @Test
        func `the two siblings are distinct representations`() throws {
            let address = try IETF.RFC.`791`.IPv4.Address("10.0.0.255")
            #expect(String(decoding: address.serialized, as: UTF8.self) == "10.0.0.255")
            #expect(address.bytes == bytes(10, 0, 0, 255))
        }

        @Test
        func `the text sibling parses back through ASCII.Parseable`() throws {
            let address = try IETF.RFC.`791`.IPv4.Address(ascii: [Byte](utf8: "172.16.0.1"))
            #expect(address.serialized == [Byte](utf8: "172.16.0.1"))
        }

        @Test
        func `the binary sibling parses back from exactly four octets`() throws {
            #expect(try IETF.RFC.`791`.IPv4.Address(binary: bytes(192, 168, 1, 1)).description == "192.168.1.1")
            #expect(throws: IETF.RFC.`791`.IPv4.Address.Error.invalidLength(3)) {
                try IETF.RFC.`791`.IPv4.Address(binary: bytes(192, 168, 1))
            }
        }

        @Test
        func `Binary.Parseable consumes four octets and leaves the rest`() throws {
            var source = bytes(192, 168, 1, 1, 0xFF)
            let address = try IETF.RFC.`791`.IPv4.Address.parse(from: &source)
            #expect(address.description == "192.168.1.1")
            #expect(source == bytes(0xFF))
        }

        @Test
        func `Binary.Parseable reads a source of exactly four octets`() throws {
            var source = bytes(10, 0, 0, 1)
            #expect(try IETF.RFC.`791`.IPv4.Address.parse(from: &source) == .octetTuple(10, 0, 0, 1))
            #expect(source.isEmpty)
        }

        @Test
        func `the text sibling writes every octet value as the standard library does`() {
            for value in UInt8.min...UInt8.max {
                let address = IETF.RFC.`791`.IPv4.Address.octetTuple(value, 0, 255, value)
                #expect(address.serialized == [Byte](utf8: "\(value).0.255.\(value)"))
            }
        }

        @Test
        func `Binary.Parseable rejects fewer than four octets`() {
            var source = bytes(192, 168, 1)
            #expect(throws: Binary.Parse.Failure.insufficient(needed: 4)) {
                try IETF.RFC.`791`.IPv4.Address.parse(from: &source)
            }
            #expect(source == bytes(192, 168, 1))
        }
    }
#endif
