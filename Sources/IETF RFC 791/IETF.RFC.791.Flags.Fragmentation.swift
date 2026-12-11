extension IETF.RFC.`791`.Flags {

    @frozen public enum Fragmentation: Hashable, Sendable {
        case allowed
        case forbidden
    }
}
