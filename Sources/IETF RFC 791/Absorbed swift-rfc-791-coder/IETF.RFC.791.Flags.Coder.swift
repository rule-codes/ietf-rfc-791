#if Coder
    import Binary
    public import Byte
    public import Coder
    public import Cursor
    import Parser
    import Serializer

    extension IETF.RFC.`791`.Flags {
        @frozen public struct Coder<Input: Cursor.`Protocol`<Byte, Never>, Buffer: RangeReplaceableCollection<Byte>>: Coding {
            public init() {}
        }

        public static var coder: Coder<ArraySlice<Byte>, [Byte]> { .init() }
    }

    extension IETF.RFC.`791`.Flags.Coder {
        public typealias Output = IETF.RFC.`791`.Flags

        public typealias Failure = IETF.RFC.`791`.Flags.Error

        public borrowing func parse(_ input: inout Input) throws(Failure) -> Output {
            let start = input.checkpoint
            guard let byte = input.next() else {
                throw .empty
            }
            guard let flags = IETF.RFC.`791`.Flags(rawValue: byte.bitPattern >> 5) else {
                input.seek(to: start)
                throw .reservedBitSet(byte)
            }
            return flags
        }

        public borrowing func serialize(_ output: Output, into buffer: inout Buffer) throws(Failure) {
            IETF.RFC.`791`.Flags.serialize(output, into: &buffer)
        }
    }

    extension IETF.RFC.`791`.Flags.Coder: Swift.Equatable where Input: Swift.Equatable, Buffer: Swift.Equatable {}
    extension IETF.RFC.`791`.Flags.Coder: Swift.Hashable where Input: Swift.Hashable, Buffer: Swift.Hashable {}
#endif
