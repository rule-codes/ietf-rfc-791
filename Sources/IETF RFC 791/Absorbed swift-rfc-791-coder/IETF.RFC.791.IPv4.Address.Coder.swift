#if Coder
    public import Byte
    public import Coder
    public import Cursor
    import Parser
    import Serializer

    extension IETF.RFC.`791`.IPv4.Address {
        @frozen public struct Coder<Input: Cursor.`Protocol`<Byte, Never>, Buffer: RangeReplaceableCollection<Byte>>: Coding {
            public init() {}
        }

        public static var coder: Coder<ArraySlice<Byte>, [Byte]> { .init() }
    }

    extension IETF.RFC.`791`.IPv4.Address.Coder {
        public typealias Output = IETF.RFC.`791`.IPv4.Address

        public typealias Failure = IETF.RFC.`791`.IPv4.Address.Error

        public borrowing func parse(_ input: inout Input) throws(Failure) -> Output {
            let start = input.checkpoint
            guard let a = input.next() else {
                throw .empty
            }
            guard let b = input.next(), let c = input.next(), let d = input.next() else {
                input.seek(to: start)
                throw .invalidFormat("Expected 4 bytes")
            }
            return IETF.RFC.`791`.IPv4.Address(a, b, c, d)
        }

        public borrowing func serialize(_ output: Output, into buffer: inout Buffer) throws(Failure) {
            let (a, b, c, d) = output.octets
            buffer.append(a)
            buffer.append(b)
            buffer.append(c)
            buffer.append(d)
        }
    }

    extension IETF.RFC.`791`.IPv4.Address.Coder: Swift.Equatable where Input: Swift.Equatable, Buffer: Swift.Equatable {}
    extension IETF.RFC.`791`.IPv4.Address.Coder: Swift.Hashable where Input: Swift.Hashable, Buffer: Swift.Hashable {}
#endif
