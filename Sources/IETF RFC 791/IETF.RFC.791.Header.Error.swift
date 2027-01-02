public import Cardinal

extension IETF.RFC.`791`.Header {

    public enum Error: Swift.Error, Hashable {
        case insufficient(needed: Cardinal, count: Cardinal)
        case version(UInt8)
        case headerLength(UInt8)
        case totalLength(UInt16)
        case options(count: Cardinal)
        case reservedFlag
        case checksum
    }
}

extension IETF.RFC.`791`.Header.Error: CustomStringConvertible {
    public var description: String {
        switch self {
        case .insufficient(let needed, let count):
            "IPv4 header needs \(UInt(needed)) octets, got \(UInt(count))"

        case .version(let version):
            "Invalid IP version \(version), expected 4"

        case .headerLength(let words):
            "Invalid header length \(words) words, expected at least 5"

        case .totalLength(let total):
            "Total length \(total) is shorter than the header"

        case .options(let count):
            "Options of \(UInt(count)) octets are not a multiple of four up to forty"

        case .reservedFlag:
            "The reserved flag bit is set"

        case .checksum:
            "The header checksum does not hold"
        }
    }
}
