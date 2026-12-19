#if Coder
    public import Binary
    public import Binary_Parser
    public import Byte

    extension IETF.RFC.`791`.IPv4.Address: Binary.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ address: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {
            let (a, b, c, d) = address.octets
            buffer.append(a)
            buffer.append(b)
            buffer.append(c)
            buffer.append(d)
        }
    }

    extension IETF.RFC.`791`.IPv4.Address: Binary.Parseable {

        public static func parse<Source: RangeReplaceableCollection>(
            from source: inout Source
        ) throws(Binary.Parse.Failure) -> Self
        where Source.Element == Byte {
            guard source.count >= 4 else {
                throw .insufficient(needed: 4)
            }

            var iterator = source.makeIterator()
            guard let a = iterator.next(),
                let b = iterator.next(),
                let c = iterator.next(),
                let d = iterator.next()
            else {
                preconditionFailure("The source holds at least four bytes")
            }
            source.removeFirst(4)

            return IETF.RFC.`791`.IPv4.Address(a, b, c, d)
        }
    }
#endif
