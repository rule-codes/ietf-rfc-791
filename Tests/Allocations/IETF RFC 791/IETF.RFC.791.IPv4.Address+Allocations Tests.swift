#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import IETF_RFC_791
    import Testing

    extension Allocations {

        // CEILING: Parsing an address reads its bytes in place: no allocation. A failure carries a copy of the input in
        //   its error, which is the error's allocation, not the parse's.
        @Test
        func `IETF.RFC.791.IPv4.Address.init(ascii:) parses in place`() {
            let bytes: [Byte] = "192.168.1.1".utf8.map(Byte.init(bitPattern:))
            Self.record("IETF.RFC.`791`.IPv4.Address.init(ascii:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`791`.IPv4.Address(ascii: bytes)) } catch {}
            }
        }
    }
#endif
