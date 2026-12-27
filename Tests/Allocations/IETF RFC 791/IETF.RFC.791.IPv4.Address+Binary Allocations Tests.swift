#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Binary
    import Binary_Parser
    import Byte
    import IETF_RFC_791
    import Testing

    extension Allocations {

        // CEILING: Serializing appends four bytes to the caller's buffer. The one allocation is that buffer's
        //   growth, and the result holds it.
        @Test
        func `IETF.RFC.791.IPv4.Address.serialize(_:into:) allocates only the grown buffer`() {
            let empty: [Byte] = []
            Self.record(
                "IETF.RFC.`791`.IPv4.Address.serialize(_: IETF.RFC.`791`.IPv4.Address, into: inout Buffer) where Buffer.Element == Byte, Buffer: RangeReplaceableCollection",
                expected: 1
            ) {
                var buffer = empty
                IETF.RFC.`791`.IPv4.Address.serialize(.loopback, into: &buffer)
                Benchmark.consume(buffer.count)
            }
        }

        // CEILING: Parsing takes four bytes from the front of the caller's array in place: a copy of the array would be
        //   one allocation.
        @Test
        func `IETF.RFC.791.IPv4.Address.parse(from:) takes its bytes in place`() {
            var source = [Byte](repeating: Byte(bitPattern: 7), count: 4096)
            Self.record("IETF.RFC.`791`.IPv4.Address.parse(from:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`791`.IPv4.Address.parse(from: &source)) } catch {}
            }
        }
    }
#endif
