extension IETF.RFC.`791`.TypeOfService {

    @frozen public enum Throughput: Hashable, Sendable {
        case normal
        case high
    }
}
