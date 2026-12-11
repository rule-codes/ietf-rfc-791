extension IETF.RFC.`791`.TypeOfService {

    @frozen public enum Delay: Hashable, Sendable {
        case normal
        case low
    }
}
