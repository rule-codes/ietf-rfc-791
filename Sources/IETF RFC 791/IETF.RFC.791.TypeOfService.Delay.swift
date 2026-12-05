extension IETF.RFC.`791`.TypeOfService {

    /// The delay bit of the type of service (RFC 791, section 3.1).
    public enum Delay: Hashable, Sendable {
        /// Normal Delay: bit 3 is 0.
        case normal
        /// Low Delay: bit 3 is 1.
        case low
    }
}
