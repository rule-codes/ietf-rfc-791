extension IETF.RFC.`791`.Flags {

    /// Whether the datagram may be fragmented: the DF bit (RFC 791, section 3.1).
    public enum Fragmentation: Hashable, Sendable {
        /// May Fragment: the DF bit is 0.
        case allowed
        /// Don't Fragment: the DF bit is 1.
        case forbidden
    }
}
