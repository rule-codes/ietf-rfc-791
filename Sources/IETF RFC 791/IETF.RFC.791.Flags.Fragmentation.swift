extension IETF.RFC.`791`.Flags {

    @frozen public enum Fragmentation: Hashable {
        case allowed
        case forbidden
    }
}
