extension IETF.RFC.`791`.Flags {

    @frozen public enum Fragment: Hashable, Sendable {
        case last
        case followed
    }
}
