#if Coder
    public import ASCII
    public import ASCII_Grammar
    import Byte

    extension IETF.RFC.`791`.IPv4.Address: ASCII.Parseable {}

    extension IETF.RFC.`791`.IPv4.Address: ASCII.Serializable {

        public static func serialize<Buffer: RangeReplaceableCollection>(
            _ address: Self,
            into buffer: inout Buffer
        ) where Buffer.Element == ASCII.Code {
            let (a, b, c, d) = address.octets

            buffer.reserveCapacity(15)

            func appendDecimal(_ value: UInt8) {
                if value >= 100 { buffer.append(ASCII.Code(ASCII.Character.Graphic.`0` + value / 100)) }
                if value >= 10 { buffer.append(ASCII.Code(ASCII.Character.Graphic.`0` + value / 10 % 10)) }
                buffer.append(ASCII.Code(ASCII.Character.Graphic.`0` + value % 10))
            }

            appendDecimal(a.bitPattern)
            buffer.append(ASCII.Code.period)
            appendDecimal(b.bitPattern)
            buffer.append(ASCII.Code.period)
            appendDecimal(c.bitPattern)
            buffer.append(ASCII.Code.period)
            appendDecimal(d.bitPattern)
        }
    }
#endif
