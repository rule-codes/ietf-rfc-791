#if Coder
    public import Binary
    public import Byte

    extension IETF.RFC.`791`.Version: Binary.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ value: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == Byte {
            buffer.append(Byte(bitPattern: value.rawValue << 4))
        }
    }
#endif
