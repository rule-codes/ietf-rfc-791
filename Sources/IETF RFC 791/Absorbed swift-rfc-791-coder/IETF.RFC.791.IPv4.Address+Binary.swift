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
            let address: Self
            do throws(Error) {
                address = try Self(binary: source.prefix(4))
            } catch {
                throw .insufficient(needed: 4)
            }
            source.removeFirst(4)

            return address
        }
    }
#endif
