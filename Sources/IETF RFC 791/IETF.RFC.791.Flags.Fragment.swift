extension IETF.RFC.`791`.Flags {

    @frozen public enum Fragment: Hashable {
        case last
        case followed
    }
}
