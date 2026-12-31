#if Coder
    import Binary
    public import Byte
    public import Coder
    public import Cursor
    import Parser
    import Serializer

    extension IETF.RFC.`791`.TotalLength {
        @frozen public struct Coder<Input: Cursor.`Protocol`<Byte, Never>, Buffer: RangeReplaceableCollection<Byte>>: Coding {
            public init() {}
        }

        public static var coder: Coder<ArraySlice<Byte>, [Byte]> { .init() }
    }

    extension IETF.RFC.`791`.TotalLength.Coder {
        public typealias Output = IETF.RFC.`791`.TotalLength

        public typealias Failure = IETF.RFC.`791`.TotalLength.Error

        public borrowing func parse(_ input: inout Input) throws(Failure) -> Output {
            let start = input.checkpoint
            guard let high = input.next() else {
                throw .empty
            }
            guard let low = input.next() else {
                input.seek(to: start)
                throw .insufficientBytes
            }
            let value = UInt16(high.bitPattern) << 8 | UInt16(low.bitPattern)
            guard let totalLength = IETF.RFC.`791`.TotalLength(rawValue: value) else {
                input.seek(to: start)
                throw .tooSmall(value)
            }
            return totalLength
        }

        public borrowing func serialize(_ output: Output, into buffer: inout Buffer) throws(Failure) {
            IETF.RFC.`791`.TotalLength.serialize(output, into: &buffer)
        }
    }

    extension IETF.RFC.`791`.TotalLength.Coder: Swift.Equatable where Input: Swift.Equatable, Buffer: Swift.Equatable {}
    extension IETF.RFC.`791`.TotalLength.Coder: Swift.Hashable where Input: Swift.Hashable, Buffer: Swift.Hashable {}
#endif
