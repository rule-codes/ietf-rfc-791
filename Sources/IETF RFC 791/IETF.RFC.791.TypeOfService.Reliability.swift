extension IETF.RFC.`791`.TypeOfService {

    @frozen public enum Reliability: Hashable, Sendable {
        case normal
        case high
    }
}
