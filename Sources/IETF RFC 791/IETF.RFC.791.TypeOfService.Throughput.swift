extension IETF.RFC.`791`.TypeOfService {

    /// The throughput bit of the type of service (RFC 791, section 3.1).
    public enum Throughput: Hashable, Sendable {
        /// Normal Throughput: bit 4 is 0.
        case normal
        /// High Throughput: bit 4 is 1.
        case high
    }
}
