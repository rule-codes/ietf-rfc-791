extension IETF.RFC.`791`.TypeOfService {

    /// The reliability bit of the type of service (RFC 791, section 3.1).
    public enum Reliability: Hashable, Sendable {
        /// Normal Reliability: bit 5 is 0.
        case normal
        /// High Reliability: bit 5 is 1.
        case high
    }
}
