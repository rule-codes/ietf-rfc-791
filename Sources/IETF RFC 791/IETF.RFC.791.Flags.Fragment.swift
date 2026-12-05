extension IETF.RFC.`791`.Flags {

    /// Whether more fragments follow this one: the MF bit (RFC 791, section 3.1).
    public enum Fragment: Hashable, Sendable {
        /// Last Fragment: the MF bit is 0.
        case last
        /// More Fragments: the MF bit is 1.
        case followed
    }
}
