#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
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
    }
#endif
