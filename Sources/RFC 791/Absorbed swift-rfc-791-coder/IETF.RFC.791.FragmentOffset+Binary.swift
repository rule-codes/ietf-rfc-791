#if Coder
    public import Binary
    public import Byte

    extension IETF.RFC.`791`.FragmentOffset: Binary.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ value: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {
            buffer.append(value.rawValue, endianness: .big)
        }
    }
#endif
